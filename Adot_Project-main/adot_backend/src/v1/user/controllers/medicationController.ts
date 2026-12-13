import { ProtectedRequest } from "app-request"
import mongoose, { Types } from "mongoose"
import { BadRequestError, NotFoundError } from "../../../core/ApiError"
import { SuccessResponse } from "../../../core/ApiResponse"
import asyncHandler from "../../../helpers/asyncHandler"
import medicationRepo from "../repository/medicationRepo"
import {Medication, RecurringEventDetails} from "../model/medicationModel"
import { generateRecurrings } from "../../../helpers/recurrenceGenerator"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import moment from 'moment-timezone'

export const createMedication = asyncHandler(async (req: ProtectedRequest, res) => {
  try {

    const userTime = moment.tz(`${req.body.startDate} ${req.body.time}`, 'YYYY-MM-DD h:mma', 'Europe/Moscow')
    const utcTime = userTime.utc().format()
    let endTime = new Date(req.body.startDate)
    endTime.setFullYear(new Date(req.body.startDate).getFullYear() + 1)
    if (req.body.endDate) endTime = req.body.endDate
    const recurring = generateRecurrings(new Date(req.body.startDate), endTime, req.body.frequency).slice(1)
    const headEventId = new Types.ObjectId()
    const recurringEvents: RecurringEventDetails[] = recurring.map(date => {
      return {
        userId: req.user._id,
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
        endDate:endTime
      }
    })
    const createdMedication = await medicationRepo.create({
      _id: headEventId,
      userId: req.user._id,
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
      endDate:endTime
    } as unknown as Medication)
    
    new SuccessResponse("Medication created successfully", createdMedication).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getMedication = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const medication = await medicationRepo.findById(objectId)
    if (!medication) {
      throw new BadRequestError("Medication not found")
    }
    new SuccessResponse("Medication found", medication).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }
})

export const getAllMedications = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const medications = await medicationRepo.findAll(req.user._id)

    const flattenedMedication = medications.flatMap(medication => {
      const flattenedMainAppointment = {
        headEvent: medication._id,
        userId: req.user._id,
        name: medication.name,
        type: medication.type,
        dosage: medication.dosage,
        time: medication.time,
        mealTime: medication.mealTime,
        frequency: medication.frequency,
        reminder:medication.reminder,
        notificationScheduled: false,
        startDate: medication.startDate,
        createdAt: medication.createdAt,
        endDate:medication.endDate
      }

      const flattenedRecurringAppointments = (medication.recurrings || []).map((recurring: RecurringEventDetails) => ({
        userId: req.user._id,
        name: recurring.name,
        type: recurring.type,
        dosage: recurring.dosage,
        time: recurring.time,
        mealTime: recurring.mealTime,
        frequency: recurring.frequency,
        reminder: recurring.reminder,
        notificationScheduled: false,
        startDate: recurring.startDate,
        headEvent: recurring.headEvent,
        endDate:recurring.endDate
      }))

      return [flattenedMainAppointment, ...flattenedRecurringAppointments]
    })

    new SuccessResponse("Medications found", flattenedMedication).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }
}) 
export const updateMedication = asyncHandler(async (req: ProtectedRequest, res) => {
  try{
      const { id } = req.params
      const objectId = new mongoose.Types.ObjectId(id)
      const existingMedication = await medicationRepo.findById(objectId)
    if (!existingMedication) {
      throw new NotFoundError('Medication not found')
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

    const endTime = new Date(existingMedication.startDate)
    endTime.setFullYear(new Date(existingMedication.startDate).getFullYear() + 1)

    const recurring = generateRecurrings(new Date(existingMedication.startDate), endTime, existingMedication.frequency).slice(1)

    const recurringEvents: RecurringEventDetails[] = recurring.map(date => {
      return {
        userId:existingMedication.userId,
        name: existingMedication.name,
        type: existingMedication.type,
        dosage: existingMedication.dosage,
        time: existingMedication.time,
        mealTime: existingMedication.mealTime,
        frequency: existingMedication.frequency,
        reminder: existingMedication.reminder,
        notificationScheduled: false,
        startDate:date,
        createdAt: existingMedication.createdAt,
        updatedAt:existingMedication.updatedAt,
        headEvent: objectId,
      }
    })
    existingMedication.recurrings = recurringEvents

    const updatedMedication = await medicationRepo.update(objectId, existingMedication)
      return new SuccessResponse('Medication updated successfully', updatedMedication).send(res)
  }catch(error){
    handleErrorResponse(error, res)
  }})


  export const deleteMedication = asyncHandler(async (req: ProtectedRequest, res) => {
    try{
        const { id } = req.params
        const objectId = new mongoose.Types.ObjectId(id)
        const deletedMedication = await medicationRepo.deleteById(objectId)
        if (!deletedMedication) {
            throw new BadRequestError('Medication not found')
         }
        return new SuccessResponse('Medication deleted successfully', deletedMedication).send(res)
    }catch(error){
      handleErrorResponse(error, res)
    }})

    export const updateTestMedication = asyncHandler(async (req: ProtectedRequest, res) => {

      try {
        const { id } = req.params
        const objectId = new mongoose.Types.ObjectId(id)
    
        const updatedMedication = await medicationRepo.update(objectId, req.body)
        if (!updatedMedication) {
          throw new NotFoundError('Medication not found')
        }
      new SuccessResponse('Medication updated successfully', updatedMedication).send(res)
      
      } catch (error) {
        handleErrorResponse(error, res)
      }
    })


