import express from 'express'
import { createAppointment, getAllAppointments, updateAppointment, deleteAppointment, updateChecklistItem, updateTestAppointment } from '../../controllers/appointmentController'
import { isAuthorized } from '../../../../middlewares/user/authorization' // Fix import path
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'


const appointmentRouter = express.Router()


appointmentRouter.post('/v1/appointment/create',isAuthorized,loggerMiddleware('Appointment', false),createAppointment)
appointmentRouter.get('/v1/appointments',isAuthorized, loggerMiddleware('Appointment', false),getAllAppointments)
appointmentRouter.put('/v1/appointment/:id',isAuthorized, loggerMiddleware('Appointment', false), updateAppointment)
appointmentRouter.delete('/v1/appointment/:id', isAuthorized,loggerMiddleware('Appointment', false),deleteAppointment)
appointmentRouter.patch('/v1/appointment/:id/checklist/:checklistItemId',isAuthorized,loggerMiddleware('Appointment', false), updateChecklistItem)

appointmentRouter.put('/v1/appointment/test/:id',isAuthorized, loggerMiddleware('Appointment', false), updateTestAppointment)


export default appointmentRouter