import { ProtectedRequest } from "app-request"
import { SuccessResponse } from '../../../core/ApiResponse'
import asyncHandler from "../../../helpers/asyncHandler"
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { default as activeUsersRepo, default as adminActiveUsersRepo } from "../repository/adminActiveUsersRepo"
import { BadRequestError } from "../../../core/ApiError"


export const getTimeBoundActiveUsers = asyncHandler(async (req: ProtectedRequest, res) => {
  try {

    const { startDate, endDate } = req.query
    if(!startDate || !endDate){
      throw new BadRequestError('Start date and end date are required')
    }
    const startDateTime = new Date(startDate as string)
    const endDateTime = new Date(endDate as string)
    const timeBoundUsers = await activeUsersRepo.findAllTimeBoundActiveUsers(startDateTime, endDateTime)
    new SuccessResponse('Active Users in Time Frame', { count: timeBoundUsers }).send(res)
  } catch (error: any) {
    handleErrorResponse(error, res)
  }
})



interface FilterOptions {
  sortBy?: 'name' | 'lastActive';
  sortOrder?: 'asc' | 'desc';
  status?: 'Pending' | 'Archived' | 'Active' | string[];
  searchQuery: string
}

export const getAllActiveUserWithLastActive = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)

    const statusFilter: string | undefined = req.query.status as string | undefined
    const statusFilterArray: string[] | undefined = statusFilter
      ? statusFilter.split(',').map(status => status.trim())
      : undefined


    const filterOptions: FilterOptions = {
      sortBy: req.query.sortBy as 'name' | 'lastActive',
      sortOrder: req.query.sortOrder as 'asc' | 'desc',
      status: statusFilterArray as string[] | undefined,
      searchQuery: req.query.keyword as string
    }

    const { users, count } = await adminActiveUsersRepo.findFilteredAndSortedWithLastActive(filterOptions, pageNumber, limit)

    return new SuccessResponse('Users found', { users, count }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

