import { SuccessResponse } from '../../../core/ApiResponse'
import { ProtectedRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import contentActionRepo from '../repository/adminContentActionRepo'

export const getPopularInsights = asyncHandler(async(req: ProtectedRequest, res)=>{
    try{
        const pageNumber = parseInt(req.query.pageNumber as string)
        const limit = parseInt(req.query.limit as string)
        const filterOptions = {
            sortBy: req.query.sortBy as 'view' | 'rank' | 'completion' | 'popularity' |'title',
            sortOrder: req.query.sortOrder as 'asc' | 'desc',
          }
        const { startDate, endDate } = req.query
        const startDateTime = new Date(startDate as string)
        const endDateTime = new Date(endDate as string)
       const insights = await contentActionRepo.findAllTimeBoundInsightPopularity(startDateTime, endDateTime, filterOptions, pageNumber, limit)
       new SuccessResponse('Insights found',insights).send(res)
    }catch(error){
      handleErrorResponse(error, res)
    }
  })

  export const getPopularTopics = asyncHandler(async(req: ProtectedRequest, res)=>{
    try{
        const pageNumber = parseInt(req.query.pageNumber as string)
        const limit = parseInt(req.query.limit as string)
        const filterOptions = {
            sortBy: req.query.sortBy as 'view' | 'rank' | 'completion' | 'popularity' |'title',
            sortOrder: req.query.sortOrder as 'asc' | 'desc',
          }
        const { startDate, endDate } = req.query
        const startDateTime = new Date(startDate as string)
        const endDateTime = new Date(endDate as string)
       const topics = await contentActionRepo.findAllTimeBoundTopicPopularity(startDateTime, endDateTime, filterOptions, pageNumber, limit)
       new SuccessResponse('Topics found',topics).send(res)
    }catch(error){
      handleErrorResponse(error, res)
    }
  })

  export const getPopularCategories = asyncHandler(async(req: ProtectedRequest, res)=>{
    try{
        const pageNumber = parseInt(req.query.pageNumber as string)
        const limit = parseInt(req.query.limit as string)
        const filterOptions = {
            sortBy: req.query.sortBy as 'view' | 'rank' | 'completion' | 'popularity' |'title',
            sortOrder: req.query.sortOrder as 'asc' | 'desc',
          }
        const { startDate, endDate } = req.query
        const startDateTime = new Date(startDate as string)
        const endDateTime = new Date(endDate as string)
       const categories = await contentActionRepo.findAllTimeBoundCategoryPopularity(startDateTime, endDateTime, filterOptions, pageNumber, limit)
       new SuccessResponse('Categories found',categories).send(res)
    }catch(error){
      handleErrorResponse(error, res)
    }
  })
  