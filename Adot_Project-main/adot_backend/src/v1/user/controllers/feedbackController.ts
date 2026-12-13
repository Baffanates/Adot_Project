import { ProtectedRequest } from 'app-request'
import { InternalError } from '../../../core/ApiError'
import { SuccessResponse } from '../../../core/ApiResponse'
import Feedback from '../model/feedbackModel'
import feedbackRepo from '../repository/feedbackRepo'
import asyncHandler from '../../../helpers/asyncHandler'

export const createFeedback = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const createdFeedback = await feedbackRepo.create({
      userId: req.user._id,
      feedback: req.body.feedback,
      rating: req.body.rating,
      isAnonymous: req.body.isAnonymous,
    } as Feedback)
    new SuccessResponse('Feedback created successfully', createdFeedback).send(res)
  } catch (error) {
    throw new InternalError('Could not create feedback')
  }
})


