import { ProtectedRequest } from "app-request"
import { SuccessResponse } from '../../../core/ApiResponse'
import activeUsersRepo from "../repository/adminActiveUsersRepo"
import statRepo from "../repository/adminStatRepo"
import categoryRepo from "../repository/adminCategoryRepo"
import insightsRepo from "../repository/adminInsightsRepo"
import topicRepo from "../repository/adminTopicRepo"
import userRepo from "../../user/repository/userRepo"
import asyncHandler from "../../../helpers/asyncHandler"
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { calculatePercentageGrowth, generateDateRange, mergeDateRangeWithActualStats, diffPercentage} from "../../../helpers/index"
import { BadRequestError } from "../../../core/ApiError"
import telegramActiveUsersRepo from "../repository/adminTelegramActiveUsersRepo"


export const getStatCounts = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const counts = await statRepo.findStatCount()
    new SuccessResponse('Counts found', counts).send(res)
  } catch (error: any) {
    handleErrorResponse(error, res)
  }
})

export const getGraphDataForCategory = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { startDate, endDate } = req.query

    const startDateObj = new Date(startDate as string)
    const endDateObj = new Date(endDate as string)

    if (isNaN(startDateObj.getTime()) || isNaN(endDateObj.getTime())) {
      throw new BadRequestError('Invalid date format' )
    }

    const previousDate = await categoryRepo.getLastCategoryCreatedDateBefore(startDateObj)

    if (previousDate !== null)
      await categoryRepo.getCategoryCountBeforeDate(previousDate)
    const categoriesAddedStats = await categoryRepo.getCategoriesAddedStats(startDateObj, endDateObj)

    const dateRange = generateDateRange(startDateObj, endDateObj)
    const mergedStats = mergeDateRangeWithActualStats(dateRange, categoriesAddedStats)
    const totalCategoriesAdded = mergedStats.reduce((acc, stat) => acc + stat.count, 0)

    
    const { startDatePrevious, endDatePrevious } = await diffPercentage(startDateObj, endDateObj)
    const previousCount = await categoryRepo.findCountInRange(startDatePrevious, endDatePrevious)
    const percentageGrowth = calculatePercentageGrowth(totalCategoriesAdded, previousCount)
    new SuccessResponse('Categories added stats', {
      categoriesAddedStats: mergedStats,
      totalCategoriesAdded,
      percentageGrowth,
    }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const getGraphDataForTopic = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { startDate, endDate } = req.query

    const startDateObj = new Date(startDate as string)
    const endDateObj = new Date(endDate as string)

    if (isNaN(startDateObj.getTime()) || isNaN(endDateObj.getTime())) {
      throw new BadRequestError('Invalid date format')
    }

    const previousDate = await topicRepo.getLastTopicCreatedDateBefore(startDateObj)

    if (previousDate !== null)
      await topicRepo.getTopicCountBeforeDate(previousDate)
    const topicsAddedStats = await topicRepo.getTopicsAddedStats(startDateObj, endDateObj)

    const dateRange = generateDateRange(startDateObj, endDateObj)
    const mergedStats = mergeDateRangeWithActualStats(dateRange, topicsAddedStats)
    const totalTopicsAdded = mergedStats.reduce((acc, stat) => acc + stat.count, 0)

    const { startDatePrevious, endDatePrevious } = await diffPercentage(startDateObj, endDateObj)
    const previousCount = await topicRepo.findCountInRange(startDatePrevious, endDatePrevious)
    const percentageGrowth = calculatePercentageGrowth(totalTopicsAdded, previousCount)
    new SuccessResponse('Topics added stats', {
      topicsAddedStats: mergedStats,
      totalTopicsAdded,
      percentageGrowth,
    }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const getGraphDataForInsight = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { startDate, endDate } = req.query

    const startDateObj = new Date(startDate as string)
    const endDateObj = new Date(endDate as string)

    if (isNaN(startDateObj.getTime()) || isNaN(endDateObj.getTime())) {
      throw new BadRequestError('Invalid date format')
    }

    const previousDate = await insightsRepo.getLastInsightCreatedDateBefore(startDateObj)

    if (previousDate !== null)
      await insightsRepo.getInsightCountBeforeDate(previousDate)
    const insightsAddedStats = await insightsRepo.getInsightAddedStats(startDateObj, endDateObj)

    const dateRange = generateDateRange(startDateObj, endDateObj)
    const mergedStats = mergeDateRangeWithActualStats(dateRange, insightsAddedStats)
    const totalInsightsAdded = mergedStats.reduce((acc, stat) => acc + stat.count, 0)

    const { startDatePrevious, endDatePrevious } = await diffPercentage(startDateObj, endDateObj)
    const previousCount = await insightsRepo.findCountInRange(startDatePrevious, endDatePrevious)
    const percentageGrowth = calculatePercentageGrowth(totalInsightsAdded, previousCount)
    new SuccessResponse('Insights added stats', {
      insightsAddedStats: mergedStats,
      totalInsightsAdded,
      percentageGrowth,
    }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const getGraphDataForActiveUsers = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { startDate, endDate } = req.query

    const startDateObj = new Date(startDate as string)
    const endDateObj = new Date(endDate as string)

    if (isNaN(startDateObj.getTime()) || isNaN(endDateObj.getTime())) {
      throw new BadRequestError('Invalid date format')
    }

    const previousDate = await activeUsersRepo.getLastActiveUsersDateBefore(startDateObj)

    if (previousDate !== null)
      await activeUsersRepo.getActiveUsersCountBeforeDate(previousDate)
    const activeUsersStats = await activeUsersRepo.getActiveUsesStats(startDateObj, endDateObj)

    const dateRange = generateDateRange(startDateObj, endDateObj)
    const mergedStats = mergeDateRangeWithActualStats(dateRange, activeUsersStats)
    const totalActiveUsersAdded = await activeUsersRepo.findAllTimeBoundActiveUsers(startDateObj, endDateObj)
    const { startDatePrevious, endDatePrevious } = await diffPercentage(startDateObj, endDateObj)
    const previousCount = await activeUsersRepo.findAllTimeBoundActiveUsers(startDatePrevious, endDatePrevious)
    const percentageGrowth = calculatePercentageGrowth(totalActiveUsersAdded, previousCount)
    new SuccessResponse('Active users stats', {
      activeUsersStats: mergedStats,
      totalActiveUsersAdded,
      percentageGrowth,
    }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const getGraphDataForRegisteredUsers = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { startDate, endDate } = req.query

    const startDateObj = new Date(startDate as string)
    const endDateObj = new Date(endDate as string)

    if (isNaN(startDateObj.getTime()) || isNaN(endDateObj.getTime())) {
      throw new BadRequestError('Invalid date format')
    }

    const previousDate = await userRepo.getLastRegisteredDateBefore(startDateObj)

    if (previousDate !== null)
      await userRepo.getRegisteredUsersCountBeforeDate(previousDate)
    const registeredUsersStats = await userRepo.getUsersAddedStats(startDateObj, endDateObj)

    const dateRange = generateDateRange(startDateObj, endDateObj)
    const mergedStats = mergeDateRangeWithActualStats(dateRange, registeredUsersStats)

    const totalRegisteredUsersAdded = mergedStats.reduce((acc, stat) => acc + stat.count, 0)

    const {startDatePrevious, endDatePrevious} = await diffPercentage(startDateObj, endDateObj)
    const previousCount = await userRepo.findCountInRange(startDatePrevious, endDatePrevious)
    const percentageGrowth = calculatePercentageGrowth(totalRegisteredUsersAdded, previousCount)
    new SuccessResponse('Registered users stats', {
      registeredUsersStats: mergedStats,
      totalRegisteredUsersAdded,
      percentageGrowth,
    }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getUsersCountByChildren = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const counts = await userRepo.getUsersCountByNumberOfChildren()
    new SuccessResponse('User counts by number of children', counts).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }})

export const getUsersCountByage = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const counts = await userRepo.getUsersCountByAgeRange()
    new SuccessResponse('User counts by age range', counts).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }})

  export const getGraphDataForTelegramActiveUsers = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const { startDate, endDate } = req.query
  
      const startDateObj = new Date(startDate as string)
      const endDateObj = new Date(endDate as string)
  
      if (isNaN(startDateObj.getTime()) || isNaN(endDateObj.getTime())) {
        throw new BadRequestError('Invalid date format')
      }
  
      const previousDate = await telegramActiveUsersRepo.getLastActiveUsersDateBefore(startDateObj)
  
      if (previousDate !== null)
        await activeUsersRepo.getActiveUsersCountBeforeDate(previousDate)
      const activeUsersStats = await telegramActiveUsersRepo.getActiveUsesStats(startDateObj, endDateObj)
  
      const dateRange = generateDateRange(startDateObj, endDateObj)
      const mergedStats = mergeDateRangeWithActualStats(dateRange, activeUsersStats)
      const totalActiveUsersAdded = await telegramActiveUsersRepo.findAllTimeBoundActiveUsers(startDateObj, endDateObj)
      const { startDatePrevious, endDatePrevious } = await diffPercentage(startDateObj, endDateObj)
      const previousCount = await telegramActiveUsersRepo.findCountInRange(startDatePrevious, endDatePrevious)
      const percentageGrowth = calculatePercentageGrowth(totalActiveUsersAdded, previousCount)
      new SuccessResponse('Telegram active users stats', {
        activeUsersStats: mergedStats,
        totalActiveUsersAdded,
        percentageGrowth,
      }).send(res)
    } catch (error) {
      handleErrorResponse(error, res)
    }
  })
  
  export const getPopularFeatures = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const { startDate, endDate } = req.query
  
      const startDateObj = new Date(startDate as string)
      const endDateObj = new Date(endDate as string)
       const result = await statRepo.getPopularFeaturesWithinRange(startDateObj,endDateObj)
  
      new SuccessResponse('Popular features found', result).send(res)
    } catch (error) {
      handleErrorResponse(error, res)
    }
  })

