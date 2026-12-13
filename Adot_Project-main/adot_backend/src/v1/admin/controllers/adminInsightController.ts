import { ProtectedRequest, RoleRequest } from 'app-request'
import mongoose from 'mongoose'
import cloudinary from '../../../config/cloudinary'
import { BadRequestError, NotFoundError } from '../../../core/ApiError'
import { SuccessMsgResponse, SuccessResponse } from '../../../core/ApiResponse'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import Insight from '../model/insightModel'
import insightsRepo from '../repository/adminInsightsRepo'
import adminInsightsRepo from '../repository/adminInsightsRepo'

// Create a new insight
export const createInsight = asyncHandler(async (req: ProtectedRequest, res) => {
  let cloudinaryImage = null
  if (req.file) {
    cloudinaryImage = await cloudinary.uploader.upload(req.file.path, {
      folder: 'Images',
      use_filename: true,
    })
  }

  try {
    const versions = req.body.versions.map((version: any) => ({
      language: version.language || 'English',
      title: version.title,
      content: version.content || '',
    }))
    const createdInsight = await insightsRepo.create({
      versions: versions,
      thumbnailImage: cloudinaryImage?.secure_url,
      topic: req.body.topic,
      category: req.body.category,
      stage: req.body.stage,
      reference: req.body.reference,
      rank: req.body.rank,
      reviewer: req.body.reviewer,
      status: req.body.status,
    } as unknown as Insight)
    const topicId = new mongoose.Types.ObjectId(req.body.topic)
    const existingInsights = await insightsRepo.findAllActiveCategories(topicId)
    if (existingInsights){ 
    const largestRank = Math.max(...existingInsights.map((existingInsight) => existingInsight.rank))

    if (createdInsight.rank <= largestRank) {
      for (const existingInsight of existingInsights) {

        if (existingInsight.rank >= createdInsight.rank) {
          if (existingInsight._id.equals(createdInsight._id)) {
            continue
          }
          const updatedRank = existingInsight.rank + 1
          existingInsight.rank = updatedRank


          await insightsRepo.update(existingInsight._id, existingInsight)
        }
      }
    }
  }
    new SuccessResponse('Insight created successfully', createdInsight).send(res)
  } catch (error: any) {
    handleErrorResponse(error, res)
  }
})

// get All Insights
export const getAllInsights = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const insights = await insightsRepo.findAll()
    new SuccessResponse('insights found', insights).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// Get a insight by ID
export const getInsightById = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const insight = await insightsRepo.findById(objectId)

    if (!insight) {
      throw new NotFoundError('Insight not found')
    }
    new SuccessResponse('Insight found', { insight }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// Update a insight by ID
export const updateInsight = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const originalInsight = await insightsRepo.findById(objectId)
    if (!originalInsight) throw new NotFoundError("Insight not found")

    const updatedInsight = await insightsRepo.update(objectId, req.body)
    if (!updatedInsight) {
      throw new NotFoundError('Insight not found')
    }
    const dif = (originalInsight.rank === updatedInsight.rank ? 0 : 1)

    const existingInsights = await insightsRepo.findAllActiveCategories(originalInsight.topic)
    if (existingInsights){
      const largestRank = Math.max(...existingInsights.map((existingInsight) => existingInsight.rank))

      if (updatedInsight.rank <= largestRank && dif != 0) {
        for (const existingInsight of existingInsights) {

          if (existingInsight.rank >= updatedInsight.rank) {
            if (existingInsight._id.equals(updatedInsight._id)) {
              continue
            }
            const updatedRank = existingInsight.rank + dif
            existingInsight.rank = updatedRank


            await insightsRepo.update(existingInsight._id, existingInsight)
          }
        }
      }
  }

    new SuccessResponse('Insight updated successfully', updatedInsight).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// Delete a insight by ID
export const deleteInsight = asyncHandler(async (req: ProtectedRequest, res) => {
  try{
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const success = await insightsRepo.deleteById(objectId)
  if (!success) {
    throw new NotFoundError('Insight not found')
  }
  new SuccessMsgResponse('Insight deleted successfully').send(res)
}catch(error){
  
  handleErrorResponse(error, res)
}
})

// Filter insights using topic Id
export const getInsightsByTopic = asyncHandler(async (req: ProtectedRequest, res) => {
  const { topicId } = req.params
  const objectId = new mongoose.Types.ObjectId(topicId)

  try {
    const insights = await insightsRepo.findByTopic(objectId)
    new SuccessResponse('Insights found for the specified topic', insights).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// Get most recently added insights by Topic
export const getInsightsByTopicAndRecent = asyncHandler(async (req: ProtectedRequest, res) => {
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

// Search insight by topic and content
export const SearchInsights = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
  const query = req.query.query as string

  if (!query || query === '') {
    throw new BadRequestError('No parameter passed')
  }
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

export const getActiveInsightsByDate = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const insightsByDate = await insightsRepo.findActiveInsightsSortedByTime(pageNumber, limit)
    new SuccessResponse('Insights sorted by date', insightsByDate).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
export const getArchivedInsightsByDate = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const insightsByDate = await insightsRepo.findArchivedInsightsSortedByTime(pageNumber, limit)
    new SuccessResponse('Insights sorted by date', insightsByDate).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
export const getActiveInsightsByTitle = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const insightsByTitle = await insightsRepo.findActiveInsightsSortedByAlphabet(pageNumber, limit)
    new SuccessResponse('Insights sorted by title', insightsByTitle).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getArchivedInsightsByTitle = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const insightsByTitle = await insightsRepo.findArchivedInsightsSortedByAlphabet(pageNumber, limit)
    new SuccessResponse('Insights sorted by title', insightsByTitle).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getActiveInsightsByRank = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const insightsByRank = await insightsRepo.findActiveInsightsSortedByRank(pageNumber, limit)
    new SuccessResponse('Insights sorted by rank', insightsByRank).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getArchivedInsightsByRank = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const insightByRank = await insightsRepo.findArchivedInsightsSortedByRank(pageNumber, limit)
    new SuccessResponse('Insights sorted by rank', insightByRank).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getSortedInsights = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const sortBy = req.query.sortBy as 'date' | 'title' | 'rank'
    const sortOrder = req.query.sortOrder as 'asc' | 'desc'
    let isArchivedParam = req.query.isArchived
    if (isArchivedParam === undefined) isArchivedParam = 'all'
    const isArchived = String(isArchivedParam) === 'all' ? undefined : String(isArchivedParam) === 'true'
    const searchQuery = req.query.keyword as string

    let insights
    const count = await adminInsightsRepo.findCount(isArchived, searchQuery)
    switch (sortBy) {
      case 'date':
        insights = await insightsRepo.findInsights({
          pageNumber,
          limit,
          archived: isArchived,
          sortBy: 'time',
          sortOrder,
          searchQuery,

        })
        break

      case 'title':
        insights = await insightsRepo.findInsights({
          pageNumber,
          limit,
          archived: isArchived,
          sortBy: 'alphabet',
          sortOrder,
          searchQuery
        })
        break

      case 'rank':
        insights = await insightsRepo.findInsights({
          pageNumber,
          limit,
          archived: isArchived,
          sortBy: 'rank',
          sortOrder,
          searchQuery
        })
        break

      default:
        insights = await insightsRepo.findInsights({
          pageNumber,
          limit,
          sortBy: 'time',
          archived: isArchived,
          sortOrder: 'asc',
          searchQuery
        })
        break
    }

    const status = isArchived ? 'Archived' : 'Active'
    new SuccessResponse(`${status} insights sorted by ${sortBy}`, { insights: insights, count: count }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const archiveInsight = asyncHandler(async (req: RoleRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  try {
    const archivedInsight = await insightsRepo.findById(objectId)
    if (!archivedInsight) {
      throw new NotFoundError("Insight not found")
    }
    if(archivedInsight.archived){
      throw new BadRequestError("Insight already archived")
    }
    await insightsRepo.archiveInsight(id)
    new SuccessMsgResponse('Insight archived successfully').send(res)

    const existingInsights = await insightsRepo.findAllActiveCategories(archivedInsight.topic)

    if (existingInsights) {
    const largestRank = Math.max(...existingInsights.map((existingInsight) => existingInsight.rank))

    if (archivedInsight.rank < largestRank) {
      for (const existingInsight of existingInsights) {

        if (existingInsight.rank >= archivedInsight.rank) {
          if (existingInsight._id.equals(archivedInsight._id)) {
            continue
          }
          const updatedRank = existingInsight.rank - 1
          existingInsight.rank = updatedRank


          await insightsRepo.update(existingInsight._id, existingInsight)
        }
      }
    }
  }
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const unarchiveInsight = asyncHandler(async (req: RoleRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  try {
    const archivedInsight = await insightsRepo.findById(objectId)
    
    if (!archivedInsight) {
      throw new NotFoundError("Insight not found")
    }
    if (!archivedInsight.archived){
      throw new BadRequestError("Insight already unarchived")
    }
    await insightsRepo.unarchiveInsight(id)

    const existingInsights = await insightsRepo.findAllActiveCategories(archivedInsight.topic)
    if (existingInsights){ 
    const largestRank = Math.max(...existingInsights.map((existingInsight) => existingInsight.rank))

    if (archivedInsight.rank <= largestRank) {
      for (const existingInsight of existingInsights) {

        if (existingInsight.rank >= archivedInsight.rank) {
          
          if (existingInsight._id && typeof existingInsight._id.equals === 'function' && existingInsight._id.equals(archivedInsight._id)) {
            continue
        }
        
          const updatedRank = existingInsight.rank + 1
          existingInsight.rank = updatedRank


          await insightsRepo.update(existingInsight._id, existingInsight)
        }
      }
    }
  }
    new SuccessMsgResponse('Insight unarchived successfully',).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

