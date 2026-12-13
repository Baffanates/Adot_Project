import moment from 'moment-timezone'
import { Types } from 'mongoose'
import { Appointment, AppointmentModel, ChecklistItem, RecurringEventDetails } from "../../../v1/user/model/appointmentModel"
import doctorPatients, { DoctorPatientModel } from '../models/doctorPatientModel'
import { RRule } from 'rrule'

async function create(appointment: Appointment): Promise<Appointment> {
  const createdAppointment = await AppointmentModel.create(appointment)
  return createdAppointment.toObject()
}

async function findById(id: Types.ObjectId): Promise<Appointment | null> {
  const appointment = await AppointmentModel.findOne({ _id: id }).lean().exec()
  if (!appointment) {
    return null
  }
  const gmtplus3 = moment.utc(appointment.time).tz('Europe/Moscow')
  const userFriendlyTime = gmtplus3.format('YYYY-MM-DD h:mm A')

  const formattedAppointment = {
    ...appointment,
    formattedTime: userFriendlyTime,
  }
  return formattedAppointment
}
async function findAll(id: Types.ObjectId, docId: Types.ObjectId, filter: string): Promise<any[]> {
  let appointments: Appointment[] = []
  if (filter === 'all') {
    appointments = await findDetailedAppointment({ userId: id, createdBy: docId })
  }
  else if (filter === 'upcoming') {
    const currentDateTime = new Date()
    appointments = await findDetailedAppointment({
      userId: id,
      createdBy: docId,
      $or: [
        { date: { $gte: currentDateTime } },
        { 'recurrings.date': { $gte: currentDateTime } }
      ]
    })
  }

  const formattedAppointments = appointments.map((appointment) => {
    const gmtplus3 = moment.utc(appointment.time).tz('Europe/Moscow')
    const userFriendlyTime = gmtplus3.format('YYYY-MM-DD h:mm A')

    return {
      ...appointment,
      formattedTime: userFriendlyTime,
    }
  })
  return formattedAppointments 
}
async function findAllForDoctor(docId: Types.ObjectId): Promise<any[]> {
  const appointments = await findDetailedAppointment({ createdBy: docId })

  const formattedAppointments = appointments.map((appointment) => {
    const gmtplus3 = moment.utc(appointment.time).tz('Europe/Moscow')
    const userFriendlyTime = gmtplus3.format('YYYY-MM-DD h:mm A')

    return {
      ...appointment,
      formattedTime: userFriendlyTime,
    }
  })

  return formattedAppointments
}
async function findDetailedAppointment(
  query: Record<string, unknown>,
): Promise<Appointment[]> {
  return AppointmentModel.find(query)
    .lean()
    .exec()
}

async function update(id: Types.ObjectId, updatedAppointment: Appointment): Promise<Appointment | null> {
  const updated = await AppointmentModel.findByIdAndUpdate(id, updatedAppointment, { new: true })
  return updated ? updated.toObject() : null
}


async function updateChecklistItem(appointmentId: Types.ObjectId, checklistItemId: Types.ObjectId, updatedChecklistItem: Partial<ChecklistItem>): Promise<Appointment | null> {
  const appointment = await AppointmentModel.findById(appointmentId)

  if (!appointment) {
    return null
  }

  const checklistItemIndex = appointment.checklist.findIndex(item => item._id.equals(checklistItemId))

  if (checklistItemIndex === -1) {
    return null
  }

  appointment.checklist[checklistItemIndex] = {
    ...appointment.checklist[checklistItemIndex],
    ...updatedChecklistItem,
  }

  const updatedAppointment = await appointment.save()
  return updatedAppointment.toObject()
}


async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await AppointmentModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}


async function isAllowed(doctorId: Types.ObjectId, userId: Types.ObjectId): Promise<boolean> {
  const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })

  if (!doctorPatient) return false
  if (doctorPatient.requestStatus == false) return false
  return true
}

async function findAllForUserFlattened(userId: Types.ObjectId) {
  const appointments = await AppointmentModel.find({ createdBy: userId })
    .populate('userId')
    .lean()
    .exec()

  const flattenedAppointments = appointments.flatMap(appointment => {
    const flattenedMainAppointment = {
      headEvent: appointment._id,
      userId: appointment.userId,
      title: appointment.title,
      description: appointment.description,
      date: appointment.date,
      time: appointment.time,
      endTime: appointment.endTime,
      reminder: appointment.reminder,
      frequency: appointment.frequency,
      notificationScheduled: appointment.notificationScheduled,
      checklist: appointment.checklist,
      createdAt: appointment.createdAt,
      updatedAt: appointment.updatedAt,
    }

    const flattenedRecurringAppointments = (appointment.recurrings || []).map((recurring: RecurringEventDetails) => ({
      userId: recurring.userId,
      title: recurring.title,
      description: recurring.description,
      date: recurring.date,
      time: recurring.time,
      endTime: recurring.endTime,
      reminder: recurring.reminder,
      frequency: recurring.frequency,
      notificationScheduled: recurring.notificationScheduled,
      checklist: recurring.checklist,
      headEvent: recurring.headEvent,
      createdAt: appointment.createdAt,
      updatedAt: appointment.updatedAt,
    }))

    return [flattenedMainAppointment, ...flattenedRecurringAppointments]
  })

  return flattenedAppointments
}


async function findNextUpcomingAppointment(userId: Types.ObjectId) {
  const now = new Date()
  const appointments = await findAllForUserFlattened(userId)

  const upcomingAppointments = appointments.filter(appointment => {
    return appointment.date > now || (appointment.date === now && appointment.time > now)
  }).sort((a, b) => {
    const dateComparison = a.date.getTime() - b.date.getTime()
    if (dateComparison !== 0) return dateComparison
    return (a.time ? a.time.getTime() : 0) - (b.time ? b.time.getTime() : 0)
  })

  if (upcomingAppointments.length === 0) {
    return null
  }

  const nextAppointment = upcomingAppointments[0]

  const gmtplus3 = moment.utc(nextAppointment.time).tz('Europe/Moscow')
  const userFriendlyTime = gmtplus3.format('YYYY-MM-DD h:mm A')

  return {
    ...nextAppointment,
    formattedTime: userFriendlyTime,
  }
}

 const getRRuleFrequency = (frequency: string): [number, number] => {
    const frequencyMap: { [key: string]: [number, number] } = {
        'Every day': [RRule.DAILY, 1],
        'Every 2 days': [RRule.DAILY, 2],
        'Every week': [RRule.WEEKLY, 1],
        'Every 2 weeks': [RRule.WEEKLY, 2],
        'Every month': [RRule.MONTHLY, 1],
        'Every 3 months': [RRule.MONTHLY, 3],
        'Every 6 months': [RRule.MONTHLY, 6],
        'Every year': [RRule.YEARLY, 1],
        'Every 4 hours': [RRule.DAILY, 1],
        'Every 6 hours': [RRule.DAILY, 1], 
        'Every 8 hours': [RRule.DAILY, 1], 
        'Every 12 hours': [RRule.DAILY, 1]
    }

    return frequencyMap[frequency]
}


 const generateRecurrings = (startDate: Date, endDate: Date, Eventfreq: string) => {
    if (Eventfreq === 'None') return []
    const [frequency, interval] = getRRuleFrequency(Eventfreq)
    const rrule = new RRule({
        freq: frequency,
        dtstart: new Date(startDate),
        until: new Date(endDate),
        interval: interval,
    })
    
    return rrule.all()
}

 const getRRuleFrequency = (frequency: string): [number, number] => {
    const frequencyMap: { [key: string]: [number, number] } = {
        'Every day': [RRule.DAILY, 1],
        'Every 2 days': [RRule.DAILY, 2],
        'Every week': [RRule.WEEKLY, 1],
        'Every 2 weeks': [RRule.WEEKLY, 2],
        'Every month': [RRule.MONTHLY, 1],
        'Every 3 months': [RRule.MONTHLY, 3],
        'Every 6 months': [RRule.MONTHLY, 6],
        'Every year': [RRule.YEARLY, 1],
        'Every 4 hours': [RRule.DAILY, 1],
        'Every 6 hours': [RRule.DAILY, 1], 
        'Every 8 hours': [RRule.DAILY, 1], 
        'Every 12 hours': [RRule.DAILY, 1]
    }

    return frequencyMap[frequency]
}


 const generateRecurrings = (startDate: Date, endDate: Date, Eventfreq: string) => {
    if (Eventfreq === 'None') return []
    const [frequency, interval] = getRRuleFrequency(Eventfreq)
    const rrule = new RRule({
        freq: frequency,
        dtstart: new Date(startDate),
        until: new Date(endDate),
        interval: interval,
    })
    
    return rrule.all()
}
export default {
  create,
  findById,
  findAll,
  update,
  deleteById,
  updateChecklistItem,
  findAllForDoctor,
  isAllowed,
  findNextUpcomingAppointment,
  findAllForUserFlattened,
  generateRecurrings
}
