import { Types } from 'mongoose'
import TelegramActiveUsers, { TelegramActiveUserModel} from '../model/telegramActiveUsersModel'

async function create(tgUser: TelegramActiveUsers): Promise<TelegramActiveUsers> {
  const createdUser = await TelegramActiveUserModel.create(tgUser)
  return createdUser.toObject()
}

async function findById(id: Types.ObjectId): Promise<TelegramActiveUsers | null> {
  return TelegramActiveUserModel.findOne({ _id: id }).lean().exec()
}
async function findByDate (): Promise<TelegramActiveUsers | null> {
  return TelegramActiveUserModel.findOne({
    createdAt: { $gte: new Date().setHours(0, 0, 0, 0), $lt: new Date().setHours(23, 59, 59, 999) },
  }).lean().exec()
}

async function update(id: Types.ObjectId, updatedActiveUser: TelegramActiveUsers): Promise<TelegramActiveUsers | null> {
  const updated = await TelegramActiveUserModel.findByIdAndUpdate(id, updatedActiveUser, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await TelegramActiveUserModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

  async function findAllTimeBoundActiveUsers(startDate:Date, endDate:Date): Promise<number> {
    const uniqueUserIds = await TelegramActiveUserModel.distinct('userId', {
      createdAt: { $gte: new Date(startDate), $lt: new Date(endDate) },
    })

    const count = uniqueUserIds.length
    return count
  }
 
  async function getLastActiveUsersDateBefore(date: Date): Promise<Date | null> {
    const result = await TelegramActiveUserModel
      .find({ createdAt: { $lt: date } })
      .sort({ createdAt: -1 })
      .select('createdAt')
      .limit(1) 
      .lean()
      .exec()
  
    return result && result.length > 0 ? (result[0].createdAt as Date) : null
  }
  
  
  
  async function getActiveUsersCountBeforeDate(date: Date): Promise<number> {
    const count = await TelegramActiveUserModel.countDocuments({ createdAt: { $lte: date } })
    return count
  }
  
  async function getActiveUsesStats(startDate: Date, endDate: Date): Promise<any[]> {
    const pipeline: any[] = [
      {
        $match: {
          createdAt: { $gte: startDate, $lte: endDate },
        },
      },
      {
        $group: {
          _id: { $dateToString: { format: '%Y-%m-%d', date: '$createdAt' } },
          uniqueUserIds: { $addToSet: '$userId' },
        },
      },
      {
        $project: {
          _id: 1,
          count: { $size: '$uniqueUserIds' },
        },
      },
      {
        $sort: { _id: 1 },
      },
    ]
  
    const stats = await TelegramActiveUserModel.aggregate<any>(pipeline)
    return stats
  }
  
  
  
  async function findCount(
  ): Promise<number> {
    return TelegramActiveUserModel.find().countDocuments()   
  }
async function findCountInRange(
  start: Date, end: Date
): Promise<number> {
  return TelegramActiveUserModel.find().countDocuments({
    createdAt: {
      $gte: start,
      $lt: end
    }
  })

}

export default {
  create,
  findById,
  findByDate,
  update,
  deleteById,
  findAllTimeBoundActiveUsers,
  getLastActiveUsersDateBefore,
  getActiveUsersCountBeforeDate,
  getActiveUsesStats,
  findCount,
  findCountInRange
}
