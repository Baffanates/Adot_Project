import { SuccessResponse } from '../../../core/ApiResponse'
import { RoleRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import FunFactRepo from '../repository/adminFunfactRepo'
import mongoose from 'mongoose'
import { NotFoundError } from '../../../core/ApiError'
import { handleErrorResponse } from '../../../helpers/errorHandle'

export const createFunFact = asyncHandler(async (req: RoleRequest, res) => {
  const funFact = await FunFactRepo.create(req.body)
  new SuccessResponse('Fun Fact created successfully', funFact).send(res)
})

export const getFunFactById = asyncHandler(async (req: RoleRequest, res) => {
  try{
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const funFact = await FunFactRepo.findById(objectId)
  if (!funFact) {
    throw new NotFoundError('Fun Fact not found')
  }
  new SuccessResponse('Fun Fact found', funFact).send(res)
}catch(error){
  handleErrorResponse(error, res)
}
})

export const updateFunFact = asyncHandler(async (req: RoleRequest, res) => {
  try{
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const updatedFunFact = await FunFactRepo.update(objectId, req.body)
  if (!updatedFunFact) {
    throw new NotFoundError('Fun Fact not found')
  }
  new SuccessResponse('Fun Fact updated successfully', updatedFunFact).send(res)
}catch(error){
  handleErrorResponse(error, res)
}
})

export const deleteFunFact = asyncHandler(async (req: RoleRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const success = await FunFactRepo.deleteById(objectId)
  if (!success) {
    throw new NotFoundError('Fun Fact not found')
  }
  res.status(204).end()
})
