import { Types } from 'mongoose'
import ScheduledNotification, { ScheduledNotificationModel} from '../model/scheduledNotificationModel'

async function findNotifications() {
    return ScheduledNotificationModel.find({ sent: true }).lean().exec()
}

async function findAllByUser(id:Types.ObjectId): Promise<ScheduledNotification[]> {
  return findDetailedNotification({userId: id})
}

async function findDetailedNotification(
  query: Record<string, unknown>,
): Promise<ScheduledNotification[]> {
  return ScheduledNotificationModel.find(query)
    .lean()
    .exec()
}

async function findNotificationById(id: any) {
  return ScheduledNotificationModel.findOne({ _id: id }).lean().exec()
}

async function deleteNotificationById(id: any) {
  const result = await ScheduledNotificationModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

export default {
  find: findNotifications,
  findById: findNotificationById,
  deleteById: deleteNotificationById,
  findAllByUser
}
