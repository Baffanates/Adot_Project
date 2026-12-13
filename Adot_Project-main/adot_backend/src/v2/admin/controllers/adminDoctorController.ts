import { ProtectedRequest } from "app-request"
import asyncHandler from "../../../helpers/asyncHandler"
import adminDoctorRepo from "../repositories/adminDoctorRepo"
import { SuccessResponse } from "../../../core/ApiResponse"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import { Types } from "mongoose"
import { NotFoundError } from "../../../core/ApiError"

export const getFilteredAndSortUsers = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const pageNumber = parseInt(req.query.pageNumber as string)
      const limit = parseInt(req.query.limit as string)
     
        const statusFilter: string | undefined = req.query.status as string | undefined
        const statusFilterArray: string[] | undefined = statusFilter
          ? statusFilter.split(',').map(status => status.trim())
          : undefined
  
      const searchQuery = req.query.keyword as string
      const filterOptions = {
        sortBy: req.query.sortBy as 'name' | 'date' |'year',
        sortOrder: req.query.sortOrder as 'asc' | 'desc',
        status: statusFilterArray as string [] | undefined,
        searchQuery: searchQuery as string | ""
      }
  
      const filteredUsers = await adminDoctorRepo.findFilteredAndSorted(filterOptions, pageNumber, limit)
  
      return new SuccessResponse('Users found', filteredUsers ).send(res)
    } catch (error) {
      handleErrorResponse(error, res)
    }
  })
  export const getDoctorById = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const { id } = req.params
      const objectId = new Types.ObjectId(id)
      const user = await adminDoctorRepo.findById(objectId)
  
      if (!user) {
        throw new NotFoundError("User not found")
      }
      new SuccessResponse("User found", user).send(res)
    } catch (error) {
      handleErrorResponse(error, res)
    }
  })
  