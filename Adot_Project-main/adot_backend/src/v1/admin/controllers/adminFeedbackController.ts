import { ProtectedRequest } from 'app-request'
import {  InternalError } from '../../../core/ApiError'
import { SuccessResponse } from '../../../core/ApiResponse'
import asyncHandler from '../../../helpers/asyncHandler'
import feedbackRepo from '../../user/repository/feedbackRepo'


export const getAllFeedback = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const feedbackList = await feedbackRepo.findAll()
      new SuccessResponse('All feedback retrieved successfully', feedbackList).send(res)
    } catch (error) {
      throw new InternalError('Could not retrieve feedback')
    }
  })