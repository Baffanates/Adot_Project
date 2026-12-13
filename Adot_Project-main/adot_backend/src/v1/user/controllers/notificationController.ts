import { SuccessResponse } from '../../../core/ApiResponse'
import asyncHandler from '../../../helpers/asyncHandler'
import notificationRepo from '../repository/notificationRepository'
import * as notificationService from '../../../helpers/notificationService'
import * as funFactScheduler from '../../../helpers/funFactScheduler'

import mongoose from 'mongoose'
import { ProtectedRequest } from 'app-request'
import { NotFoundError } from '../../../core/ApiError'

export const getNotifications = asyncHandler(async (req: ProtectedRequest, res) => {
  const userId = req.user._id
  const notifications = await notificationRepo.findAllByUser(userId)
  new SuccessResponse('Notifications retrieved successfully', notifications).send(res)
})

export const getNotificationById = asyncHandler(async (req, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const notification = await notificationRepo.findById(objectId)
  if (!notification) {
    throw new NotFoundError('Notification not found')
  }
  new SuccessResponse('Notification found', notification).send(res)
})

export const deleteNotification = asyncHandler(async (req, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const success = await notificationRepo.deleteById(objectId)
  if (!success) {
    throw new NotFoundError('Notfication  not found')
  }
  res.status(204).end()
})

export const scheduleAppointmentReminders = asyncHandler(async (req, res) => {
  const success = await notificationService.scheduleAppointmentReminders();
  new SuccessResponse('Appointment reminders scheduled', success).send(res);
});

export const scheduleMedReminders = asyncHandler(async (req, res) => {
  const success = await notificationService.scheduleMedReminders();
  new SuccessResponse('Medication reminders scheduled', success).send(res);
});


export const scheduleFunFactReminders = asyncHandler(async (req, res) => {
  const success = await funFactScheduler.scheduleFunFactNotifications();
  new SuccessResponse('Funfact reminders scheduled', success).send(res);
});

export const sendScheduledNotifications = asyncHandler(async (req, res) => {
  const success = await notificationService.startNotificationScheduler();
  new SuccessResponse('Scheduled notifications sent', success).send(res);
});
