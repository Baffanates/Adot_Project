import { Types } from 'mongoose'
import ActiveUsers, { ActiveUserModel} from '../model/activeUsersModel'
import { UserModel } from '../../user/model/userModel'

async function findById(id: Types.ObjectId): Promise<ActiveUsers | null> {
  return ActiveUserModel.findOne({ _id: id }).lean().exec()
}
async function create(tgUser: ActiveUsers): Promise<ActiveUsers> {
  const createdUser = await ActiveUserModel.create(tgUser)
  return createdUser.toObject()
}


async function findByDate (): Promise<ActiveUsers | null> {
  return ActiveUserModel.findOne({
    createdAt: { $gte: new Date().setHours(0, 0, 0, 0), $lt: new Date().setHours(23, 59, 59, 999) },
  }).lean().exec()
}
async function update(id: Types.ObjectId, updatedActiveUser: ActiveUsers): Promise<ActiveUsers | null> {
  const updated = await ActiveUserModel.findByIdAndUpdate(id, updatedActiveUser, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await ActiveUserModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

  async function findAllTimeBoundActiveUsers(startDate:Date, endDate:Date): Promise<number> {
    const uniqueUserIds = await ActiveUserModel.distinct('userId', {
      createdAt: { $gte: new Date(startDate), $lt: new Date(endDate) },
    })

    const count = uniqueUserIds.length
    return count
  }
 
  async function getLastActiveUsersDateBefore(date: Date): Promise<Date | null> {
    const result = await ActiveUserModel
      .find({ createdAt: { $lt: date }, isVerified:true })
      .sort({ createdAt: -1 })
      .select('createdAt')
      .limit(1) 
      .lean()
      .exec()
  
    return result && result.length > 0 ? (result[0].createdAt as Date) : null
  }

  async function getActiveUsersCountBeforeDate(date: Date): Promise<number> {
    const count = await ActiveUserModel.countDocuments({ createdAt: { $lte: date } })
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
  
    const stats = await ActiveUserModel.aggregate<any>(pipeline)
    return stats
  }
  
  
  
  async function findCount(
  ): Promise<number> {
    return ActiveUserModel.find().countDocuments()   
  }

async function findCountInRange(
  start: Date, end: Date
): Promise<number> {
  return ActiveUserModel.find().countDocuments({
    createdAt: {
      $gte: start,
      $lt: end
    }
  })

}



const findFilteredAndSortedWithLastActive = async (
  options: FilterOptions,
  pageNumber: number,
  limit: number
) => {
  const { sortBy, sortOrder, status, searchQuery } = options
  const skipValue = Math.max(0, limit * (pageNumber - 1))

  let query = UserModel.aggregate([
    {
      $lookup: {
        from: "userlogging",
        localField: "_id",
        foreignField: "userId",
        as: "userLogs"
      }
    },
    {
      $unwind: {
        path: "$userLogs",
        preserveNullAndEmptyArrays: true
      }
    },
    {
      $group: {
        _id: "$_id",
        firstName: { $first: "$firstName" },
        lastName: { $first: "$lastName" },
        email: { $first: "$email" },
        phoneNumber: { $first: "$phoneNumber" },
        isActive: { $first: "$isActive" },
        lastActive: {
          $max: {
            $cond: {
              if: { $and: [{ $isArray: "$userLogs" }, { $ne: [{ $size: "$userLogs" }, 0] }] },
              then: "$userLogs.createdAt",
              else: "$createdAt"
            }
          }
        },
        isVerified: { $first: "$isVerified" }
      }
    }
  ])
  

  if (status && Array.isArray(status) && status.length > 0) {
    const statusFilters = status.map((s) => {
      switch (s) {
        case 'Archived':
          return { isActive: false }
        case 'Pending':
          return { isVerified: false, isActive: true }
        case 'Active':
          return { isActive: true, isVerified: true }
        default:
          return { isActive: true, isVerified: true }
      }
    })
    query = query.match({ $or: statusFilters })
  }

  // Sorting
  if (sortBy === 'name') {
    query = query.sort({
      firstName: sortOrder === 'asc' ? 1 : -1,
      lastName: sortOrder === 'asc' ? 1 : -1
    })
  } else if (sortBy === 'lastActive') {
    query = query.sort({ lastActive: sortOrder === 'asc' ? 1 : -1 })
  }

  if (searchQuery) {
    const searchFilter = {
      $or: [
        { firstName: { $regex: new RegExp(searchQuery, 'i') } },
        { lastName: { $regex: new RegExp(searchQuery, 'i') } },
      ]
    }
    query = query.match(searchFilter)
  }
  
  const users = await query.exec()
  const paginated = users.slice(skipValue, skipValue + limit) 
  const userCount = users.length

  return { users: paginated, count: userCount  }
}

interface FilterOptions {
  sortBy?: 'name' | 'lastActive';
  sortOrder?: 'asc' | 'desc';
  status?: 'Pending' | 'Archived' | 'Active' | string[];
  searchQuery: string
}


export default {
  findById,
  update,
  deleteById,
  findAllTimeBoundActiveUsers,
  getLastActiveUsersDateBefore,
  getActiveUsersCountBeforeDate,
  getActiveUsesStats,
  findCount,
  findCountInRange,
  findFilteredAndSortedWithLastActive,
  create,
  findByDate
}
