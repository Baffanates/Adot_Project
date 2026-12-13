import { ProtectedRequest, RoleRequest } from 'app-request'
import mongoose from 'mongoose'
import { BadRequestError, NotFoundError } from '../../../core/ApiError'
import {  SuccessResponse } from '../../../core/ApiResponse'
import CategoryRepo from '../repository/categoryRepo'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import topicRepo from '../../admin/repository/adminTopicRepo'
import userTopicRepo from '../repository/userTopicRepo'
import { createContentAction } from '../../../helpers/createContentAction'
import adminContentActionRepo from '../../../v1/admin/repository/adminContentActionRepo'
import categoryRepo from '../repository/categoryRepo'


export const getAllCategoriesWithTopics = asyncHandler(async (req: ProtectedRequest, res) => {
  try{
  const userId = new mongoose.Types.ObjectId(req.user._id)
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
                  { $eq: ['$userId', userId] },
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
        versions:1,
        rank: 1,
        topics: {
          _id: 1,
          title: 1,
          thumbnailImage: 1,
          rank: 1,
          description: 1,
          versions:1,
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
        versions: { $first: '$versions' },
        rank: { $first: '$rank' },
        topics: { $push: '$topics' },
      },
    },
    {
      $sort: { 'rank': 1 },
    },
  ]

  const categoriesWithTopics = await CategoryRepo.findAllCategoriesWithTopics(pipeline)
  for(const category of categoriesWithTopics){
    let completed = true
    const topics = await topicRepo.findByCategoryId(category._id)
    for (const topic of topics){
      const topicProgress = await userTopicRepo.findByTopic( topic._id,req.user._id,)
      if (topicProgress){
        if (topicProgress.coveragePercentage !== 100)  completed = false
      } 
      else completed = false
    }
    if (completed == true){
      const exist = await adminContentActionRepo.checkExistingRecord(userId,category._id, 'complete','category')
      if (!exist){
      createContentAction(userId, category._id, 'category','complete','Categories with topics found',true)
    }
    } 
  }
  new SuccessResponse('Categories with topics found', categoriesWithTopics).send(res)
}catch(error){
  handleErrorResponse(error, res)
}
})

export const getCategoryById = asyncHandler(async (req: RoleRequest, res) => {
  try {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const category = await CategoryRepo.findById(objectId)
  if (!category) {
    throw new NotFoundError('Category not found')
  }
  new SuccessResponse('Category found', category).send(res)
}catch(error){
  handleErrorResponse(error, res)
}})


export const fuzzySearchCategories = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const searchQuery = req.query.query as string
    if (!searchQuery || searchQuery === '') {
      throw new BadRequestError('No parameter passed')
    }
    const categories = await categoryRepo.fuzzySearchCategories(searchQuery)
    if (!categories) {
      throw new NotFoundError('Category not found')
    }
    new SuccessResponse('Category found', categories).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

