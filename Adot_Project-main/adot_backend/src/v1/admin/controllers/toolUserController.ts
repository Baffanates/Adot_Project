import asyncHandler from "../../../helpers/asyncHandler"
import { ProtectedRequest } from "app-request"
import toolUsersRepo from '../../user/repository/toolUsersRepo' 
import { SuccessResponse } from '../../../core/ApiResponse'
import { handleErrorResponse } from "../../../helpers/errorHandle"
import { BadRequestError } from "../../../core/ApiError"


export const getTimeBoundToolUsersCount = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { startDate, endDate, toolName } = req.query

    if (!startDate || !endDate || !toolName) {
      throw new Error('startDate, endDate, and toolName are required parameters')
    }

    const validToolNames = ['Kick Counter', 'Contraction Timer', 'Journal', 'Chat', 'Blood Preasure', 'Blood Sugar', 'Weight']

    if (!validToolNames.includes(toolName as string)) {
      throw new BadRequestError('Tool name is not valid')
    }
    const startDateTime = new Date(startDate as string)
    const endDateTime = new Date(endDate as string)

    const uniqueUserCount = await toolUsersRepo.countUniqueUsersByDateAndTool(startDateTime, endDateTime, toolName as string)

    new SuccessResponse(`Unique Tool Users count for ${toolName} in Time Frame`, { count: uniqueUserCount }).send(res)
  } catch (error: any) {
    handleErrorResponse(error, res)
  }
})
