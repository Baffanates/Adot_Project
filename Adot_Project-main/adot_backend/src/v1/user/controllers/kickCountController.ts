import { SuccessResponse } from '../../../core/ApiResponse'
import { ProtectedRequest, RoleRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import kickRepo from '../repository/kickcountRepo'
import mongoose from 'mongoose' 
import Kick from '../model/kickCounterModel'
import { BadRequestError, NotFoundError } from '../../../core/ApiError'
import { ObjectId } from 'mongodb'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import toolUsersRepo from '../repository/toolUsersRepo'
  
export const createKick = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const incomingDate = Date.now()
    const dateObject = new Date(incomingDate)

    const formattedDate = new Date(
      dateObject.getFullYear(),
      dateObject.getMonth(),
      dateObject.getDate()
    )

    const userId = req.body.userId

    const existingKick = await kickRepo.findKickByDateAndUserId(
      formattedDate,
      userId
    )

    if (existingKick) {
      const updatedCount = {
        _id: existingKick._id,
        count: existingKick.count + Number(req.body.count), 
        date: formattedDate, 
        userId: userId,
      }

      const updatedKick = await kickRepo.update(existingKick._id, updatedCount)
      new SuccessResponse('Kick updated successfully', updatedKick).send(res)
    } else {
      const toolData = {userId: req.user._id, action: 'Create', toolName: 'Kick Counter', createdAt: new Date(), updatedAt:new Date()}

      await toolUsersRepo.create(toolData)
      const createdKick = await kickRepo.create({
        count: Number(req.body.count), 
        date: formattedDate, 
        userId: userId,
      } as unknown as Kick)
 
      new SuccessResponse('Kick created successfully', createdKick).send(res)
    }

  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getKickId = asyncHandler(async (req: RoleRequest, res) => {
    try{
        const { id } = req.params
        const objectId = new mongoose.Types.ObjectId(id)
        const kick = await kickRepo.findById(objectId)
        if (!kick) {
            throw new BadRequestError('Kick not found')
        }
    new SuccessResponse('Kick found', kick).send(res)
  } catch(error){
    handleErrorResponse(error, res)
  }})
  
  export const getAllKick = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const userId = req.user._id
      const kick = await kickRepo.findAllByUser(userId)
      const toolData = {userId: req.user._id, action: 'Read', toolName: 'Kick Counter', createdAt: new Date(), updatedAt:new Date()}
      await toolUsersRepo.create(toolData)
      new SuccessResponse('Kick found', kick).send(res)
    } catch(error) {
      handleErrorResponse(error, res)
    }
  })
 
export const updateKick = asyncHandler(async (req: RoleRequest, res) => {
    try{
        const { id } = req.params
        const objectId = new mongoose.Types.ObjectId(id)
        const updatedKick = await kickRepo.update(objectId, req.body)
        if (!updatedKick) {
            throw new BadRequestError('Kick not found')
         }
        throw new SuccessResponse('Kick updated successfully', updatedKick).send(res)
    }catch(error){
      handleErrorResponse(error, res)
    }})
  
export const deleteKick = asyncHandler(async (req: RoleRequest, res) => {
    try{
        const { id } = req.params
        const objectId = new mongoose.Types.ObjectId(id)
        const success = await kickRepo.deleteById(objectId)
        if (success)
           return new SuccessResponse('Kick deleted successfuly',{}).send(res)
        if (!success)
          throw new NotFoundError('Kick not found')
    }catch(error){
      handleErrorResponse(error, res)
    }})

export const getGraph = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    if (!req.body.month || !req.body.year) {
      throw new BadRequestError('Month or year is not provided')
    }

    let nextMonth = req.body.month + 1
    let nextYear = req.body.year
    const userId = new ObjectId(req.user._id)

    if (nextMonth === 13) {
      nextMonth = 1
      nextYear += 1
    }

    const pipeline = [  {
    $match: {
      userId: userId,
      updatedAt: {
          $gte: new Date(`${req.body.year}-${req.body.month}-01T00:00:00.000Z`),
          $lt: new Date(`${nextYear}-${nextMonth}-01T00:00:00.000Z`),
        },
    },
  },
  {
    $group: {
      _id: {
        day: { $dayOfMonth: '$updatedAt' },
      },
      totalKickCounts: { $sum: '$count' },
    },
  },
  {
    $project: {
      _id: 0,
      day: '$_id.day',
      totalKickCounts: 1,
    },
  },
  {
    $sort: { day: 1 },
  },
  ]


    const graphData = await kickRepo.computeAggregate(pipeline)
    const toolData = {userId: req.user._id, action: 'Read', toolName: 'Kick Counter', createdAt: new Date(), updatedAt:new Date()}
      await toolUsersRepo.create(toolData)
    new SuccessResponse("Graph data", graphData).send(res)
  }

  catch(error) {
    handleErrorResponse(error, res)
  }
})

