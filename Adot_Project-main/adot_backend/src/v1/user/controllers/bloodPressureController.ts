import { ProtectedRequest, RoleRequest } from "app-request"
import { ObjectId } from "mongodb"
import mongoose from "mongoose"
import { BadRequestError, NotFoundError } from "../../../core/ApiError"
import { SuccessMsgResponse, SuccessResponse } from "../../../core/ApiResponse"
import BP from "../model/bloodPressureModel"
import bpRepo from "../repository/bloodPreasureRepo"
import toolUsersRepo from "../repository/toolUsersRepo"
import asyncHandler from "../../../helpers/asyncHandler"
import { handleErrorResponse } from "../../../helpers/errorHandle"

export const createBp = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const createdBp = await bpRepo.create({
      userId: req.user._id,
      unit: req.body.unit,
      systolic: req.body.systolicPressure,
      diastolic: req.body.diastolicPressure,
      flag: req.body.bloodPressureData.alertFlag,
      sysmin: req.body.bloodPressureData.ranges.systolic.min,
      sysmax: req.body.bloodPressureData.ranges.systolic.max,
      diamin: req.body.bloodPressureData.ranges.diastolic.min,
      diamax: req.body.bloodPressureData.ranges.diastolic.max,
      createdAt: req.body.createdAt,
    } as unknown as BP)
    const toolData = { userId: req.user._id, action: 'Create', toolName: 'Blood Preasure', createdAt: new Date(), updatedAt: new Date() }
    await toolUsersRepo.create(toolData)
    new SuccessResponse("Bp created successfully", createdBp).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getBpId = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const bp = await bpRepo.findById(objectId)
    if (!bp) {
      throw new BadRequestError("Bp not found")
    }
    new SuccessResponse("Bp found", bp).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getAllBp = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const userId = req.user._id
    const bps = await bpRepo.findAllByUser(userId)
    const toolData = { userId: req.user._id, action: 'Read', toolName: 'Blood Preasure', createdAt: new Date(), updatedAt: new Date() }
    await toolUsersRepo.create(toolData)
    new SuccessResponse("Bp found", bps).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const updateBp = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const updatedRawBp = {
      unit: req.body.unit,
      systolic: req.body.systolicPressure,
      diastolic: req.body.diastolicPressure,
      flag: req.body.bloodPressureData.alertFlag,
      sysmin: req.body.bloodPressureData.ranges.systolic.min,
      sysmax: req.body.bloodPressureData.ranges.systolic.max,
      diamin: req.body.bloodPressureData.ranges.diastolic.min,
      diamax: req.body.bloodPressureData.ranges.diastolic.max,
      createdAt: req.body.createdAt,
      updatedAt: req.body.updatedAt
    }
    const updatedBp = await bpRepo.update(objectId, updatedRawBp)
    if (!updatedBp) {
      throw new BadRequestError("Bp not found")
    }
    throw new SuccessResponse("Bp updated successfully", updatedBp).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const deleteBp = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const success = await bpRepo.deleteById(objectId)
    if (success)
      return new SuccessMsgResponse("Bp deleted successfully").send(res)
    if (!success) throw new NotFoundError("Bp not found")
  } catch (error) {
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

    const pipeline = [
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
            month: { $month: "$createdAt" },
            day: { $dayOfMonth: "$createdAt" },
          },
          systolic: { $last: "$systolic" }, 
          diastolic: { $last: "$diastolic" }, 
        },
      },
      {
        $project: {
          _id: 0,
          month: "$_id.month",
          day: "$_id.day",
          systolic: 1,
          diastolic: 1,
        },
      },
      {
        $sort: {
          month: 1,
          day: 1,
        },
      },
    ]

    const graphData = await bpRepo.computeAggregate(pipeline)
    const toolData = { userId: req.user._id, action: 'Read', toolName: 'Blood Preasure', createdAt: new Date(), updatedAt: new Date() }
    await toolUsersRepo.create(toolData)
    new SuccessResponse("Graph data", graphData).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
