import { SuccessResponse } from '../../../core/ApiResponse'
import { RoleRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import SampleRepo from '../repository/sampleRepo'
import mongoose from 'mongoose' 
import { NotFoundError } from '../../../core/ApiError'

// Create a new sample
export const createSample = asyncHandler(async (req: RoleRequest, res) => {
  const sample = await SampleRepo.create(req.body)
  new SuccessResponse('Sample created successfully', sample).send(res)
})

// Get a sample by ID
export const getSampleById = asyncHandler(async (req: RoleRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const sample = await SampleRepo.findById(objectId)
  if (!sample) {
    throw new NotFoundError('Sample not found')
  }
  new SuccessResponse('Sample found', sample).send(res)
})

// Update a sample by ID
export const updateSample = asyncHandler(async (req: RoleRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const updatedSample = await SampleRepo.update(objectId, req.body)
  if (!updatedSample) {
    throw new NotFoundError('Sample not found')
  }
  new SuccessResponse('Sample updated successfully', updatedSample).send(res)
})

// Delete a sample by ID
export const deleteSample = asyncHandler(async (req: RoleRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const success = await SampleRepo.deleteById(objectId)
  if (!success) {
    throw new NotFoundError('Sample not found')
  }
  res.status(204).end()
})
