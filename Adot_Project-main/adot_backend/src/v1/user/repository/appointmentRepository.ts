import moment from 'moment-timezone'
import { Types } from 'mongoose'
import { Appointment, AppointmentModel, ChecklistItem } from '../model/appointmentModel'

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
async function findAll(id: Types.ObjectId): Promise<any[]> {
  const appointments = await findDetailedAppointment({ userId: id })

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



export default {
  create,
  findById,
  findAll,
  update,
  deleteById,
  updateChecklistItem
}
