import { SuccessResponse } from '../../../core/ApiResponse'
import { ProtectedRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import kickCounterRepo from '../repositories/kickCounterRepo'
import { Types } from 'mongoose'
import { BadRequestError } from '../../../core/ApiError'
  

  
  export const getAllKickByUser = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const { id } = req.params
      const userId = new Types.ObjectId(id)
      const kick = await kickCounterRepo.findAllByUser(req.user._id, userId)
      if (kick == null) throw new BadRequestError('This data is not shared with you')
      new SuccessResponse('Kick found', kick).send(res)
    } catch(error) {
      handleErrorResponse(error, res)
    }
  })
 


