import { RoleRequest } from 'app-request'
import mongoose from 'mongoose'
import { SuccessResponse } from '../../../core/ApiResponse'
import Session from '../model/sessionModel'
import sessionRepo from '../repository/sessionRepo'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { NotFoundError } from '../../../core/ApiError'

export const createSession = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const exist = await sessionRepo.findByUser(req.body.userId)
    if (exist != null){
      const updated = await sessionRepo.update(req.body.userId,req.body)
      new SuccessResponse('Session updated successfully', updated).send(res)
    }
    else{
    const createdSession = await sessionRepo.create({
      userId: req.body.userId,
      accessToken: req.body.accessToken,
      refreshToken: req.body.refreshToken,
    } as unknown as Session)

    new SuccessResponse('Session created successfully', createdSession).send(res)
  }}
  catch (error) {
    handleErrorResponse(error, res)
  }

})

export const getSessionById = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const session = await sessionRepo.findById(objectId)
    if (!session) {
      throw new NotFoundError('Session not found')
    }
    new SuccessResponse('Session found', session).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }
})

export const getSessionByUser = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const userId = req.params.id
    const session = await sessionRepo.findByUser(userId)
    new SuccessResponse('Session found', session).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }
})

export const updateSession= asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const updatedSession = await sessionRepo.update(id, req.body)
    if (!updatedSession) {
      throw new NotFoundError('Session not found')
    }
    return new SuccessResponse('Session updated successfully', updatedSession).send(res)
  } catch (error){
    handleErrorResponse(error, res)
  }
})

export const deleteSession = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const success = await sessionRepo.deleteById(objectId)
    if (success)
      return new SuccessResponse('Session deleted successfuly', {}).send(res)
    if (!success)
      throw new NotFoundError('Session not found')
  } catch(error) {
    handleErrorResponse(error, res)
  }
})

