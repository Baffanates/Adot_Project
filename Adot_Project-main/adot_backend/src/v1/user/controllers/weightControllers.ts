import { ProtectedRequest, RoleRequest } from "app-request"
import { ObjectId } from "mongodb"
import mongoose, { Types } from "mongoose"
import { BadRequestError } from "../../../core/ApiError"
import { NotFoundResponse, SuccessMsgResponse, SuccessResponse } from "../../../core/ApiResponse"
import Weight from "../model/weightModel"
import weightRepo from "../repository/weightRepo"
import asyncHandler from "../../../helpers/asyncHandler"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import toolUsersRepo from "../repository/toolUsersRepo"

export const createWeight = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    let value_kg = 0
    let value_lb = 0
    if(req.body.unit === 'kg'){
      value_kg = req.body.weight
      value_lb = parseFloat((value_kg * 2.2).toFixed(1))
    }
    if(req.body.unit === 'lb'){
      value_lb = req.body.weight
      value_kg = parseFloat((value_lb/2.2).toFixed(1))
    }
    
    const createdWeight = await weightRepo.create({
      userId: new Types.ObjectId(req.user._id),
      unit: req.body.unit,
      value_kg: value_kg,
      value_lb: value_lb,
      flag: req.body.weightData.alertFlag,
      createdAt: req.body.createdAt,
    } as unknown as Weight)

    const toolData = {userId: req.user._id, action: 'Create', toolName: 'Weight', createdAt: new Date(), updatedAt:new Date()}
    await toolUsersRepo.create(toolData)
    new SuccessResponse("Weight created successfully", createdWeight).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getWeightById = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const weight = await weightRepo.findById(objectId)
    if (!weight) {
      throw new BadRequestError("Weight not found")
    }
    new SuccessResponse("Weight found", weight).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }
})

export const getAllWeight = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const userId = req.user._id
    const weights = await weightRepo.findAllByUser(userId)
    const toolData = {userId: req.user._id, action: 'Read', toolName: 'Weight', createdAt: new Date(), updatedAt:new Date()}
    await toolUsersRepo.create(toolData)
    new SuccessResponse("Weights found", weights).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }
})

export const updateWeight = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    let value_kg = 0
    let value_lb = 0
    if (req.body.unit === 'kg') {
      value_kg = req.body.weight
      value_lb = parseFloat((value_kg * 2.2).toFixed(1))
    }
    if (req.body.unit === 'lb') {
      value_lb = req.body.weight
      value_kg = parseFloat((value_lb / 2.2).toFixed(1))
    }
    const updatedRawWeight = {
      unit: req.body.unit,
      value_kg: value_kg,
      value_lb: value_lb,
      flag: req.body.weightData.alertFlag,
      createdAt: req.body.createdAt,
    }
    const updatedweight = await weightRepo.update(objectId, updatedRawWeight)
    if (!updatedweight) {
      throw new BadRequestError("Weight not found")
    }
    throw new SuccessResponse(
      "Weight updated successfully",
      updatedweight
    ).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }
})

export const deleteWeight = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const success = await weightRepo.deleteById(objectId)
    if (success)
      return new SuccessMsgResponse("Weight deleted successfully").send(res)
    if (!success) return new NotFoundResponse("Weight not found")
  } catch(error) {
    handleErrorResponse(error, res)
  }
})

export const getGraph = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    if (!req.body.month || !req.body.year) {
      throw new BadRequestError("Month or year is not provided")
    }

    let nextMonth = req.body.month - 1
    let nextYear = req.body.year
    const userId = new ObjectId(req.user._id)
    let startDate = new Date()
    let endDate = new Date()
    if (req.body.month === 12) {
      nextMonth = 0
      nextYear += 1
      startDate = new Date(req.body.year, req.body.month - 1, 1, 0, 0, 0, 0)
      endDate = new Date(nextYear, nextMonth, 1, 0, 0, 0, 0)
    }
    else{
      startDate = new Date(nextYear, nextMonth, 1, 0, 0, 0, 0)
      endDate = new Date(nextYear, nextMonth + 1, 1, 0, 0, 0, 0)
    }

    const weightPipeline = [
      {
        $match: {
          userId,
          createdAt: {
            $gte: startDate, 
            $lt: endDate, 
          },
        },
      },
      {
        $group: {
          _id: { $dayOfMonth: "$createdAt" },
          averageValue: { $last: "$value_kg" }, 
        },
      },
      {
        $project: {
          _id: 0,
          day: "$_id",
          averageValue: "$averageValue", 
        },
      },
      {
        $sort: { day: 1 },
      },
    ]

    const graphData = await weightRepo.computeAggregate(weightPipeline)
    const toolData = {userId: req.user._id, action: 'Read', toolName: 'Weight', createdAt: new Date(), updatedAt:new Date()}
    await toolUsersRepo.create(toolData)
    new SuccessResponse("Graph data", graphData).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }
})
