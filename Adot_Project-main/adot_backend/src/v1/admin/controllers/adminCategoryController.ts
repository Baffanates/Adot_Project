import { ProtectedRequest, RoleRequest } from 'app-request'
import mongoose, { Types } from 'mongoose'
import { BadRequestError, NotFoundError } from '../../../core/ApiError'
import { SuccessMsgResponse, SuccessResponse } from '../../../core/ApiResponse'
import CategoryRepo from '../repository/adminCategoryRepo'
import asyncHandler from '../../../helpers/asyncHandler'
import Category from '../model/categoryModel'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import categoryRepo from '../repository/adminCategoryRepo'
import adminCategoryRepo from '../repository/adminCategoryRepo'


export const createCategory = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const versions = req.body.versions.map((version: any) => ({
      language: version.language || 'English',
      title: version.title,
      desc: version.desc || '',
    }))
    const rank = req.body.rank
    const category = await CategoryRepo.create({
      versions,
      rank
    } as Category)

    const existingCategories = await CategoryRepo.findAllActiveCategories()

    if (existingCategories) {
      const largestRank = Math.max(...existingCategories.map((existingCategory) => existingCategory.rank))

      if (rank <= largestRank) {
        for (const existingCategory of existingCategories) {

          if (existingCategory.rank >= rank) {
            if (existingCategory._id.equals(category._id)) {
              continue
            }
            const updatedRank = existingCategory.rank + 1
            existingCategory.rank = updatedRank


            await CategoryRepo.update(existingCategory._id, existingCategory)
          }
        }
      }
    }
    new SuccessResponse('Category created successfully', category).send(res)
  } catch (error: any) {
    handleErrorResponse(error, res)
  }
})


export const getAllCategoriesWithTopics = asyncHandler(async (req: ProtectedRequest, res) => {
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
        archived: 1,
        versions: 1,
        rank: 1,
        topics: {
          _id: 1,
          title: 1,
          thumbnailImage: 1,
          rank: 1,
          description: 1,
          versions: 1,
          archived: 1,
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
        archived: { $first: '$archived' },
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
  new SuccessResponse('Categories with topics found', categoriesWithTopics).send(res)
})

export const getCategoryById = asyncHandler(async (req: ProtectedRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const category = await CategoryRepo.findById(objectId)
  if (!category) {
    throw new BadRequestError('Category not found')
  }
  new SuccessResponse('Category found', category).send(res)
})

export const updateCategory = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)

    const originalCategory = await CategoryRepo.findById(objectId)
    if (!originalCategory) throw new NotFoundError("Category not found")
    const updatedCategory = await CategoryRepo.update(objectId, req.body)
    if (!updatedCategory) throw new NotFoundError('Category not found')
    const dif = (originalCategory.rank === updatedCategory.rank? 0 : 1)
    const existingCategories = await CategoryRepo.findAllActiveCategories()
    if (existingCategories) {
      const largestRank = Math.max(...existingCategories.map((existingCategory) => existingCategory.rank))
      if (updatedCategory.rank <= largestRank && dif != 0) {
        for (const existingCategory of existingCategories) {

          if (existingCategory._id instanceof Types.ObjectId && existingCategory._id.equals(updatedCategory._id)) {
            continue
          }
          if (existingCategory.rank >= updatedCategory.rank) {
            const updatedRank = existingCategory.rank + dif
            existingCategory.rank = updatedRank
            await CategoryRepo.update(existingCategory._id, existingCategory)
          }
        }
      }
    }
    new SuccessResponse('Category updated successfully', updatedCategory).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const deleteCategory = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const success = await CategoryRepo.deleteById(objectId)
    if (!success) {
      throw new BadRequestError('Category not found')
    }
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const fuzzySearchCategories = asyncHandler(async (req: ProtectedRequest, res) => {
  const query = req.query.query as string

  if (!query || query === '') {
    throw new BadRequestError('No parameter passed')
  }
  try {
    const categories = await CategoryRepo.fuzzySearchCategories(query)
    new SuccessResponse('Category found', categories).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const getActiveCategoriesByDate = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const categoriesByDate = await CategoryRepo.findActiveCategoriesSortedByTime(pageNumber, limit)
    new SuccessResponse('Categories sorted by date', categoriesByDate).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
export const getArchivedCategoriesByDate = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const categoriesByDate = await CategoryRepo.findArchivedCategoriesSortedByTime(pageNumber, limit)
    new SuccessResponse('Categories sorted by date', categoriesByDate).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
export const getActiveCategoriesByTitle = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const categoriesByTitle = await CategoryRepo.findActiveCategoriesSortedByAlphabet(pageNumber, limit)
    new SuccessResponse('Categories sorted by title', categoriesByTitle).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getArchivedCategoriesByTitle = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const categoriesByTitle = await CategoryRepo.findArchivedCategoriesSortedByAlphabet(pageNumber, limit)
    new SuccessResponse('Categories sorted by title', categoriesByTitle).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getActiveCategoriesByRank = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const categoriesByRank = await CategoryRepo.findActiveCategoriesSortedByRank(pageNumber, limit)
    new SuccessResponse('Categories sorted by rank', categoriesByRank).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const getArchivedCategoriesByRank = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const categoriesByRank = await CategoryRepo.findArchivedCategoriesSortedByRank(pageNumber, limit)
    new SuccessResponse('Categories sorted by rank', categoriesByRank).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const getSortedCategories = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const pageNumber = parseInt(req.query.pageNumber as string)
    const limit = parseInt(req.query.limit as string)
    const sortBy = req.query.sortBy as 'date' | 'title' | 'rank'
    const sortOrder = req.query.sortOrder as 'asc' | 'desc'
    let isArchivedParam = req.query.isArchived
    if (isArchivedParam === undefined) isArchivedParam = 'all'
    const isArchived = String(isArchivedParam) === 'all' ? undefined : String(isArchivedParam) === 'true'
    const searchQuery = req.query.keyword as string

    let categories
    const count = await adminCategoryRepo.findCount(isArchived, searchQuery)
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
          archived: isArchived,
          sortBy: 'time',
          sortOrder: 'asc',
          searchQuery
        })
        break
    }

    const status = isArchived ? 'Archived' : 'Active'
    new SuccessResponse(`${status} categories sorted by ${sortBy}`, { categories: categories, count: count }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const archiveCategory = asyncHandler(async (req: RoleRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  try {
    await CategoryRepo.archiveCategory(id)

    const archivedCategory = await CategoryRepo.findById(objectId)
    if (!archivedCategory) {
      throw new NotFoundError("Category not found")
    }
    const existingCategories = await CategoryRepo.findAllActiveCategories()

    if (existingCategories) {
      const largestRank = Math.max(...existingCategories.map((existingCategory) => existingCategory.rank))

      if (archivedCategory.rank < largestRank) {
        for (const existingCategory of existingCategories) {

          if (existingCategory.rank >= archivedCategory.rank) {
            if (existingCategory._id.equals(archivedCategory._id)) {
              continue
            }
            const updatedRank = existingCategory.rank - 1
            existingCategory.rank = updatedRank


            await CategoryRepo.update(existingCategory._id, existingCategory)
          }
        }
      }
    }
    new SuccessMsgResponse('Category and related topics and insights archived successfully').send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const unarchiveCategory = asyncHandler(async (req: RoleRequest, res) => {
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  try {
    await CategoryRepo.unarchiveCategory(id)
    const archivedCategory = await CategoryRepo.findById(objectId)
    if (!archivedCategory) {
      throw new NotFoundError("Category not found")
    }
    const existingCategories = await CategoryRepo.findAllActiveCategories()

    if (existingCategories) {
      const largestRank = Math.max(...existingCategories.map((existingCategory) => existingCategory.rank))

      if (archivedCategory.rank < largestRank) {
        for (const existingCategory of existingCategories) {

          if (existingCategory.rank >= archivedCategory.rank) {
            if (existingCategory._id.equals(archivedCategory._id)) {
              continue
            }

            const updatedRank = existingCategory.rank + 1
            existingCategory.rank = updatedRank


            await CategoryRepo.update(existingCategory._id, existingCategory)
          }
        }
      }
    }

    new SuccessMsgResponse('Category and related topics and insights unarchived successfully',).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const allActive = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const allCategory = await CategoryRepo.findAllActiveCategories()
    new SuccessResponse("All active categores", allCategory).send(res)
  }
  catch (error) {
    handleErrorResponse(error, res)
  }
})

