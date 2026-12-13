import { ProtectedRequest, RoleRequest } from "app-request"
import { ObjectId } from "mongodb"
import mongoose from "mongoose"
import { NotFoundResponse, SuccessMsgResponse, SuccessResponse } from "../../../core/ApiResponse"
import Sugar from "../model/sugarModel"
import sugarRepo from "../repository/sugarRepo"
import asyncHandler from "../../../helpers/asyncHandler"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import toolUsersRepo from "../repository/toolUsersRepo"
import { BadRequestError, NotFoundError } from "../../../core/ApiError"

export const createSugar = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const createdSugar = await sugarRepo.create({
      userId: req.user._id,
      unit: req.body.unit,
      value: req.body.bloodSugarLevel,
      flag: req.body.bloodSugarData.alertFlag,
      min: req.body.bloodSugarData.ranges.min,
      max: req.body.bloodSugarData.ranges.max,
      createdAt: req.body.createdAt,
    } as unknown as Sugar)
    const toolData = {userId: req.user._id, action: 'Create', toolName: 'Blood Sugar', createdAt: new Date(), updatedAt:new Date()}
    await toolUsersRepo.create(toolData)
    new SuccessResponse("Sugar created successfully", createdSugar).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getSugarById = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const sugar = await sugarRepo.findById(objectId)
    if (!sugar) {
      throw new NotFoundError('Sugar not found')
    }
    new SuccessResponse("Sugar found", sugar).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }
})

export const getAllSugar = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const userId = req.user._id
    const sugars = await sugarRepo.findAllByUser(userId)
    const toolData = {userId: req.user._id, action: 'Read', toolName: 'Blood Sugar', createdAt: new Date(), updatedAt:new Date()}
    await toolUsersRepo.create(toolData)
    new SuccessResponse("Sugars found", sugars).send(res)
  } catch (error){
    handleErrorResponse(error, res)
  }
})

export const updateSugar = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const updatedRawSugar = {
      unit: req.body.unit,
      value: req.body.bloodSugarLevel,
      flag: req.body.bloodSugarData.alertFlag,
      min: req.body.bloodSugarData.ranges.min,
      max: req.body.bloodSugarData.ranges.max,
      createdAt: req.body.createdAt,
    }
    const updatedSugar = await sugarRepo.update(objectId, updatedRawSugar)
    if (!updatedSugar) {
      return new NotFoundResponse("Sugar not found")
    }
    return new SuccessResponse("Sugar updated successfully", updatedSugar).send(
      res
    )
  } catch(error) {
    handleErrorResponse(error, res)
  }
})

export const deleteSugar = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const success = await sugarRepo.deleteById(objectId)
    if (success)
      return new SuccessMsgResponse("Sugar deleted successfully").send(res)
    if (!success) return new NotFoundResponse("Sugar not found")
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
    else {
      startDate = new Date(nextYear, nextMonth, 1, 0, 0, 0, 0)
      endDate = new Date(nextYear, nextMonth + 1, 1, 0, 0, 0, 0)
    }

    const sugarPipeline = [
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
          _id: {
            month: { $month: '$createdAt' },
            day: { $dayOfMonth: '$createdAt' },
          },
          averageValue: { $last: "$value" }, 
        },
      },
      {
        $project: {
          _id: 0,
          month: "$_id.month",
          day: "$_id.day",
          averageValue: 1,
        },
      },
      {
        $sort: {
          month: 1,
          day: 1,
        },
      },
    ]

    const graphData = await sugarRepo.computeAggregate(sugarPipeline)
    const toolData = {userId: req.user._id, action: 'Read', toolName: 'Blood Sugar', createdAt: new Date(), updatedAt:new Date()}
    await toolUsersRepo.create(toolData)
    new SuccessResponse("Graph data", graphData).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }
})