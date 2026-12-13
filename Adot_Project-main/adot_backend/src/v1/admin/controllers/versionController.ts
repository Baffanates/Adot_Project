import asyncHandler from "../../../helpers/asyncHandler"
import versionRepo from "../repository/versionRepo"
import { ProtectedRequest } from "app-request"
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { SuccessMsgResponse, SuccessResponse, } from '../../../core/ApiResponse'
import { Types } from "mongoose"

export const getVersionByVersionNumber = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { number } = req.params
     const num = parseInt(number)
    let version = await versionRepo.findByVersion(num)
    if (!version){
      version = await versionRepo.create({
        versionNumber: num,
        isActive:true,
        createdAt: new Date (Date.now()),
        updatedAt:new Date (Date.now())
      })  
    }
    new SuccessResponse('Version found', { version }).send(res)
  } catch (error: any) {
    handleErrorResponse(error, res)
  }
})

export const UpdateStatus = asyncHandler(async (req: ProtectedRequest, res) => {
  const { id } = req.params
  try {
    const versionId = new Types.ObjectId(id)
    await versionRepo.updateStatus(versionId)
    new SuccessMsgResponse('Version status updated successfully').send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
 

export const Update = asyncHandler(async (req: ProtectedRequest, res) => {
  const { id } = req.params
  try {
    const versionId = new Types.ObjectId(id)
    const updated = await versionRepo.update(versionId, req.body)
    new SuccessResponse('Version updated successfully',updated ).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


