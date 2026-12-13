import express from 'express'
import {
  getNotifications,
  getNotificationById,
  deleteNotification,
  scheduleAppointmentReminders,
  scheduleMedReminders,
  sendScheduledNotifications,
  scheduleFunFactReminders

} from '../../controllers/notificationController'
import { isAuthorized } from '../../../../middlewares/user/authorization'
const notificationRouter = express.Router()


notificationRouter.post('/v1/notifications/schedule/appointments', scheduleAppointmentReminders);
notificationRouter.post('/v1/notifications/schedule/medications', scheduleMedReminders);
notificationRouter.post('/v1/notifications/send', sendScheduledNotifications);
notificationRouter.post('/v1/notifications/schedule/funFact', scheduleFunFactReminders);

notificationRouter.get('/v1/notifications',isAuthorized, getNotifications)
notificationRouter.get('/v1/notification/:id',isAuthorized, getNotificationById)
notificationRouter.delete('/v1/notification/:id',isAuthorized, deleteNotification)

export default notificationRouter
