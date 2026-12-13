import { Types } from 'mongoose'
import ToolUsers, { ToolUsersModel} from '../model/toolUsersModel'

async function create(
    toolUser: ToolUsers,
  ): Promise<{ toolUser: ToolUsers }> {
    const createdToolUser = await ToolUsersModel.create(toolUser)
    return {toolUser:createdToolUser.toObject()}
  }


async function countUniqueUsersByDateAndTool(startDate: Date, endDate: Date, toolName: string): Promise<number> {
    const uniqueUserCount = await ToolUsersModel.aggregate([
      {
        $match: {
          createdAt: { $gte: new Date(startDate), $lt: new Date(endDate) },
          toolName,
        },
      },
      {
        $group: {
          _id: '$userId',
        },
      },
      {
        $count: 'uniqueUserCount',
      },
    ])
  
    return uniqueUserCount.length > 0 ? uniqueUserCount[0].uniqueUserCount : 0
  }
  
 async function findToolUserByDateAndUserId(date: Date, userId: Types.ObjectId): Promise<ToolUsers | null> {
    const nextDay = new Date(date)
    nextDay.setDate(nextDay.getDate() + 1)

    return ToolUsersModel.findOne({
        createdAt: {
            $gte: date,
            $lt: nextDay,
        },
        userId: userId,
    }).lean<ToolUsers>().exec()
}

export default {
  create,
  countUniqueUsersByDateAndTool,
  findToolUserByDateAndUserId
}
