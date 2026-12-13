import { ProtectedRequest } from "app-request"
import moment from 'moment-timezone'
import mongoose, { Types } from "mongoose"
import { BadRequestError, InternalError, NotFoundError } from "../../../core/ApiError"
import { SuccessResponse } from "../../../core/ApiResponse"
import asyncHandler from "../../../helpers/asyncHandler"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import { generateRecurrings } from "../../../helpers/recurrenceGenerator"
import { Appointment, ChecklistItem, RecurringEventDetails } from "../model/appointmentModel"
import appointmentRepo from "../repository/appointmentRepository"

export const createAppointment = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const checklist = (req.body.checklist || []).map((item: any) => ({
      _id: new mongoose.Types.ObjectId(),
      description: item.description,
      completed: item.completed || false,
    }))


    const userTime = moment.tz(`${req.body.date} ${req.body.time}`, 'YYYY-MM-DD h:mma', 'Europe/Moscow')
    const utcTime = userTime.utc().format()
    const endTime = new Date(req.body.date)
    endTime.setFullYear(new Date(req.body.date).getFullYear() + 1)
    const recurring = generateRecurrings(new Date(req.body.date), endTime, req.body.frequency).slice(1)
    const headEventId = new Types.ObjectId()
    const recurringEvents: RecurringEventDetails[] = recurring.map(date => {
      return {
        userId: req.user._id,
        title: req.body.title,
        description: req.body.description,
        date: date,
        time: new Date(utcTime),
        appointmentType: req.body.appointmentType,
        appointmentLocation: req.body.appointmentLocation,
        frequency: req.body.frequency,
        reminder: req.body.reminder,
        notificationScheduled: false,
        checklist: checklist,
        headEvent: headEventId,
      }
    })

    const createdAppointment = await appointmentRepo.create({
      _id: headEventId,
      userId: req.user._id,
      title: req.body.title,
      description: req.body.description,
      date: req.body.date,
      time: utcTime,
      appointmentType: req.body.appointmentType,
      appointmentLocation: req.body.appointmentLocation,
      frequency: req.body.frequency,
      reminder: req.body.reminder,
      notificationScheduled: false,
      checklist: checklist,
      recurrings: recurringEvents

    } as unknown as Appointment)
    new SuccessResponse("Appointment created successfully", createdAppointment).send(res)

  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getAppointment = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const appointment = await appointmentRepo.findById(objectId)
    if (!appointment) {
      throw new BadRequestError("Appointment not found")
    }
    new SuccessResponse("Appointment found", appointment).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getAllAppointments = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const appointments = await appointmentRepo.findAll(req.user._id)

    const flattenedAppointments = appointments.flatMap(appointment => {
      const flattenedMainAppointment = {
        headEvent: appointment._id,
        userId: appointment.userId,
        title: appointment.title,
        description: appointment.description,
        date: appointment.date,
        time: appointment.time,
        reminder: appointment.reminder,
        frequency: appointment.frequency,
        notificationScheduled: appointment.notificationScheduled,
        checklist: appointment.checklist,
        createdAt: appointment.createdAt,
        updatedAt: appointment.updatedAt,
        formattedTime: appointment.formattedTime,
      }

      const flattenedRecurringAppointments = (appointment.recurrings || []).map((recurring:RecurringEventDetails) => ({
        userId: recurring.userId,
        title: recurring.title,
        description: recurring.description,
        date: recurring.date,
        time: recurring.time,
        reminder: recurring.reminder,
        frequency: recurring.frequency,
        notificationScheduled: recurring.notificationScheduled,
        checklist: recurring.checklist,
        headEvent: recurring.headEvent,
        createdAt: appointment.createdAt,
        updatedAt: appointment.updatedAt,
        formattedTime: appointment.formattedTime,
      }))

      return [flattenedMainAppointment, ...flattenedRecurringAppointments]
    })


    new SuccessResponse("Appointments found", flattenedAppointments).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const updateAppointment = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)

    const existingAppointment = await appointmentRepo.findById(objectId)
    if (!existingAppointment) {
      throw new NotFoundError('Appointment not found')
    }

    existingAppointment.title = req.body.title || existingAppointment.title
    existingAppointment.description = req.body.description || existingAppointment.description
    existingAppointment.date = req.body.date || existingAppointment.date
    existingAppointment.appointmentType = req.body.appointmentType || existingAppointment.appointmentType
    existingAppointment.appointmentLocation = req.body.appointmentLocation || existingAppointment.appointmentLocation
    existingAppointment.frequency = req.body.frequency || existingAppointment.frequency
    existingAppointment.reminder = req.body.reminder || existingAppointment.reminder
    
    if(req.body.time){
      const userTime = moment.tz(`${existingAppointment.date} ${req.body.time}`, 'YYYY-MM-DD h:mma', 'Europe/Moscow')
      const utcTime = userTime.utc().format()
      existingAppointment.time = new Date(utcTime)
    }
    const updatedChecklist = req.body.checklist || []
        const updatedItemIds = updatedChecklist.map((item: ChecklistItem) => item._id.toString())
        
        existingAppointment.checklist.forEach((existingItem: ChecklistItem, index: number) => {
            const existingItemId = existingItem._id.toString()
            if (!updatedItemIds.includes(existingItemId)) {
                existingAppointment.checklist.splice(index, 1) 
            }
        })
        
        updatedChecklist.forEach((updatedItem: ChecklistItem) => {
            const existingItem = existingAppointment.checklist.find((item: ChecklistItem) => {
                if (updatedItem._id) {
                    return item._id.toString() === updatedItem._id.toString()
                } else {
                    return false
                }
            })

      if (existingItem) {
        existingItem.description = updatedItem.description || existingItem.description
        existingItem.completed = updatedItem.completed
      } else {
        existingAppointment.checklist = existingAppointment.checklist.filter(existingItem =>
          updatedItem._id ? existingItem._id.toString() !== updatedItem._id.toString() : true
        )

        const newChecklistItem: ChecklistItem = {
          _id: new mongoose.Types.ObjectId(),
          description: updatedItem.description,
          completed: updatedItem.completed || false,
        }

        existingAppointment.checklist.push(newChecklistItem)
      }
    })

    const endTime = new Date(existingAppointment.date)
    endTime.setFullYear(new Date(existingAppointment.date).getFullYear() + 1)

    const recurring = generateRecurrings(new Date(existingAppointment.date), endTime, existingAppointment.frequency).slice(1)
    
    const recurringEvents: RecurringEventDetails[] = recurring.map(date => {
      return {
        userId: existingAppointment.userId,
        title: existingAppointment.title,
        description: existingAppointment.description,
        date: date,
        time: existingAppointment.time,
        appointmentType: existingAppointment.appointmentType,
        appointmentLocation: existingAppointment.appointmentLocation,
        frequency: existingAppointment.frequency,
        reminder: existingAppointment.reminder,
        notificationScheduled: false,
        checklist: existingAppointment.checklist,
        headEvent: objectId,
      }
    })
    
    existingAppointment.recurrings = recurringEvents
    

    const updatedAppointment = await appointmentRepo.update(objectId, existingAppointment)
    
    if (!updatedAppointment) {
      throw new BadRequestError('Appointment not found')
    }

    new SuccessResponse('Appointment updated successfully', updatedAppointment).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})



export const deleteAppointment = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const deletedAppointment = await appointmentRepo.deleteById(objectId)
    if (!deletedAppointment) {
      throw new BadRequestError('appointment not found')
    }
    return new SuccessResponse('Appointment deleted successfully', deletedAppointment).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const updateChecklistItem = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id: appointmentId, checklistItemId } = req.params
    const objectId = new mongoose.Types.ObjectId(appointmentId)
    const checklistItemObjectId = new mongoose.Types.ObjectId(checklistItemId)

    const appointment = await appointmentRepo.findById(objectId)

    if (!appointment) {
      throw new BadRequestError('Appointment not found')
    }

    const checklistItemIndex = appointment.checklist.findIndex((item) =>
      item._id.equals(checklistItemObjectId)
    )

    if (checklistItemIndex === -1) {
      throw new BadRequestError('Checklist item not found')
    }

    const updatedChecklistItem = {
      ...appointment.checklist[checklistItemIndex],
      ...req.body,
    }

    appointment.checklist[checklistItemIndex] = updatedChecklistItem

    const updatedAppointment = await appointmentRepo.update(objectId, appointment)

    if (!updatedAppointment) {
      throw new InternalError('Failed to update appointment')
    }

    return new SuccessResponse('Checklist item updated successfully', updatedAppointment).send(res)
  } catch (error) {
    throw new InternalError('Could not update the checklist item')
  }
})


export const updateTestAppointment = asyncHandler(async (req: ProtectedRequest, res) => {

  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)

    const updatedAppointment = await appointmentRepo.update(objectId, req.body)
    if (!updatedAppointment) {
      throw new NotFoundError('Appointment not found')
    }
  new SuccessResponse('Appointment updated successfully', updatedAppointment).send(res)
  
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


