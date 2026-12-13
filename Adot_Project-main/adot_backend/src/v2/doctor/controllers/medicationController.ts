import { ProtectedRequest } from "app-request"
import asyncHandler from "../../../helpers/asyncHandler"
import medicationRepo from "../repositories/medicationRepo"
import { Types } from "mongoose"
import { BadRequestError, InternalError, NotFoundError } from "../../../core/ApiError"
import { SuccessResponse } from "../../../core/ApiResponse"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import moment from "moment"
import { generateRecurrings } from "../../../helpers/recurrenceGenerator"
import { Medication, RecurringEventDetails } from "../../../v1/user/model/medicationModel"
import { ObjectId } from "mongodb"

export const getAllMedications = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const keyword = req.query.keyword as string
    const userId = new Types.ObjectId(id)
    const statusFilter: string | undefined = req.query.status as string | undefined
    const statusFilterArray: string[] | undefined = statusFilter
    ? statusFilter.split(',').map(status => status.trim())
    : undefined
    
    const takenFilter: string | undefined = req.query.taken as string | undefined
    const takenFilterArray: string[] | undefined = takenFilter
    ? takenFilter.split(',').map(taken => taken.trim())
    : undefined
    
    const filterOptions = {
      sortBy: req.query.sortBy as 'frequency',
      sortOrder: req.query.sortOrder as 'asc' | 'desc',
      status:statusFilterArray as string [] | undefined ,
      taken: takenFilterArray as string [] | undefined,
      searchQuery: keyword
    }

    const medications = await medicationRepo.findAll(req.user._id, userId, filterOptions)

    if (!medications) throw new BadRequestError('You do not have access to this data')

    let sortedMedications = medications
    if (filterOptions.sortBy === 'frequency') {
      sortedMedications = medications.sort((a, b) => {
        const frequencyOrder = ['None', 'Every 4 hours', 'Every 6 hours', 'Every 8 hours', 'Every 12 hours', 'Every day', 'Every 2 days', 'Every week']
        const aIndex = frequencyOrder.indexOf(a.frequency)
        const bIndex = frequencyOrder.indexOf(b.frequency)
        return filterOptions.sortOrder === 'asc' ? aIndex - bIndex : bIndex - aIndex
      })
    }
    new SuccessResponse("Medications found", sortedMedications).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }
})

export const createMedication = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const userId = new Types.ObjectId(id)
    const isAllowed = await medicationRepo.isAllowed(req.user._id, userId)
    if (!isAllowed) throw new BadRequestError('You are not allowed to create medication for this user')
    const userTime = moment.tz(`${req.body.startDate} ${req.body.time}`, 'YYYY-MM-DD h:mma', 'Europe/Moscow')
    const utcTime = userTime.utc().format()
    let endTime = new Date(req.body.startDate) || new Date()
    endTime.setFullYear(new Date(req.body.startDate).getFullYear() + 1)
    if (req.body.endDate) endTime = req.body.endDate
    const recurring = generateRecurrings(new Date(req.body.startDate) || new Date(), endTime, req.body.frequency).slice(1)
    const headEventId = new Types.ObjectId()
    const recurringEvents: RecurringEventDetails[] = recurring.map(date => {
      
      return {
        userId: userId,
        name: req.body.name,
        type: req.body.type,
        dosage: req.body.dosage,
        time: new Date(utcTime),
        mealTime: req.body.mealTime,
        frequency: req.body.frequency,
        reminder: req.body.reminder,
        notificationScheduled: false,
        startDate: date,
        createdAt: req.body.createdAt,
        updatedAt:req.body.updatedAt,
        headEvent: headEventId,
        endDate:endTime,
        createdBy: req.user._id
      }
    })
    const createdMedication = await medicationRepo.create({
      _id: headEventId,
      userId: userId,
      name: req.body.name,
      type: req.body.type,
      dosage: req.body.dosage,
      time: utcTime,
      mealTime: req.body.mealTime,
      frequency: req.body.frequency,
      reminder: req.body.reminder,
      notificationScheduled: false,
      startDate: req.body.startDate,
      createdAt: req.body.createdAt,
      updatedAt:req.body.updatedAt,
      recurrings: recurringEvents,
      endDate:endTime,
      createdBy: req.user._id
    } as unknown as Medication)
    
    new SuccessResponse("Medication created successfully", createdMedication).send(res)
  } catch (error:any) {
    handleErrorResponse(error, res)
  }
})

export const updateMedication = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const userId = req.query.userId as string
    const medId = req.query.medId as string
    if (!userId || !medId) throw new BadRequestError('Both medication Id and user Id are required')
    
    const userObjectId = new Types.ObjectId(userId)
    const medicationObjectId = new Types.ObjectId(medId)
    const isAllowed = await medicationRepo.isAllowed(req.user._id, userObjectId)
    if (!isAllowed) throw new BadRequestError('You are not allowed to update this user data')
    
    const existingMedication = await medicationRepo.findById(medicationObjectId)
    if (!existingMedication) throw new NotFoundError('Medication not found')
    if (!existingMedication.createdBy || !(existingMedication.toString() !== req.user._id.toString())) {
      throw new BadRequestError('You are not allowed to update this user data')
    }

    existingMedication.type = req.body.type || existingMedication.type
    existingMedication.dosage = req.body.dosage || existingMedication.dosage

    if (req.body.time) {
      const dateStr = moment(existingMedication.startDate).format('YYYY-MM-DD') + ' ' + req.body.time
      const userTime = moment.tz(dateStr, 'YYYY-MM-DD h:mm A', 'Europe/Moscow')
      const utcTime = userTime.utc().format()
      existingMedication.time = new Date(utcTime)
    }

    existingMedication.mealTime = req.body.mealTime || existingMedication.mealTime
    existingMedication.frequency = req.body.frequency || existingMedication.frequency
    existingMedication.reminder = req.body.reminder || existingMedication.reminder
    existingMedication.startDate = req.body.startDate || existingMedication.startDate
    existingMedication.name = req.body.name || existingMedication.name

    let endTime = new Date(existingMedication.startDate)
    endTime.setFullYear(endTime.getFullYear() + 1)
    if (req.body.endDate) endTime = new Date(req.body.endDate)

    const recurring = generateRecurrings(new Date(existingMedication.startDate), endTime, existingMedication.frequency).slice(1)

    const recurringEvents: RecurringEventDetails[] = recurring.map(date => ({
      userId: existingMedication.userId,
      name: existingMedication.name,
      type: existingMedication.type,
      dosage: existingMedication.dosage,
      time: existingMedication.time,
      mealTime: existingMedication.mealTime,
      frequency: existingMedication.frequency,
      reminder: existingMedication.reminder,
      notificationScheduled: false,
      startDate: date,
      createdAt: existingMedication.createdAt,
      updatedAt: existingMedication.updatedAt,
      headEvent: medicationObjectId,
      endDate: endTime
    })) 

    existingMedication.recurrings = recurringEvents
    const updatedMedication = await medicationRepo.update(medicationObjectId, existingMedication)
    
    return new SuccessResponse('Medication updated successfully', updatedMedication).send(res)
  } catch (error:any) {
    handleErrorResponse(error, res)
  }
})
export const deleteMedication = asyncHandler(async (req: ProtectedRequest, res) => {
    try{
      const userId = req.query.userId as string
      const medId = req.query.medId as string
      if(!userId || ! medId) throw new BadRequestError('You are not allowed to update this user data')
      const userObjectId = new Types.ObjectId(userId)
      const medicationObjectId = new Types.ObjectId(medId)
      const isAllowed = await medicationRepo.isAllowed(req.user._id, userObjectId)
      if (!isAllowed) throw new BadRequestError('You are not allowed to delete this user data')
        const med = await medicationRepo.findById(medicationObjectId)
        if(!med?.createdBy || !(med.createdBy.toString() !== req.user._id.toString())) throw new BadRequestError('You do not have access to delete this data')
        const medication = await medicationRepo.findById(medicationObjectId)
        if (medication == null) {
            throw new BadRequestError('Medication not found')
         }

         const endDate = new Date()
         endDate.setDate(endDate.getDate() - 1)
         medication.endDate = endDate
         const recurring = generateRecurrings(new Date(medication.startDate), endDate, medication.frequency).slice(1)

         const recurringEvents: RecurringEventDetails[] = recurring.map(date => {
          return {
            userId:medication.userId,
            name: medication.name,
            type: medication.type,
            dosage: medication.dosage,
            time: medication.time,
            mealTime: medication.mealTime,
            frequency: medication.frequency,
            reminder: medication.reminder,
            notificationScheduled: false,
            startDate:date,
            createdAt: medication.createdAt,
            updatedAt:medication.updatedAt,
            headEvent: medicationObjectId,
            endDate:endDate
          }
        })
        medication.recurrings = recurringEvents
        const objectId = new ObjectId(medId)
        const updatedMedication = await medicationRepo.update(objectId, medication)

        if (!updatedMedication) {
            throw new InternalError('Could not delete medicaiton')
        }
        new SuccessResponse('Medication deleted successfully', updatedMedication).send(res)
    }catch(error){
      handleErrorResponse(error, res)
    }})