import { Types } from 'mongoose'
import Category, { CategoryModel } from '../model/categoryModel'
import { TopicModel } from '../model/topicModel'
import { InsightModel } from '../model/insightModel'

async function create(category: Category): Promise<Category> {
  const createdCategory = await CategoryModel.create(category)
  return createdCategory.toObject()
}

async function findAllCategoriesWithTopics(pipeline: any[]) {
  return CategoryModel.aggregate(pipeline)
}

async function findAllActiveCategories() {
  return CategoryModel.find({archived:false})
  
}

async function findById(id: Types.ObjectId): Promise<Category | null> {
  return CategoryModel.findOne({ _id: id }).lean().exec()
}

async function update(id: Types.ObjectId, updatedCategory: Category): Promise<Category | null> {
  const updated = await CategoryModel.findByIdAndUpdate(id, updatedCategory, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await CategoryModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

async function fuzzySearchCategories(query: string): Promise<Category[]> {
  try {
    return CategoryModel.find({
          $or: [
            { 'versions.title': { $regex: new RegExp(query, 'i') } },
          ],
    }).lean().exec()
  } catch (error) {
    throw new Error('Error fetching categories')
  }
}
async function archiveCategory(id: string): Promise<void> {
  const categoryId = new Types.ObjectId(id)

  await CategoryModel.findByIdAndUpdate(categoryId, { $set: { archived: true } })

  const topics = await TopicModel.find({ category: categoryId })

  for (const topic of topics) {
    const topicId = topic._id
    await TopicModel.findByIdAndUpdate(topicId, { $set: { archived: true } })
    await InsightModel.updateMany(
      { topic: topicId },
      { $set: { 'archived': true } }
    )
  }
}

async function unarchiveCategory(id: string): Promise<void> {
  const categoryId = new Types.ObjectId(id)


  await CategoryModel.findByIdAndUpdate(categoryId, { $set: { archived: false } })
  const topics = await TopicModel.find({ category: categoryId })
  for (const topic of topics) {
    const topicId = topic._id
    
    await TopicModel.findByIdAndUpdate(topicId, { $set: { archived: false } })
    await InsightModel.updateMany(
      { topic: topicId },
      { $set: { 'archived': false } }
    )
  }
}


async function findActiveCategoriesSortedByTime(
  pageNumber: number,
  limit: number,
): Promise<Category[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return CategoryModel.find({ archived: false })
    .skip(skipValue)
    .limit(limit)
    .sort({ updatedAt: -1 })
    .lean()
    .exec()
}

async function findArchivedCategoriesSortedByTime(
  pageNumber: number,
  limit: number,
): Promise<Category[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return CategoryModel.find({ archived: true })
    .skip(skipValue)
    .limit(limit)
    .sort({ updatedAt: -1 })
    .lean()
    .exec()
}

async function findActiveCategoriesSortedByAlphabet(
  pageNumber: number,
  limit: number,
): Promise<Category[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))

  const categories = await CategoryModel.aggregate([
    {
      $match: { archived: false, 'versions.language': 'English' },
    },
    {
      $unwind: '$versions',
    },
    {
      $match: { 'versions.language': 'English' },
    },
    {
      $sort: { 'versions.title': 1 },
    },
    {
      $skip: skipValue,
    },
    {
      $limit: limit,
    },
  ])

  return categories
}

async function findArchivedCategoriesSortedByAlphabet(
  pageNumber: number,
  limit: number,
): Promise<Category[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))

  const categories = await CategoryModel.aggregate([
    {
      $match: { archived: true, 'versions.language': 'English' },
    },
    {
      $unwind: '$versions',
    },
    {
      $match: { 'versions.language': 'English' },
    },
    {
      $sort: { 'versions.title': 1 },
    },
    {
      $skip: skipValue,
    },
    {
      $limit: limit,
    },
  ])

  return categories
}


async function findActiveCategoriesSortedByRank(
  pageNumber: number,
  limit: number,
): Promise<Category[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return CategoryModel.find({ archived: false })
    .sort({ rank: 1 })
    .skip(skipValue)
    .limit(limit)
    .lean()
    .exec()
}

async function findArchivedCategoriesSortedByRank(
  pageNumber: number,
  limit: number,
): Promise<Category[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return CategoryModel.find({ archived: true })
    .sort({ rank: 1 })
    .skip(skipValue)
    .limit(limit)
    .lean()
    .exec()
}


export interface FindCategoriesOptions {
  pageNumber: number;
  limit: number;
  archived?: boolean  |undefined;
  sortBy: 'time' | 'alphabet' | 'rank';
  sortOrder: 'asc' | 'desc';
  searchQuery:string
}
type AggregatePipeline = Array<{
  $match?: Record<string, any>;
  $addFields?: Record<string, any>;
  $sort?: { [key: string]: 1 | -1 } | undefined;
  $skip?: number | undefined;
  $limit?: number | undefined;
  $project?: Record<string, any> | undefined;
  $unwind?: string | undefined;
  $group?: Record<string, any> | undefined;
  $lookup?: {
    from: string;
    localField: string;
    foreignField: string;
    as: string;
  } | undefined; 
}>;

async function findCategories(options: FindCategoriesOptions): Promise<Category[]> {
  const { pageNumber, limit, archived, sortBy, sortOrder ,searchQuery} = options
  const skipValue = Math.max(0, limit * (pageNumber - 1))


  const baseQuery = {
    $or: [ 
      { 'versions.title': { $regex: new RegExp(searchQuery, 'i') } }
    ],
    ...(archived === undefined ? {} : { archived })
  }
  const sortField = sortBy === 'alphabet' ? 'versions.title' : sortBy

  const sortDirection = sortOrder === 'asc' ? 1 : -1

  const aggregateOptions: AggregatePipeline = [
    {
      $match: baseQuery,
    },
    {
      $unwind: '$versions',
    },
    {
      $sort: { 'versions.language': 1, _id: 1 },
    },
    {
      $group: {
        _id: '$_id',
        versions: { $push: '$versions' },
        rank: { $first: '$rank' },
        archived: { $first: '$archived' },
        createdAt: { $first: '$createdAt' },
        updatedAt: { $first: '$updatedAt' },
      },
    },
    {
      $sort: { [sortBy === 'time' ? 'updatedAt' : sortField]: sortDirection },
    },
    {
      $skip: skipValue,
    },
    {
      $limit: limit,
    },
    {
      $lookup: {
        from: 'topics',
        localField: '_id',
        foreignField: 'category',
        as: 'topics',
      },
    },
    {
      $project: {
        _id: 1,
        versions: 1,
        rank: 1,
        archived: 1,
        createdAt: 1,
        updatedAt: 1,
        topics: {
          $map: {
            input: '$topics',
            as: 'topic',
            in: {
              _id: '$$topic._id',
              versions: '$$topic.versions',
              thumbnailImage: '$$topic.thumbnailImage',
              category: '$$topic.category',
              rank: '$$topic.rank',
              archived: '$$topic.archived',
              createdAt: '$$topic.createdAt',
              updatedAt: '$$topic.updatedAt',
            },
          },
        },
      },
    },
  ]

  
    const result = await CategoryModel.aggregate(aggregateOptions as any[])
    return result
}


async function findCount(
  archived: boolean | undefined,
  searchQuery: string
): Promise<number> {
  const baseQuery = {
    $or: [
      { 'versions.title': { $regex: new RegExp(searchQuery, 'i') } }
    ],
    ...(archived === undefined ? {} : { archived })
  }

  if (archived === undefined)
    return CategoryModel.find(baseQuery).countDocuments()
  return CategoryModel.find({ ...baseQuery, archived: archived }).countDocuments()
}


async function getLastCategoryCreatedDateBefore(date: Date): Promise<Date | null> {
    const result = await CategoryModel
      .findOne({ createdAt: { $lt: date } })
      .sort({ createdAt: -1 })
      .select('createdAt')
      .lean()
      .exec()

    return result ? result.createdAt : null
  }
  
async function getCategoryCountBeforeDate(date: Date): Promise<number> {
    const count = await CategoryModel.countDocuments({ createdAt: { $lte: date } })
    return count
  }

  async function getCategoriesAddedStats(startDate: Date, endDate: Date): Promise<any[]> {
      const pipeline: any[] = [
        {
          $match: {
            createdAt: { $gte: startDate, $lte: endDate },
          },
        },
        {
          $group: {
            _id: { $dateToString: { format: '%Y-%m-%d', date: '$createdAt' } },
            count: { $sum: 1 },
          },
        },
        {
          $sort: { _id: 1 },
        },
      ]
  
      const stats = await CategoryModel.aggregate<any>(pipeline)
      return stats
    
  }

async function findCountInRange(
  start: Date, end: Date
): Promise<number> {
  return CategoryModel.find().countDocuments({
    createdAt: {
      $gte: start,
      $lt: end
    }
  })

}
  
  

export default {
  create,
  findAllCategoriesWithTopics,
  findById,
  update,
  deleteById,
  fuzzySearchCategories,
  findActiveCategoriesSortedByTime,
  findArchivedCategoriesSortedByTime,
  findActiveCategoriesSortedByAlphabet,
  findArchivedCategoriesSortedByAlphabet,
  findActiveCategoriesSortedByRank,
  findArchivedCategoriesSortedByRank,
  archiveCategory,
  unarchiveCategory,
  findCategories,
  findCount,
  getLastCategoryCreatedDateBefore,
  getCategoryCountBeforeDate,
  getCategoriesAddedStats,
  findCountInRange,
  findAllActiveCategories
  
}
