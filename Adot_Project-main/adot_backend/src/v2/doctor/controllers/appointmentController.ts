import { ProtectedRequest } from "app-request"
import moment from 'moment-timezone'
import mongoose, { Types } from "mongoose"
import { BadRequestResponse, SuccessResponse, NotFoundResponse } from "../../../core/ApiResponse"
import asyncHandler from "../../../helpers/asyncHandler"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import { generateRecurrings } from "../../../helpers/recurrenceGenerator"
import { Appointment,  AppointmentModel,  ChecklistItem,  RecurringEventDetails } from "../../../v1/user/model/appointmentModel"
import appointmentRepo from "../repositories/appointmentRepository"
import doctorPatientRepo from "../repositories/doctorPatientRepo"
import { BadRequestError, NotFoundError } from "../../../core/ApiError"
import appointmentRepository from "../repositories/appointmentRepository"

export const createAppointment = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const checklist = (req.body.checklist || []).map((item: any) => ({
            _id: new mongoose.Types.ObjectId(),
            description: item.description,
            completed: item.completed || false,
        }))


        const userTime = moment.tz(`${req.body.date} ${req.body.time}`, 'YYYY-MM-DD h:mma', 'Europe/Moscow')
        const utcTime = userTime.utc().format()

        const docId = new mongoose.Types.ObjectId(req.user._id)
        
        
        if (!req.body.endTime){
            new BadRequestResponse("End time is required").send(res)
        }

        if(!req.body.userId){
            new BadRequestResponse("Patient ID is required").send(res)
        }

        const isAllowed = doctorPatientRepo.isAllowed(req.user._id, req.body.userId)
        if(!isAllowed) throw new BadRequestError ('You do not have access to create appointment for this user')

        const patientId = new mongoose.Types.ObjectId(req.body.userId)
        const doctorPatientInfo = await doctorPatientRepo.getdoctorPatientInfo(patientId, docId)
        if (!doctorPatientInfo) {
            new NotFoundResponse('Patient is not listed for current doctor').send(res)
        }
        
        const endTime = new Date(req.body.endTime)
        const date = new Date(req.body.date)

        if (endTime < date) {
            throw new BadRequestError('End date should be greater than or equal to start date.')
        }

        const recurring = generateRecurrings(new Date(req.body.date), endTime, req.body.frequency).slice(1)
        const headEventId = new Types.ObjectId()
        const recurringEvents: RecurringEventDetails[] = recurring.map(date => {
            return {
                userId: req.body.userId,
                title: req.body.title,
                description: req.body.description,
                date: date,
                time: new Date(utcTime),
                endTime: endTime,
                appointmentType: req.body.appointmentType,
                appointmentLocation: req.body.appointmentLocation,
                frequency: req.body.frequency,
                reminder: req.body.reminder,
                notificationScheduled: false,
                checklist: checklist,
                headEvent: headEventId,
                createdBy:req.user._id
            }
        })

        const createdAppointment = await appointmentRepo.create({
            _id: headEventId,
            userId: req.body.userId, 
            title: req.body.title,
            description: req.body.description,
            date: req.body.date,
            time: utcTime,
            endTime: endTime,
            appointmentType: req.body.appointmentType,
            appointmentLocation: req.body.appointmentLocation,
            frequency: req.body.frequency,
            reminder: req.body.reminder,
            notificationScheduled: false,
            checklist: checklist,
            recurrings: recurringEvents,
            createdBy: req.user._id

        } as unknown as Appointment)
        new SuccessResponse("Appointment created successfully", createdAppointment).send(res)


    } catch (error) {
        handleErrorResponse(error, res)
    }
})

export const getAllAppointments = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const userId = req.query.userId as string
        const filter = req.query.filter as string
        const pageNumber = parseInt(req.query.pageNumber as string)
        const limit = parseInt(req.query.limit as string)
        const skipValue = Math.max(0, limit * (pageNumber - 1))
        const patientId = new mongoose.Types.ObjectId(userId)
        const docId = req.user._id
        const appointments = await appointmentRepo.findAll(patientId, docId, filter)

        
        const isAllowed = doctorPatientRepo.isAllowed(docId, patientId)
        if(!isAllowed) throw new BadRequestError ('You do not have access to see appointments for this user')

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

            const flattenedRecurringAppointments = (appointment.recurrings || []).map((recurring: RecurringEventDetails) => ({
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
        const currentDateTime = new Date()
        const filteredAppointments = filter === 'upcoming'
            ? flattenedAppointments.filter(appointment => new Date(`${appointment.date}`) >= currentDateTime)
            : flattenedAppointments
        
        const paginatedAppointments = filteredAppointments.slice(skipValue, skipValue + limit)
        new SuccessResponse("Appointments found", paginatedAppointments).send(res)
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
        if(req.body.endTime){
            const endDate = new Date(req.body.endTime)
            const date = new Date(req.body.date)

            if (endDate < date) {
                throw new BadRequestError('End date should be greater than or equal to start date.')
            }
        }

        existingAppointment.title = req.body.title || existingAppointment.title
        existingAppointment.description = req.body.description || existingAppointment.description
        existingAppointment.date = req.body.date || existingAppointment.date
        existingAppointment.appointmentType = req.body.appointmentType || existingAppointment.appointmentType
        existingAppointment.appointmentLocation = req.body.appointmentLocation || existingAppointment.appointmentLocation
        existingAppointment.frequency = req.body.frequency || existingAppointment.frequency
        existingAppointment.reminder = req.body.reminder || existingAppointment.reminder
        existingAppointment.endTime = req.body.endTime || existingAppointment.endTime
        existingAppointment.checklist = req.body.checklist || existingAppointment.checklist
        if (req.body.time) {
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

        const endTime = existingAppointment.endTime ? new Date(existingAppointment.endTime) : new Date(existingAppointment.date)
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
        const deletedAppointment = await appointmentRepo.findById(objectId)
        if (!deletedAppointment) {
            throw new NotFoundError('appointment not found')
        }

        const endTime = new Date()
        endTime.setDate(endTime.getDate() - 1)
        deletedAppointment.endTime= endTime
        const recurring = generateRecurrings(new Date(deletedAppointment.date), endTime, deletedAppointment.frequency).slice(1)

        const recurringEvents: RecurringEventDetails[] = recurring.map(date => {
            return {
                userId: deletedAppointment.userId,
                title: deletedAppointment.title,
                description: deletedAppointment.description,
                date: date,
                time: deletedAppointment.time,
                appointmentType: deletedAppointment.appointmentType,
                appointmentLocation: deletedAppointment.appointmentLocation,
                frequency: deletedAppointment.frequency,
                reminder: deletedAppointment.reminder,
                notificationScheduled: false,
                checklist: deletedAppointment.checklist,
                headEvent: objectId,
                endTime:endTime
            }
        })
        deletedAppointment.recurrings = recurringEvents
        const updatedAppointment = await appointmentRepo.update(objectId, deletedAppointment)

        if (!updatedAppointment) {
            throw new NotFoundError('Appointment not found')
        }

        return new SuccessResponse('Appointment deleted successfully', deletedAppointment).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})


export const getAllAppointmentsofDoctor = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const docId = req.user._id
        const appointments = await appointmentRepo.findAllForDoctor(docId)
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

            const flattenedRecurringAppointments = (appointment.recurrings || []).map((recurring: RecurringEventDetails) => ({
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

        await AppointmentModel.populate(flattenedAppointments, { path: 'userId' })
        
        const formattedAppointments = flattenedAppointments.map(appointment => {
            const gmtplus3 = moment.utc(appointment.time).tz('Europe/Moscow')
            const userFriendlyTime = gmtplus3.format('YYYY-MM-DD h:mm A')
        
            const appointmentData = appointment.toObject ? appointment.toObject() : appointment
        
            return {
                ...appointmentData,
                formattedTime: userFriendlyTime,
            }
        })
        new SuccessResponse("Appointments found", {formattedAppointments, count:appointments.length }).send(res)
    } catch (error:any) {
        handleErrorResponse(error, res) 
        
    }
})


export const getNextUpcomingAppointment = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const doctorId = req.user._id 
      const appointment = await appointmentRepository.findNextUpcomingAppointment(doctorId)
      if (!appointment) {
        throw new BadRequestError("No upcoming appointments found")
      }
      new SuccessResponse("Next upcoming appointment found", appointment).send(res)
    } catch (error) {
      handleErrorResponse(error, res)
    }
  })

export const getAppointmentOfNext30Days = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const docId = req.user._id
        const appointments = await appointmentRepo.findAllForDoctor(docId)
        const currentDateTime = new Date()
        const next30Days = new Date(currentDateTime.getTime() + 30 * 24 * 60 * 60 * 1000)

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

            const flattenedRecurringAppointments = (appointment.recurrings || []).map((recurring: RecurringEventDetails) => ({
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
        const filteredAppointments = flattenedAppointments.filter(event => {
            const eventDate = new Date(event.date)

            return eventDate >= currentDateTime && eventDate <= next30Days
        })
        
        const appointmentsCount = filteredAppointments.length
        new SuccessResponse("Appointments found", 
            {
            appointments: filteredAppointments,
            count:appointmentsCount}
        ).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})
  