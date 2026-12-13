import User, { UserModel } from '../model/userModel'
import { Types } from 'mongoose'
import KeystoreRepo from './keystoreRepo'
import Keystore from '../model/keystoreModel'
import { calculateAge } from '../../../helpers'

async function exists(id: Types.ObjectId): Promise<boolean> {
  const user = await UserModel.exists({ _id: id, status: true })
  return user !== null && user !== undefined
}

async function findPrivateProfileById(
  id: Types.ObjectId,
): Promise<User | null> {
  return UserModel.findOne({ _id: id })
    .lean<User>()
    .exec()
}

async function findById(id: Types.ObjectId): Promise<User | null> {
  return UserModel.findOne({ _id: id})
    .lean()
    .exec()
}

async function findByIdforSavedInsight(id: Types.ObjectId): Promise<User | null> {
  return UserModel.findOne({ _id: id})
    .select('+savedInsights')
    .lean()
    .exec()
}

async function findByEmail(email: string): Promise<User | null> {
  return UserModel.findOne({ email: email })
    .lean()
    .exec()
}

async function findByPhone(phone: string): Promise<User | null> {
   const user = await UserModel.findOne({ phoneNumber: phone })
    .lean()
    .exec()
    return user
}
async function findAll(): Promise<User[]> {
  return findDetailedUsers({ status: true })
}
async function findDetailedUsers(
  query: Record<string, unknown>,
): Promise<User[]> {
  return UserModel.find(query)
    .lean()
    .exec()
}
async function create(
  user: User,
): Promise<{ user: User; }> {
  const now = new Date()

  user.createdAt = user.updatedAt = now
  const createdUser = await UserModel.create(user)
  return {
    user: { ...createdUser.toObject(), role: user.role },
  }
}

async function update(
  user: User,
  accessTokenKey: string,
  refreshTokenKey: string,
): Promise<{ user: User; keystore: Keystore }> {
  user.updatedAt = new Date()
  await UserModel.updateOne({ _id: user._id }, { $set: { ...user } })
    .lean()
    .exec()
  const keystore = await KeystoreRepo.create(
    user,
    accessTokenKey,
    refreshTokenKey,
  )
  return { user: user, keystore: keystore }
}

async function updateInfo(user: User): Promise<any> {
  user.updatedAt = new Date()
  return UserModel.updateOne({ _id: user._id }, { $set: { ...user } })
    .lean()
    .exec()
}


async function calculateWeekAndTrimester(userId: Types.ObjectId) {
  const { weekOfPregnancy, trimester } = await calcPregnancyInfo(userId)
  return { weekOfPregnancy, trimester }
}

async function calculateGestationInfo(userId: Types.ObjectId){
  const {trimester, weekOfPregnancy, currMenustral} = await calcPregnancyInfo(userId)

  let gestationalPeriod = 280
  const currentDate = new Date()
  const dueDate = new Date(currMenustral)
  dueDate.setDate(dueDate.getDate() + gestationalPeriod)
  const timeDiffDue = dueDate.getTime() - currentDate.getTime()
  let months = Math.floor(timeDiffDue / (30.44 * 24 * 60 * 60 * 1000))
  let remainingDays = Math.floor(
    (timeDiffDue % (30.44 * 24 * 60 * 60 * 1000)) / (24 * 60 * 60 * 1000)
  )
  const user = await findById(userId)
  if( user && user.gestationalAge && user.firstUltrasoundDate)
  {
    gestationalPeriod = 280 - (weekOfPregnancy * 7)
    months = Math.floor(gestationalPeriod / 30.44)
    const gestationalPeriodMillis = gestationalPeriod * 24 * 60 * 60 * 1000
    remainingDays = Math.floor(
      (gestationalPeriodMillis % (30.44 * 24 * 60 * 60 * 1000)) / (24 * 60 * 60 * 1000)
    )
  }
 
  return { weekOfPregnancy, trimester, months, remainingDays }
}



async function calcPregnancyInfo(userId: Types.ObjectId) {
    const user = await UserModel.findById(userId)
    if (!user){
      throw new Error('User not found')
    }

    const currentDate = new Date()
    const currMenustral = user.lastManstrialCycle
    const timeDiff = Math.max(currentDate.getTime() - currMenustral.getTime(), 1)
    const daysPassed = Math.max(Math.floor(timeDiff / (1000 * 60 * 60 * 24)), 1)
    let weekOfPregnancy = Math.ceil(daysPassed / 7)
    if (user.gestationalAge && user.firstUltrasoundDate) {
      const dateToday = new Date() 
  
      const firstUltrasoundDate = new Date(user.firstUltrasoundDate)
  
      const timeDifference = dateToday.getTime() - firstUltrasoundDate.getTime()
  
      const weekDifference = Math.ceil(timeDifference / (1000 * 60 * 60 * 24 * 7))
  
      weekOfPregnancy = user.gestationalAge + weekDifference
  }
  
    const trimester = Math.ceil(weekOfPregnancy / 13)
    return {trimester, weekOfPregnancy, currMenustral}

    }
    
async function deleteAccount(userId:Types.ObjectId):Promise<any>{
  return UserModel.deleteOne({_id:userId})
}


async function findAllTimeBoundRegisteredUsers(startDate:Date, endDate:Date): Promise<number> {
  return UserModel.countDocuments({
      createdAt: { $gte: new Date(startDate), $lt: new Date(endDate) },
    })
  }

async function getLastRegisteredDateBefore(date: Date): Promise<Date | null> {
  const result = await UserModel
    .find({ createdAt: { $lt: date } })
    .sort({ createdAt: -1 })
    .select('createdAt')
    .limit(1) 
    .lean()
    .exec()

  return result && result.length > 0 ? (result[0].createdAt as Date) : null
}



async function getRegisteredUsersCountBeforeDate(date: Date): Promise<number> {
  const count = await UserModel.countDocuments({ createdAt: { $lte: date }, isVerified:true })
  return count
}

async function getUsersAddedStats(startDate: Date, endDate: Date): Promise<any[]> {
    const pipeline: any[] = [
      {
        $match: {
          createdAt: { $gte: startDate, $lte: endDate },isVerified:true
        },
      },
      {
        $group: {
          _id: { $dateToString: { format: '%Y-%m-%d', date: '$createdAt' } },
          count: { $sum: 1 },
        },
      },
      {
        $sort: { _id: 1 },
      },
    ]

    const stats = await UserModel.aggregate<any>(pipeline)
    return stats
  
}

async function findCount(
  ): Promise<number> {
    return UserModel.find().countDocuments()   
  }
async function getUsersCountByNumberOfChildren(): Promise<{ [key: string]: number }> {
  const counts = await UserModel.aggregate([
    {
      $group: {
        _id: '$numofchildren',
        count: { $sum: 1 },
      },
    },
  ])

  const result: { [key: string]: number } = { '0': 0, '1': 0, '2': 0, '3+': 0 }

  counts.forEach((entry: any) => {
    const key = entry._id !== null ? entry._id.toString() : '0'

    if (entry._id !== null && entry._id >= 3) {
      result['3+'] += entry.count
    } else {
      result[key] = entry.count
    }
  })

  return result
}
async function getUsersCountByAgeRange(): Promise<{ [key: string]: number }> {
  const users = await UserModel.find({}, 'dateOfBirth')

  const ageRanges: [number, number][] = [
    [0, 15], [16, 20],[21, 25], [26, 30], [31, 35],[36, 40], [41, 45], [46, 50],[51, Infinity], 
  ]

  const result: { [key: string]: number } = {}
  ageRanges.forEach(([start, end]) => {
    const key = `${start}-${end === Infinity ? '>' : end}`
    result[key] = 0
  })

  users.forEach((user) => {
    const age = calculateAge(user.dateOfBirth)
    const range = ageRanges.find(([start, end]) => age >= start && age <= end)
    if (range) {
      const [start, end] = range
      const key = `${start}-${end === Infinity ? '>' : end}`
      result[key]++
    }
  })

  return result
}

async function findCountInRange(
  start: Date, end: Date
): Promise<number> {
  return UserModel.find().countDocuments({
    createdAt: {
      $gte: start,
      $lt: end
    },
    isVerified:true
  })

}

export default {
  exists,
  findPrivateProfileById,
  findById,
  findByEmail,
  findByPhone,
  create,
  update,
  updateInfo,
  findAll,
  findByIdforSavedInsight,
  calculateWeekAndTrimester,
  calculateGestationInfo,
  deleteAccount,
  findAllTimeBoundRegisteredUsers,
  getLastRegisteredDateBefore,
  getRegisteredUsersCountBeforeDate,
  getUsersAddedStats,
  findCount,
  getUsersCountByNumberOfChildren,
  getUsersCountByAgeRange,
  findCountInRange
}