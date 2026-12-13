import { Types } from 'mongoose'
import Insight, { InsightModel } from '../model/insightModel'

async function create(insight: Insight): Promise<Insight> {
  const now = new Date()
  insight.createdAt = insight.updatedAt = now
  const createdInsight = await InsightModel.create(insight)
  return createdInsight.toObject()
}

async function findAll(): Promise<Insight[]> {
  return InsightModel.find({}).lean().exec()
}

async function findById(id: Types.ObjectId): Promise<Insight | null> {
  return InsightModel.findOne({ _id: id }).lean().exec()
}

async function update(id: Types.ObjectId, updatedInsight: Insight): Promise<Insight | null> {
  const updated = await InsightModel.findByIdAndUpdate(id, updatedInsight, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await InsightModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

async function findByTopic(topicId: Types.ObjectId): Promise<Insight[]> {
  return InsightModel.find({ topic: topicId })
    .lean()
    .exec()
}

async function findByTopicAndRecent(
  topicId: Types.ObjectId,
  recentThreshold: number
): Promise<Insight[]> {
  return InsightModel.find({
    topic: topicId,
    createdAt: { $gte: new Date(Date.now() - recentThreshold * 24 * 60 * 60 * 1000) },
  })
    .populate('topic')
    .lean()
    .exec()
}

async function findAllWithSavedStatus(savedInsights: Types.ObjectId[]): Promise<Insight[]> {
  try {
    const insightIds = savedInsights.map((id) => new Types.ObjectId(id))

    const populatedInsights = await InsightModel.find({ _id: { $in: insightIds } }).exec()

    return populatedInsights
  } catch (error) {
    throw new Error('Failed to fetch insights saved by the user')
  }
}
async function searchInsights(query: string): Promise<Insight[]> {
  try {
    return InsightModel.find({
      $or: [
        { 'versions.title': { $regex: new RegExp(query, 'i') } },
        { 'versions.content': { $regex: new RegExp(query, 'i') } },
      ],
    }).lean().exec()
  } catch (error) {
    throw new Error('Error fetching insights')
  }
}

async function findRankedInsights(
  count: number,
  currentRank: number,
  topicId: Types.ObjectId
): Promise<any[]> { 
  const rankedInsightsQuery = InsightModel.find({
    rank: { $gt: currentRank },
    topic: topicId,
  })
    .limit(count)
    .sort({ rank: 1 })

  const rankedInsights = await rankedInsightsQuery.lean().exec()

  return rankedInsights
}

async function counts(topicId: Types.ObjectId): Promise<number> {
  const totalInsights = await InsightModel.countDocuments({
    topic: topicId,
  }).exec()
  return totalInsights
}


async function fuzzySearchInsights(query: string): Promise<Insight[]> {
  try {
    return InsightModel.find({
          $or: [
            { 'versions.title': { $regex: new RegExp(query, 'i') } },
            { 'versions.content': { $regex: new RegExp(query, 'i') } },
          ],
    }).lean().exec()
  } catch (error) {
    throw new Error('Error fetching insights')
  }
}


async function findActiveInsightsSortedByTime(
  pageNumber: number,
  limit: number,
): Promise<Insight[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return InsightModel.find({ archived: false })
    .skip(skipValue)
    .limit(limit)
    .sort({ updatedAt: -1 })
    .lean()
    .exec()
}

async function findArchivedInsightsSortedByTime(
  pageNumber: number,
  limit: number,
): Promise<Insight[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return InsightModel.find({ archived: true })
    .skip(skipValue)
    .limit(limit)
    .sort({ updatedAt: -1 })
    .lean()
    .exec()
}

async function findActiveInsightsSortedByAlphabet(
  pageNumber: number,
  limit: number,
): Promise<Insight[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))

  const insights = await InsightModel.aggregate([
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

  return insights
}

async function findArchivedInsightsSortedByAlphabet(
  pageNumber: number,
  limit: number,
): Promise<Insight[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))

  const insights = await InsightModel.aggregate([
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

  return insights
}


async function findActiveInsightsSortedByRank(
  pageNumber: number,
  limit: number,
): Promise<Insight[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return InsightModel.find({ archived: false })
    .sort({ rank: 1 })
    .skip(skipValue)
    .limit(limit)
    .lean()
    .exec()
}

async function findArchivedInsightsSortedByRank(
  pageNumber: number,
  limit: number,
): Promise<Insight[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return InsightModel.find({ archived: true })
    .sort({ rank: 1 })
    .skip(skipValue)
    .limit(limit)
    .lean()
    .exec()
}


 
async function archiveInsight(id: string): Promise<void> {
  const insightId = new Types.ObjectId(id)
  await InsightModel.findByIdAndUpdate(insightId, { $set: { archived: true } })
}

async function unarchiveInsight(id: string): Promise<void> {
  const insightId = new Types.ObjectId(id)
  await InsightModel.findByIdAndUpdate(insightId, { $set: { archived: false } })
  
}

 
export interface FindInsightsOptions {
  pageNumber: number;
  limit: number;
  archived?: boolean | undefined;
  sortBy: 'time' | 'alphabet' | 'rank';
  sortOrder: 'asc' | 'desc';
  searchQuery: string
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

}>;
async function findInsights(options: FindInsightsOptions): Promise<Insight[]> {
  const { pageNumber, limit, archived, sortBy, sortOrder,searchQuery } = options
  const skipValue = Math.max(0, limit * (pageNumber - 1))

  const baseQuery = {
    $or: [
      { 'versions.title': { $regex: new RegExp(searchQuery, 'i') } },
      { 'versions.content': { $regex: new RegExp(searchQuery, 'i') } },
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
        thumbnailImage: { $first: '$thumbnailImage' },
        category: { $first: '$category' },
        stage: { $first: '$stage' },
        referance: { $first: '$referance' },
        reviewer: { $first: '$reviewer' },
        status: { $first: '$status' },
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
      $project: {
        _id: 1,
        versions: 1,
        thumbnailImage: 1,
        category: 1,
        topic: 1,
        rank: 1,
        stage: 1,
        referance: 1,
        reviewer: 1,
        status: 1,
        archived: 1,
        createdAt: 1,
        updatedAt: 1,
      },
    },
  ]
  

  try {
    const result = await InsightModel.aggregate(aggregateOptions as any[])
    return result
  } catch (error) {
    // eslint-disable-next-line no-console
    console.error('Aggregation Error:', error)
    throw error
  }
}


async function findCount(
  archived: boolean | undefined,
  searchQuery: string
): Promise<number> {
  const baseQuery = {
    $or: [
      { 'versions.title': { $regex: new RegExp(searchQuery, 'i') } },
      { 'versions.content': { $regex: new RegExp(searchQuery, 'i') } }
    ],
    ...(archived === undefined ? {} : { archived })
  }

  if (archived === undefined)
    return InsightModel.find(baseQuery).countDocuments()
  return InsightModel.find({ ...baseQuery, archived: archived }).countDocuments()
}

async function findCountInRange(
  start: Date, end: Date
): Promise<number> {
  return InsightModel.find().countDocuments({
    createdAt: {
      $gte: start,
      $lt: end
    }
  })

}


async function getLastInsightCreatedDateBefore(date: Date): Promise<Date | null> {
  const result = await InsightModel
    .findOne({ createdAt: { $lt: date } })
    .sort({ createdAt: -1 })
    .select('createdAt')
    .lean()
    .exec()

  return result ? result.createdAt : null
}

async function getInsightCountBeforeDate(date: Date): Promise<number> {
  const count = await InsightModel.countDocuments({ createdAt: { $lte: date } })
  return count
}

async function getInsightAddedStats(startDate: Date, endDate: Date): Promise<any[]> {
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

    const stats = await InsightModel.aggregate<any>(pipeline)
    return stats
  
}

async function findAllActiveCategories(id:Types.ObjectId) {
  return InsightModel.find({archived:false, topic:id})
} 

 
export default {
  create,
  findAll,
  findAllWithSavedStatus,
  findById,
  archiveInsight,
  unarchiveInsight,
  update,
  deleteById,
  findByTopic,
  findByTopicAndRecent,
  searchInsights,
  findRankedInsights,
  counts,
  fuzzySearchInsights,
  findActiveInsightsSortedByAlphabet,
  findActiveInsightsSortedByRank,
  findActiveInsightsSortedByTime,
  findArchivedInsightsSortedByAlphabet,
  findArchivedInsightsSortedByRank,
  findArchivedInsightsSortedByTime,
  findInsights,
  findCount,
  getLastInsightCreatedDateBefore,
  getInsightCountBeforeDate,
  getInsightAddedStats,
  findCountInRange,
  findAllActiveCategories
}
