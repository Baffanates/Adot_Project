import { ProtectedRequest, RoleRequest } from 'app-request'
import mongoose from 'mongoose'
import cloudinary from '../../../config/cloudinary'
import { BadRequestError, InternalError, NotFoundError } from '../../../core/ApiError'
import { SuccessMsgResponse, SuccessResponse } from '../../../core/ApiResponse'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import userTopicRepo from '../../user/repository/userTopicRepo'
import Topic from '../model/topicModel'
import adminTopicRepo, { default as TopicRepo } from '../repository/adminTopicRepo'

// Create a new topic
export const createTopic = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
  let cloudinaryImage = null
  if (req.file) {
    cloudinaryImage = await cloudinary.uploader.upload(req.file.path, {
      folder: 'Images',
      use_filename: true,
    })
  }

    const versions = req.body.versions.map((version: any) => ({
      language: version.language || 'English',
      title: version.title,
      description: version.description || '',
    }))

    const createdTopic = await TopicRepo.create({
      thumbnailImage: cloudinaryImage?.secure_url,
      versions: versions,
      category: req.body.category,
      rank: req.body.rank,
    } as Topic)
    const categoryId = new mongoose.Types.ObjectId(req.body.category)
    const existingTopics = await TopicRepo.findAllActiveCategories(categoryId)
    if (existingTopics){ 
    const largestRank = Math.max(...existingTopics.map((existingTopic) => existingTopic.rank))

    if (createdTopic.rank <= largestRank) {
      for (const existingCategory of existingTopics) {

        if (existingCategory.rank >= createdTopic.rank) {
          if (existingCategory._id.equals(createdTopic._id)) {
            continue
          }
          const updatedRank = existingCategory.rank + 1
          existingCategory.rank = updatedRank


          await TopicRepo.update(existingCategory._id, existingCategory)
        }
      }
    }
  }
    new SuccessResponse('Topic created successfully', createdTopic).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// get All Topics
export const getAllTopics = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const topics = await TopicRepo.findAll()

    if (topics.length === 0) {
      throw new NotFoundError('Topics not found')
    }

    new SuccessResponse('Topics found', topics).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getAllTopicsWithInsights = asyncHandler(async (req, res) => {
  const pipeline = [
    {
      $lookup: {
        from: 'insights',
        localField: '_id',
        foreignField: 'topic',
        as: 'insights',
      },
    },
    {
      $sort: { 'rank': 1 },
    },
    {
      $project: {
        _id: 1,
        versions: 1,
        rank: 1,
        insights: {
          $map: {
            input: '$insights',
            as: 'insight',
            in: {
              _id: '$$insight._id',
              versions: '$$insight.versions',
              category: '$$insight.category',
              archived: '$$insight.archived',
              stage: '$$insight.stage',
              thumbnailImage: '$$insight.thumbnailImage',
              reference: '$$insight.reference',
              reviewer: '$$insight.reviewer',
              rank: '$$insight.rank',
              status: '$$insight.status',
              createdAt: '$$insight.createdAt',
              updatedAt: '$$insight.updatedAt',
            },
          },
        },
      },
    },
  ]


  try {
    const topics = await TopicRepo.findAllTopicswithInsights(pipeline)

    if (topics.length === 0) {
      throw new NotFoundError('Topics not found')
    }

    new SuccessResponse('Topics found', topics).send(res)
  } catch (error) {
    throw new InternalError('Could not fetch topics')
  }

})


// Get a topic by ID
export const getTopicById = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const topic = await TopicRepo.findByIdwithInsights(objectId)
    if (!topic) {
      throw new NotFoundError('Topics not found')
    }
    new SuccessResponse('Topic found', topic).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// Update a topic by ID
export const updateTopic = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const originalTopic = await TopicRepo.findById(objectId)
    if (!originalTopic) throw new NotFoundError("Topic not found")

    const updatedTopic = await TopicRepo.update(objectId, req.body)
    if (!updatedTopic) {
      throw new NotFoundError('Topics not found')
    }
    const dif = (originalTopic.rank === updatedTopic.rank ? 0 : 1)
    const categoryId = new mongoose.Types.ObjectId(req.body.category)
    const existingTopics = await TopicRepo.findAllActiveCategories(categoryId)
    const largestRank = Math.max(...existingTopics.map((existingTopic) => existingTopic.rank))
    if (updatedTopic.rank <= largestRank && dif != 0) {
      for (const existingCategory of existingTopics) {
        if (existingCategory.rank >= updatedTopic.rank) {
          if (existingCategory._id.equals(updatedTopic._id)) {
            continue
          }
          
          const updatedRank = existingCategory.rank + dif
          existingCategory.rank = updatedRank


          await TopicRepo.update(existingCategory._id, existingCategory)
        }
      }
    }

    new SuccessResponse('Topic updated successfully', updatedTopic).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// Delete a topic by ID
export const deleteTopic = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const success = await TopicRepo.deleteById(objectId)
    if (!success) {
      throw new NotFoundError('Topics not found')
    }
    new SuccessMsgResponse('Topic deleted successfully!').send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// Get Topics by Category ID
export const getTopicsByCategory = asyncHandler(async (req: ProtectedRequest, res) => {
  const { categoryId } = req.params

  try {
    const objectId = new mongoose.Types.ObjectId(categoryId)
    const topics = await TopicRepo.findByCategoryId(objectId)

    if (topics.length === 0) {
      throw new NotFoundError('Topics not found')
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
  const query = req.query.query as string

  if (!query || query === '') {
    throw new BadRequestError('No parameter passed')
  }
  try {
    const topics = await TopicRepo.fuzzySearchTopics(query)
    new SuccessResponse('Topic found', topics).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const getActiveTopicsByDate = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const topicsByDate = await TopicRepo.findActiveTopicsSortedByTime(pageNumber, limit)
    new SuccessResponse('Topics sorted by date', topicsByDate).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
export const getArchivedTopicsByDate = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const topicsByDate = await TopicRepo.findArchivedTopicsSortedByTime(pageNumber, limit)
    new SuccessResponse('Topics sorted by date', topicsByDate).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
export const getActiveTopicsByTitle = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const topicsByTitle = await TopicRepo.findActiveTopicsSortedByAlphabet(pageNumber, limit)
    new SuccessResponse('Topics sorted by title', topicsByTitle).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getArchivedTopicsByTitle = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const topicsByTitle = await TopicRepo.findArchivedTopicsSortedByAlphabet(pageNumber, limit)
    new SuccessResponse('Topics sorted by title', topicsByTitle).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getActiveTopicsByRank = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const topicsByRank = await TopicRepo.findActiveTopicsSortedByRank(pageNumber, limit)
    new SuccessResponse('Topics sorted by rank', topicsByRank).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const getArchivedTpoicsByRank = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const topicsByRank = await TopicRepo.findArchivedTopicsSortedByRank(pageNumber, limit)
    new SuccessResponse('Topics sorted by rank', topicsByRank).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getSortedTopics = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const sortBy = req.query.sortBy as 'date' | 'title' | 'rank'
    const sortOrder = req.query.sortOrder as 'asc' | 'desc'
    let isArchivedParam = req.query.isArchived
    if (isArchivedParam === undefined) isArchivedParam = 'all'
    const isArchived = String(isArchivedParam) === 'all' ? undefined : String(isArchivedParam) === 'true'
    const searchQuery = req.query.keyword as string


    let topics
    const count = await adminTopicRepo.findCount(isArchived,searchQuery)
    switch (sortBy) {
      case 'date':
        topics = await TopicRepo.findTopics({
          pageNumber,
          limit,
          archived: isArchived,
          sortBy: 'time',
          sortOrder,
          searchQuery
        })
        break

      case 'title':
        topics = await TopicRepo.findTopics({
          pageNumber,
          limit,
          archived: isArchived,
          sortBy: 'alphabet',
          sortOrder,
          searchQuery
        })
        break

      case 'rank':
        topics = await TopicRepo.findTopics({
          pageNumber,
          limit,
          archived: isArchived,
          sortBy: 'rank',
          sortOrder,
          searchQuery
        })
        break

      default:
        topics = await TopicRepo.findTopics({
          pageNumber,
          limit,
          archived: isArchived,
          sortBy: 'time',
          sortOrder: 'asc',
          searchQuery
        })
        break
    }

    const status = isArchived ? 'Archived' : 'Active'
    new SuccessResponse(`${status} topics sorted by ${sortBy}`, { topics: topics, count: count }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const archiveTopic = asyncHandler(async (req: RoleRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  try {
    await TopicRepo.archiveTopic(id)
    const archivedTopic = await TopicRepo.findById(objectId)
    if (!archivedTopic) {
      throw new NotFoundError("Category not found")
    }
    const existingTopics = await TopicRepo.findAllActiveCategories(archivedTopic.category)
    if (existingTopics){ 
    const largestRank = Math.max(...existingTopics.map((existingTopic) => existingTopic.rank))

    if (archivedTopic.rank < largestRank) {
      for (const existingTopic of existingTopics) {

        if (existingTopic.rank >= archivedTopic.rank) {
          if (existingTopic._id.equals(archivedTopic._id)) {
            continue
          }
          const updatedRank = existingTopic.rank - 1
          existingTopic.rank = updatedRank


          await TopicRepo.update(existingTopic._id, existingTopic)
        }
      }
    }
  }
    new SuccessMsgResponse('Topic and related insights archived successfully').send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const unarchiveTopic = asyncHandler(async (req: RoleRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  try {
    await TopicRepo.unarchiveTopic(id)
   
    const archivedTopic = await TopicRepo.findById(objectId)
    if (!archivedTopic) {
      throw new NotFoundError("Category not found")
    }
    const existingTopics = await TopicRepo.findAllActiveCategories(archivedTopic.category)
    if (existingTopics){ 
    const largestRank = Math.max(...existingTopics.map((existingTopic) => existingTopic.rank))
    
    if (archivedTopic.rank <= largestRank) {
      for (const existingTopic of existingTopics) {

        if (existingTopic.rank >= archivedTopic.rank) {
          if (existingTopic._id.equals(archivedTopic._id)) {
            continue
          } 
          const updatedRank = existingTopic.rank + 1
          existingTopic.rank = updatedRank


          await TopicRepo.update(existingTopic._id, existingTopic)
        }
      }
    }
  }
    new SuccessMsgResponse('Topic and related insights unarchived successfully',).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

