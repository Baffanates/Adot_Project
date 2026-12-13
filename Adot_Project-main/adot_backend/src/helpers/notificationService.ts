import FCM from 'fcm-node'
import { ScheduledNotificationModel } from '../v1/user/model/scheduledNotificationModel'
import { UserModel } from '../v1/user/model/userModel'
import { AppointmentModel } from '../v1/user/model/appointmentModel'
import { MedicationModel } from '../v1/user/model/medicationModel'

const fcm = new FCM(process.env.FCM_TOKEN)

export function saveScheduledNotification(notification: any) {
  const scheduledNotification = new ScheduledNotificationModel(notification)
  return scheduledNotification.save()
}


export async function scheduleAppointmentReminders() {
  
    const now = new Date()
    const roundedNow = new Date(now)
    roundedNow.setMilliseconds(0)
    const upcomingAppointments = await AppointmentModel.find({
      time: { $gte: roundedNow },
      reminder: { $exists: true, $ne: null },
      notificationScheduled: false,
    })
     
    upcomingAppointments.forEach(async (appointment) => {
      const { time, reminder, frequency } = appointment
      const user = await UserModel.findById(appointment.userId)

      if (user && user.deviceToken) {
        const reminderTime = calculateReminderTime(time, reminder, frequency)
        if (reminderTime && reminderTime > now) {
          await saveScheduledNotification({
            userId: user._id,
            deviceToken: user.deviceToken,
            title: appointment.title,
            type: "appointment",
            description: appointment.description,
            appointmentType: appointment.appointmentType,
            appointmentLocation: appointment.appointmentLocation,
            scheduledTime: reminderTime,
            sent: false,
          })

          await AppointmentModel.findByIdAndUpdate(appointment._id, { notificationScheduled: true })
        }
      }
    })
}

export async function scheduleMedReminders() {
    const now = new Date()
    const roundedNow = new Date(now)
    roundedNow.setMilliseconds(0)
    const upcomingMedications = await MedicationModel.find({
      time: { $gte: roundedNow },
      reminder: { $exists: true, $ne: null },
      notificationScheduled: false,
    })
     
    upcomingMedications.forEach(async (medication) => {
      const { time, reminder, frequency } = medication
      const user = await UserModel.findById(medication.userId)

      if (user && user.deviceToken) {
        const reminderTime = calculateReminderTime(time, reminder, frequency)
        if (reminderTime && reminderTime > now) {
          await saveScheduledNotification({
            userId: user._id,
            deviceToken: user.deviceToken,
            type: "medication",
            title: `Medication Reminder: ${medication.name}`,
            description: `Time to take medication: ${medication.type}`,
            scheduledTime: reminderTime,
            sent: false,
          })

          await MedicationModel.findByIdAndUpdate(medication._id, { notificationScheduled: true })
        }
      }
    })
  
}

export function sendPushNotification(deviceToken: any, title: string, body: string) {
    
  const message = {
    to: deviceToken,
    notification: {
      title,
      body,
    },
  }
  fcm.send(message, (err: any, response: any) => {
    if (err) {
      // eslint-disable-next-line no-console
      console.error('Error sending push notification:', err)
    } else {
      // eslint-disable-next-line no-console
      console.log('Push notification sent successfully:', response)
    }
  })
}

export async function startNotificationScheduler() {
  
    const now = new Date()
    
    const pendingNotifications = await ScheduledNotificationModel.find({
      scheduledTime: { $lte: now },
      sent: false,
    })

    pendingNotifications.forEach(async (notification) => {
      const { deviceToken, title, description } = notification

      sendPushNotification(deviceToken, title, description)
      
      await ScheduledNotificationModel.findByIdAndUpdate(notification._id, { sent: true })
    })
  }

  function calculateReminderTime(appointmentTime: string | number | Date, reminder: any, frequency: any) {
    const appointmentDateTime = new Date(appointmentTime)
    let reminderTime
  
    appointmentDateTime.setMinutes(appointmentDateTime.getMinutes() - getMinutes(reminder))
  
    switch (frequency) {
      case 'Every day':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 1) // 1 day
        break
      case 'Every 2 days':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 2) // 2 days
        break
      case 'Every week':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 7) // 3 days
        break
      case 'Every 2 weeks':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 14)  
        break
      case 'Every month':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 30)  
        break
      case 'Every 3 months':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 90)  
        break
      case 'Every 6 months':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 180) 
        break 
      case 'Every year':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 360)  
        break
      case 'None':
        reminderTime = new Date(appointmentDateTime)
        break
      case 'Every 4 hours':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 4 / 24)  
        break
      case 'Every 6 hours':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 6 / 24)  
        break
      case 'Every 8 hours':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 8 / 24)  
        break
      case 'Every 12 hours':
        reminderTime = calculateNextOccurrence(appointmentDateTime, 12 / 24)  
        break
      default:
        reminderTime = new Date(appointmentDateTime)
        break
    }
  
    return reminderTime
  }
  
  function calculateNextOccurrence(baseDateTime: Date, daysToAdd: number) {
    const now = new Date()
    const nextOccurrence = new Date(baseDateTime)
  
    while (nextOccurrence < now) {
      nextOccurrence.setDate(nextOccurrence.getDate() + daysToAdd)
    }
  
    return nextOccurrence
  }
  
  function getMinutes(reminder: any) {
    switch (reminder) {
      case '10 mins before':
        return 10
      case '30 mins before':
        return 30
      case '1 hour before':
        return 60
      case '1 day before':
        return 24 * 60
      default:
        return 0
    }
  }
  
  
