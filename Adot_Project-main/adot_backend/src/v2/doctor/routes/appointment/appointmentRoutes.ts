import express from 'express'
import { createAppointment, getAllAppointments, updateAppointment, deleteAppointment, getAllAppointmentsofDoctor, getNextUpcomingAppointment, getAppointmentOfNext30Days } from '../../controllers/appointmentController'
import { isAuthorizedDoctor } from "../../../../middlewares/doctor/authorization"


const doctorAppointmentRouter = express.Router()

doctorAppointmentRouter.post('/v2/appointment/create', isAuthorizedDoctor, createAppointment)
doctorAppointmentRouter.get('/v2/appointments', isAuthorizedDoctor, getAllAppointments)
doctorAppointmentRouter.put('/v2/appointment/:id', isAuthorizedDoctor, updateAppointment)
doctorAppointmentRouter.delete('/v2/appointment/:id', isAuthorizedDoctor, deleteAppointment)
doctorAppointmentRouter.get('/v2/appointments/all', isAuthorizedDoctor, getAllAppointmentsofDoctor)
doctorAppointmentRouter.get('/v2/appointments/upcoming', isAuthorizedDoctor,getNextUpcomingAppointment)
doctorAppointmentRouter.get('/v2/appointments/next30days', isAuthorizedDoctor,getAppointmentOfNext30Days)



export default doctorAppointmentRouter

