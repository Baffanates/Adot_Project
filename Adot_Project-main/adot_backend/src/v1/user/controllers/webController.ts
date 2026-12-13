import { NotFoundResponse, SuccessResponse } from '../../../core/ApiResponse'
import { PublicRequest, RoleRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import insightsRepo from '../../admin/repository/adminInsightsRepo'
import mongoose from 'mongoose' 
import {  BadRequestError, InternalError, NotFoundError } from '../../../core/ApiError'
import cloudinary from '../../../config/cloudinary'
import Insight from '../../admin/model/insightModel'
import userRepo from '../repository/userRepo'
import _ from 'lodash'
import categoryRepo from '../../admin/repository/adminCategoryRepo'
import topicRepo from '../repository/webRepo'
import { handleErrorResponse } from '../../../helpers/errorHandle'

// Create a new insight
export const createInsight = asyncHandler(async (req: PublicRequest, res) => {
  let cloudinaryImage = null
    if (req.file) {
      cloudinaryImage = await cloudinary.uploader.upload(req.file.path, {
        folder: 'Images',
        use_filename: true,
      })
    }
  try{
    const createdInsight = await insightsRepo.create({
      title: req.body.title,
      thumbnailImage: cloudinaryImage?.secure_url,
      topic: req.body.topic,
      content: req.body.content,
      category: req.body.category,
      stage: req.body.stage,
      reference: req.body.reference,
      reviewer: req.body.reviewer,
      status: req.body.status

    } as unknown as Insight)

    new SuccessResponse('Insight created successfully', createdInsight).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
  
})

// get All Insights
export const getAllInsights = asyncHandler(async (req: PublicRequest, res) => {
  try {
    const insights = await insightsRepo.findAll() 
    new SuccessResponse('insights found', insights).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// Get a insight by ID
export const getInsightById = asyncHandler(async (req: PublicRequest, res) => {
  try {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const insight = await insightsRepo.findById(objectId)
  if (!insight) {
    throw new NotFoundError ('Insight not found' )
  }
  new SuccessResponse('Insight found', insight ).send(res)

}catch(error){
  handleErrorResponse(error, res)
}})

// Update a insight by ID
export const updateInsight = asyncHandler(async (req: RoleRequest, res) => {
  try {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const updatedInsight = await insightsRepo.update(objectId, req.body)
  if (!updatedInsight) {
    throw new NotFoundError('Insight not found')
  }
  new SuccessResponse('Insight updated successfully', updatedInsight).send(res)
}catch(error){
  handleErrorResponse(error, res)
}})

// Delete a insight by ID
export const deleteInsight = asyncHandler(async (req: RoleRequest, res) => {
  try{
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const success = await insightsRepo.deleteById(objectId)
  if (!success) {
    throw new NotFoundError('Insight not found')
  }
  res.status(204).end()
}catch(error){
  handleErrorResponse(error, res)
}})


export const getByPhone = asyncHandler(async (req: RoleRequest, res) => {

  const user = await userRepo.findByPhone(req.body.phoneNumber)
  if (!user) throw new BadRequestError('User could not be found')

  return new SuccessResponse(
    'success',
    _.pick(user, ['firstName', 'lastName', 'phoneNumber', 'email', 'profileImage', 'savedInsights', 'lastManstrialCycle', 'trimester', 'weekOfPregnancy' ]),
  ).send(res)
})



export const getAllCategoriesWithTopics = asyncHandler(async (req: RoleRequest, res) => {
  
  const pipeline = [
    {
      $lookup: {
        from: 'topics',
        localField: '_id',
        foreignField: 'category',
        as: 'topics',
      },
    },
    {
      $unwind: '$topics',
    },
    {
      $sort: { 'topics.rank': 1 },
    },
    {
      $lookup: {
        from: 'userTopicProgress',
        let: { topicId: '$topics._id' },
        pipeline: [
          {
            $match: {
              $expr: {
                $and: [
                  { $eq: ['$topicId', '$$topicId'] },
                ],
              },
            },
          },
        ],
        as: 'topicProgress',
      },
    },
    {
 $project: {
    _id: 1,
    title: 1,
    rank: 1,
    topics: {
      _id: 1,
      title: 1,
      thumbnailImage: 1,
      rank: 1,
      description: 1,
      coveragePercentage: {
        $ifNull: [
          { $arrayElemAt: ['$topicProgress.coveragePercentage', 0] },
          0,
        ],
      },
    },
  },
    },
    {
      $group: {
        _id: '$_id',
        title: { $first: '$title' },
        rank: {$first: '$rank'},
        topics: { $push: '$topics' }  
      },
    },
    {
      $sort : {'rank' : 1},
    }
  ]

  const categoriesWithTopics = await categoryRepo.findAllCategoriesWithTopics(pipeline)
  new SuccessResponse('Categories with topics found', categoriesWithTopics).send(res)
})
export const getInsightsByTopic = asyncHandler(async (req: RoleRequest, res) => {
  const { topicId } = req.params
  const objectId = new mongoose.Types.ObjectId(topicId)

  try {
    const insights = await insightsRepo.findByTopic(objectId)
    if (insights.length === 0) {
      return new NotFoundResponse ('No insights found for the specified topic')
    }
    
    new SuccessResponse('Insights found for the specified topic', insights).send(res)
  } catch (error) {
    throw new InternalError('Could not fetch insights')
  }
})
export const getTopicsWithRecentInsights = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const topics = await topicRepo.findTopicsWithRecentInsights()

    new SuccessResponse('Topics with recent insights found', topics).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getActiveCategoriesByRank = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const categoriesByRank = await categoryRepo.findActiveCategoriesSortedByRank(pageNumber,limit)
    new SuccessResponse('Categories sorted by rank', categoriesByRank).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getActiveCategoriesByDate = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const categoriesByDate = await categoryRepo.findActiveCategoriesSortedByTime(pageNumber, limit)
    new SuccessResponse('Categories sorted by date', categoriesByDate).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
export const getActiveCategoriesByTitle = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const categoriesByTitle = await categoryRepo.findActiveCategoriesSortedByAlphabet(pageNumber, limit)
    new SuccessResponse('Categories sorted by title', categoriesByTitle).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getSortedCategories = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const sortBy = req.query.sortBy as 'date' | 'title' | 'rank'
    const sortOrder = req.query.sortOrder as 'asc' | 'desc'
    const isArchived = req.query.isArchived === 'true'
    const searchQuery = req.query.query as string

    let categories

    switch (sortBy) {
      case 'date':
        categories = await categoryRepo.findCategories({
          pageNumber,
          limit,
          archived: isArchived,
          sortBy: 'time',
          sortOrder,
          searchQuery
        })
        break

      case 'title':
        categories = await categoryRepo.findCategories({
          pageNumber,
          limit,
          archived: isArchived,
          sortBy: 'alphabet',
          sortOrder,
          searchQuery
        })
        break

      case 'rank':
        categories = await categoryRepo.findCategories({
          pageNumber,
          limit,
          archived: isArchived,
          sortBy: 'rank',
          sortOrder,
          searchQuery
        })
        break

      default:
        categories = await categoryRepo.findCategories({
          pageNumber,
          limit,
          archived: false,
          sortBy: 'time',
          sortOrder:'asc',
          searchQuery
        })
        break
    }

    const status = isArchived ? 'Archived' : 'Active'
    new SuccessResponse(`${status} categories sorted by ${sortBy}`, categories).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
