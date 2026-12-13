import { ProtectedRequest } from "app-request"
import asyncHandler from "../../../helpers/asyncHandler"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import vitalsRepo from "../repositories/vitalsRepo"
import { Types } from "mongoose"
import { SuccessResponse } from "../../../core/ApiResponse"
import { BadRequestError } from "../../../core/ApiError"
import doctorPatientRepo from "../repositories/doctorPatientRepo"

export const getAllVitals =  asyncHandler(async(req: ProtectedRequest, res) => {
    try{
        const { id } = req.params
        const objectId = new Types.ObjectId(id)
        const isAllowed = doctorPatientRepo.isAllowed(req.user._id, objectId)
        if(!isAllowed) throw new BadRequestError ('You are not allowed to see this data')
        const vitals = await vitalsRepo.findLatestVitals(req.user._id, objectId)
        new SuccessResponse ('vitals found', vitals).send(res)
        
    }catch(error){
        handleErrorResponse(error,res)
    }
})
export const getAllWeight =  asyncHandler(async(req: ProtectedRequest, res) => {
    try{
        const { id } = req.params
        const objectId = new Types.ObjectId(id)
        const isAllowed = doctorPatientRepo.isAllowed(req.user._id, objectId)
        if(!isAllowed) throw new BadRequestError ('You are not allowed to see this data')
        const weight = await vitalsRepo.findWeight(req.user._id, objectId)
        new SuccessResponse ('weights found', weight).send(res)
        
    }catch(error){
        handleErrorResponse(error,res)
    }
})
export const getAllBp =  asyncHandler(async(req: ProtectedRequest, res) => {
    try{
        const { id } = req.params
        const objectId = new Types.ObjectId(id)
        const isAllowed = doctorPatientRepo.isAllowed(req.user._id, objectId)
        if(!isAllowed) throw new BadRequestError ('You are not allowed to see this data')
        const bp = await vitalsRepo.findBp(req.user._id, objectId)
        new SuccessResponse ('BPs found', bp).send(res)
        
    }catch(error){
        handleErrorResponse(error,res)
    }
})

export const getAllBs =  asyncHandler(async(req: ProtectedRequest, res) => {
    try{
        const { id } = req.params
        const objectId = new Types.ObjectId(id)
        const isAllowed = doctorPatientRepo.isAllowed(req.user._id, objectId)
        if(!isAllowed) throw new BadRequestError ('You are not allowed to see this data')
        const bs = await vitalsRepo.findBs(req.user._id, objectId)
        new SuccessResponse ('BSs found', bs).send(res)
        
    }catch(error){
        handleErrorResponse(error,res)
    }
})

export const getBpGraphData = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const { id } = req.params
      const userId = new Types.ObjectId(id)
      const isAllowed = doctorPatientRepo.isAllowed(req.user._id, userId)
      if(!isAllowed) throw new BadRequestError ('You are not allowed to see this data')
      if (!req.body.month || !req.body.year) {
        throw new BadRequestError("Month or year is not provided")
      }
  
      let nextMonth = req.body.month - 1
      let nextYear = req.body.year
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
  
      const graphData = await vitalsRepo.computeAggregateBp(pipeline, req.user._id, userId)
    
      new SuccessResponse("Bp graph data", graphData).send(res)
    } catch (error) {
      handleErrorResponse(error, res)
    }
  })

  export const getWeightGraph = asyncHandler(async (req: ProtectedRequest, res) => {
    
    try {
     const { id } = req.params
     const userId = new Types.ObjectId(id)
     const isAllowed = doctorPatientRepo.isAllowed(req.user._id, userId)
     if(!isAllowed) throw new BadRequestError ('You are not allowed to see this data')
      if (!req.body.month || !req.body.year) {
        throw new BadRequestError("Month or year is not provided")
      }
  
      let nextMonth = req.body.month - 1
      let nextYear = req.body.year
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
  
      const graphData = await vitalsRepo.computeAggregateWeight(weightPipeline, req.user._id, userId)
      new SuccessResponse("Weight graph data", graphData).send(res)
    } catch(error) {
      handleErrorResponse(error, res)
    }
  })

  
export const getBsGraph = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const { id } = req.params
      const userId = new Types.ObjectId(id)
      const isAllowed = doctorPatientRepo.isAllowed(req.user._id, userId)
      if(!isAllowed) throw new BadRequestError ('You are not allowed to see this data')
      if (!req.body.month || !req.body.year) {
        throw new BadRequestError("Month or year is not provided")
      }
  
      let nextMonth = req.body.month - 1
      let nextYear = req.body.year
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
  
      const graphData = await vitalsRepo.computeAggregateBs(sugarPipeline, req.user._id,userId)
      new SuccessResponse("Sugar level graph data", graphData).send(res)
    } catch(error) {
      handleErrorResponse(error, res)
    }
  })