import { ProtectedRequest, RoleRequest } from 'app-request'
import mongoose, { Types } from 'mongoose'
import { BadRequestError, NotFoundError } from '../../../core/ApiError'
import { SuccessResponse } from '../../../core/ApiResponse'
import insightsRepo from '../repository/insightRepo'
import userInsightRepo from '../repository/userInsightRepo'
import userRepo from '../repository/userRepo'
import asyncHandler from '../../../helpers/asyncHandler'
import userTopicRepo from '../repository/userTopicRepo'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { createContentAction } from '../../../helpers/createContentAction'
import topicRepo from '../repository/topicRepo'

export const getInsightsByStage = asyncHandler(async (req: ProtectedRequest, res) => {

  const { trimester } = await userRepo.calculateWeekAndTrimester(
    (req as ProtectedRequest).user._id
  )
  
  if (!trimester) throw new BadRequestError('Trimester could not be calculated')

  try {
    const getRandomInsights = async (count: number) => {
      const randomInsights = await insightsRepo.findRandomTodaysInsights(count, trimester)
      return randomInsights
    }
    const allInsight = insightsRepo.findAll()
    const length = (await allInsight).length
    const insights = await getRandomInsights(length)
    new SuccessResponse('Insights found for the specified stage', insights).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getAllInsights = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const insights = await insightsRepo.findAll()
    new SuccessResponse('insights found', insights).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getSavedInsights = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const user = await userRepo.findPrivateProfileById((req as ProtectedRequest).user._id)
    if (!user) throw new BadRequestError('User could not be found')

    const insight = await insightsRepo.findAllWithSavedStatus(user.savedInsights)
    new SuccessResponse('Insights found', insight).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getInsightById = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)

    const insight = await insightsRepo.findById(objectId)

    if (!insight) {
      createContentAction(req.user._id, objectId, 'read', '', 'Insight not found', false)
      throw new NotFoundError('Insight not found')
    }

    const user = await userRepo.findPrivateProfileById(req.user._id)

    if (!user) {
      createContentAction(req.user._id, objectId, 'read', '', 'User could not be found', false)
      throw new BadRequestError('User could not be found')
    }

    const isSaved = user.savedInsights.some(savedId => savedId.equals(objectId))

    const history = await userInsightRepo.findByInsight(objectId, req.user._id)
    const isRead = !!(history && history.isRead)

    const nextInsights = await getRankedInsights(2, insight.rank, insight.topic, req.user._id)

    createContentAction(req.user._id, objectId, 'insight', 'read', 'Insight found', true)

    new SuccessResponse('Insight found', { insight, isSaved, isRead, nextInsights }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

const getRankedInsights = async (count: number, currentRank: number, topicId: Types.ObjectId, userId: Types.ObjectId) => {
  const rankedInsights = await insightsRepo
    .findRankedInsights(count, currentRank, topicId)

  const insightsWithIsRead = await Promise.all(
    rankedInsights.map(async (insight: any) => {
      const history = await userInsightRepo.findByInsight(insight._id, userId)
      const isRead = !!(history && history.isRead)
      return { ...insight, isRead }
    })
  )

  return insightsWithIsRead
}


export const getInsightsByTopic = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
  const { topicId } = req.params
  const objectId = new mongoose.Types.ObjectId(topicId)
  const topic = await topicRepo.findById(objectId)
  if (!topic) {

    createContentAction(req.user._id, objectId, 'topic','read','Topic not found',false)

    throw new NotFoundError('No topics found')
  }

  const progress = await userTopicRepo.findByTopic(objectId, req.user._id)

  const coveragePercentage = progress ? progress.coveragePercentage : 0
 
    const insights = await insightsRepo.findByTopic(objectId)
    const processed = await userInsightRepo.findByTopicAndUser(objectId, req.user._id)
    const insightsWithIsRead = insights.map((insight) => {
      const matchingProcessedInsight = processed.find((processedInsight) =>
        processedInsight.insightId.equals(insight._id)
      )
      return {
        ...insight,
        isRead: matchingProcessedInsight ? matchingProcessedInsight.isRead : false,
      }
    })
    insightsWithIsRead.sort((a, b) => a.rank - b.rank)
    const data = {
      topic: {
        ...topic,
        coveragePercentage: coveragePercentage,
      },
      insights: insightsWithIsRead,
    }
    
    createContentAction(req.user._id, objectId, 'topic','read','Topic found',true)
    createContentAction(req.user._id, topic.category, 'category','read','Topic found',true)
    new SuccessResponse('Insights found for the specified topic', data).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getInsightsByTopicAndRecent = asyncHandler(async (req: RoleRequest, res) => {
  const { topicId, recent } = req.params
  const topicObjectId = new mongoose.Types.ObjectId(topicId)
  const recentThreshold = parseInt(recent)

  try {
    const insights = await insightsRepo.findByTopicAndRecent(topicObjectId, recentThreshold)

    new SuccessResponse('Insights found for the specified topic and recent additions', insights).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const SearchStageInsights = asyncHandler(async (req: RoleRequest, res) => {
  try {
  const { trimester } = await userRepo.calculateWeekAndTrimester(
    (req as ProtectedRequest).user._id
  )
  if (!trimester) throw new BadRequestError('Trimester could not be calculated')

  const query = req.query.query as string
  if (!query || query === '') {
    throw new BadRequestError('No parameter passed')
  }
  
    const insights = await insightsRepo.searchStageInsights(query, trimester)
    new SuccessResponse('Insights found', insights).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const SearchSavedInsights = asyncHandler(async (req: RoleRequest, res) => {
  try {
  const user = await userRepo.findPrivateProfileById((req as ProtectedRequest).user._id)
  if (!user) throw new BadRequestError('User could not be found')

  const query = req.query.query as string
  if (!query || query === '') {
    throw new BadRequestError('No parameter passed')
  }
  
    const insights = await insightsRepo.searchSavedInsights(query, user.savedInsights)
    new SuccessResponse('Insights found', insights).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const SearchInsights = asyncHandler(async (req: RoleRequest, res) => {
  const query = req.query.query as string

  if (!query || query === '') {
    throw new BadRequestError('No parameter passed')
  }
  try {
    const insights = await insightsRepo.searchInsights(query)
    new SuccessResponse('Insights found', insights).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const fuzzySearchInsights = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const searchQuery = req.query.query as string
    if (!searchQuery || searchQuery === '') {
      throw new BadRequestError('No parameter passed')
    }
    const insights = await insightsRepo.fuzzySearchInsights(searchQuery)
    if (!insights) {
      throw new NotFoundError('Insights not found')
    }
    new SuccessResponse('Insights found', insights).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})