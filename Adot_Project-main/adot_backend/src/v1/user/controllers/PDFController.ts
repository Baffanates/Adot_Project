import { SuccessResponse } from '../../../core/ApiResponse'
import { ProtectedRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import bpRepo from "../repository/bloodPreasureRepo"
import kickRepo from '../repository/kickcountRepo'
import sugarRepo from "../repository/sugarRepo"
import weightRepo from "../repository/weightRepo"
import ctRepo from '../repository/contractionTimerRepo'
import userRepo from "../repository/userRepo"
import { handleErrorResponse } from '../../../helpers/errorHandle'

export const generatePDF = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const userId = req.user._id

      const bps = await bpRepo.findAllByUser(userId)
      const cts = await ctRepo.findAllByUser(userId)
      const kick = await kickRepo.findAllByUser(userId)
      const sugars = await sugarRepo.findAllByUser(userId)
      const weights = await weightRepo.findAllByUser(userId)
      const user = await userRepo.findPrivateProfileById(userId)
  
      const combinedData = {
        user,
        bps,
        cts,
        kick,
        sugars,
        weights
      }
  
      new SuccessResponse('PDF data populated successfully', combinedData).send(res)
  
    } catch (error) {
      handleErrorResponse(error, res)
    }
  })
  
  export default { generatePDF }