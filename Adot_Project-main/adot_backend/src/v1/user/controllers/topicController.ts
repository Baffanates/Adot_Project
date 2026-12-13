import {  SuccessResponse } from '../../../core/ApiResponse'
import { ProtectedRequest, RoleRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import TopicRepo from '../repository/topicRepo'
import mongoose from 'mongoose'
import { BadRequestError, NotFoundError } from '../../../core/ApiError'
import userTopicRepo from '../repository/userTopicRepo'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { createContentAction } from '../../../helpers/createContentAction'
import topicRepo from '../repository/topicRepo'


// get All Topics
export const getAllTopics = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const topics = await TopicRepo.findAll()

    if (topics.length === 0) {
      throw new NotFoundError('No topics found' )
    }

    new SuccessResponse('Topics found', topics).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// Get a topic by ID
export const getTopicById = asyncHandler(async (req: ProtectedRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  try{
  const topic = await TopicRepo.findById(objectId)
  if (!topic) {
    throw new NotFoundError('No topics found')
  }
 
  new SuccessResponse('Topic found', topic).send(res)
}catch(error:any){
  createContentAction(req.user._id, objectId, 'topic','read',error.message,false)
  handleErrorResponse(error, res)
}})

// Get Topics by Category ID
export const getTopicsByCategory = asyncHandler(async (req: RoleRequest, res) => {
  const { categoryId } = req.params

  try {
    const objectId = new mongoose.Types.ObjectId(categoryId)
    const topics = await TopicRepo.findByCategoryId(objectId)

    if (topics.length === 0) {
      throw new NotFoundError('No topics found')
    }

    new SuccessResponse('Topics found for the category', topics).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// Get topics with recent insights
export const getTopicsWithRecentInsights = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const topics = await TopicRepo.findAll()
    const progress = await userTopicRepo.findAllByUser(req.user._id)

    const recentWithProgress = topics.map((topic) => {
      const processedTopic = progress.find((progressedTopic) =>
        progressedTopic?.topicId.equals(topic._id)
      )
      return {
        ...topic,
        coveragePercentage: processedTopic ? processedTopic.coveragePercentage : 0,
        createdAt: topic.createdAt,
      }
    })

    recentWithProgress.sort((a, b) => {
      if (a.createdAt && b.createdAt) {
        return b.createdAt.getTime() - a.createdAt.getTime()
      }
      return 0
    })

    new SuccessResponse('Topics with recent insights found', recentWithProgress).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const fuzzySearchTopics = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const searchQuery = req.query.query as string
    if (!searchQuery || searchQuery === '') {
      throw new BadRequestError('No parameter passed')
    }
    const topics = await topicRepo.fuzzySearchTopics(searchQuery)
    if (!topics) {
      throw new NotFoundError('Topic not found')
    }
    new SuccessResponse('Topic found', topics).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


