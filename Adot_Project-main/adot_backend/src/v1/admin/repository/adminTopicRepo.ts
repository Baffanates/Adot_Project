import { Types } from 'mongoose'
import Topic, { TopicModel } from '../model/topicModel'
import { InsightModel } from '../model/insightModel'

async function create(topic: Topic): Promise<Topic> {
  const now = new Date()
  topic.createdAt = now
  topic.updatedAt = now
  const createdTopic = await TopicModel.create(topic)
  return createdTopic.toObject()
}

async function findAll(): Promise<Topic[]> {
  return TopicModel.find({}).sort({ rank: 1 }).lean().exec()
}

async function findAllTopicswithInsights(pipeline: any[]) {
  return TopicModel.aggregate(pipeline)
}

async function findById(id: Types.ObjectId): Promise<Topic | null> {
  return TopicModel.findOne({ _id: id }).lean().exec()
}
async function update(id: Types.ObjectId, updatedTopic: Topic): Promise<Topic | null> {
  const updated = await TopicModel.findByIdAndUpdate(id, updatedTopic, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await TopicModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

async function findByCategoryId(categoryId: Types.ObjectId): Promise<Topic[]> {
  return TopicModel.find({ category: categoryId }).sort({ rank: 1 }).lean().exec()
}

async function findTopicsWithRecentInsights(userId: Types.ObjectId): Promise<Topic[]> {
  const topics = await TopicModel.aggregate([
    {
      $lookup: {
        from: 'insights',
        localField: '_id',
        foreignField: 'topic',
        as: 'insights',
      },
    },
    {
      $lookup: {
        from: 'userTopicProgress',
        let: { topicId: '$_id' },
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
        as: 'coveragePercentage',
      },
    },
    {
      $unwind: '$insights',
    },
    {
      $match: {
        'insights.createdAt': { $exists: true },
      },
    },
    {
      $sort: {
        'insights.createdAt': -1,
      },
    },
    {
      $group: {
        _id: '$_id',
        thumbnailImage: { $first: '$thumbnailImage' },
        versions: { $first: '$versions' },
        category: { $first: '$category' },
        rank: { $first: '$rank' },
        createdAt: { $first: '$createdAt' },
        updatedAt: { $first: '$updatedAt' },
        coveragePercentage: {
          $first: {
            $ifNull: [{ $arrayElemAt: ['$coveragePercentage.coveragePercentage', 0] }, 0],
          },
        },
        insights: { $push: '$insights' },
      },
    },
    {
      $sort: {
        'insights.createdAt': -1,
      },
    },
    {
      $project: {
        _id: 0,
        thumbnailImage: 1,
        versions: 1,
        category: 1,
        rank: 1,
        createdAt: 1,
        updatedAt: 1,
        coveragePercentage: 1,
        insights: {
          $slice: ['$insights', 5],
        },
      },
    },
  ])

  return topics
}


async function fuzzySearchTopics(query: string): Promise<Topic[]> {
  try {
    return TopicModel.find({
          $or: [
            { 'versions.title': { $regex: new RegExp(query, 'i') } },
            {'versions.description': { $regex: new RegExp(query, 'i') }}
          ],
    }).lean().exec()
  } catch (error) {
    throw new Error('Error fetching topics')
  }
}

async function findActiveTopicsSortedByTime(
  pageNumber: number,
  limit: number,
): Promise<Topic[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return TopicModel.find({ archived: false })
    .skip(skipValue)
    .limit(limit)
    .sort({ updatedAt: -1 })
    .lean()
    .exec()
}

async function findArchivedTopicsSortedByTime(
  pageNumber: number,
  limit: number,
): Promise<Topic[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return TopicModel.find({ archived: true })
    .skip(skipValue)
    .limit(limit)
    .sort({ updatedAt: -1 })
    .lean()
    .exec()
}

async function findActiveTopicsSortedByAlphabet(
  pageNumber: number,
  limit: number,
): Promise<Topic[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return TopicModel.aggregate([
    {
      $match: {
        archived: false,
        'versions.language': 'English',
      },
    },
    {
      $addFields: {
        englishVersion: {
          $arrayElemAt: [
            {
              $filter: {
                input: '$versions',
                cond: { $eq: ['$$this.language', 'English'] },
              },
            },
            0,
          ],
        },
      },
    },
    {
      $sort: {
        'englishVersion.title': 1,
      },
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
        thumbnailImage: 1,
        versions: '$englishVersion',
        category: 1,
        rank: 1,
        createdAt: 1,
        updatedAt: 1,
        archived: 1,
      },
    },
  ]).collation({ locale: 'en', strength: 2 })
}

async function findArchivedTopicsSortedByAlphabet(
  pageNumber: number,
  limit: number,
): Promise<Topic[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return TopicModel.aggregate([
    {
      $match: {
        archived: true,
        'versions.language': 'English',
      },
    },
    {
      $addFields: {
        englishVersion: {
          $arrayElemAt: [
            {
              $filter: {
                input: '$versions',
                cond: { $eq: ['$$this.language', 'English'] },
              },
            },
            0,
          ],
        },
      },
    },
    {
      $sort: {
        'englishVersion.title': 1,
      },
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
        thumbnailImage: 1,
        versions: '$englishVersion',
        category: 1,
        rank: 1,
        createdAt: 1,
        updatedAt: 1,
        archived: 1,
      },
    },
  ]).collation({ locale: 'en', strength: 2 })
}
async function findActiveTopicsSortedByRank(
  pageNumber: number,
  limit: number,
): Promise<Topic[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return TopicModel.find({ archived: false })
    .sort({ rank: 1 })
    .skip(skipValue)
    .limit(limit)
    .lean()
    .exec()
}

async function findArchivedTopicsSortedByRank(
  pageNumber: number,
  limit: number,
): Promise<Topic[]> {
  const skipValue = Math.max(0, limit * (pageNumber - 1))
  return TopicModel.find({ archived: true })
    .sort({ rank: 1 })
    .skip(skipValue)
    .limit(limit)
    .lean()
    .exec()
}

async function archiveTopic(id: string): Promise<void> {
  const topicId = new Types.ObjectId(id)
  await TopicModel.findByIdAndUpdate(topicId, { $set: { archived: true } })
  await InsightModel.updateMany(
    { topic: topicId },
    { $set: { 'archived': true } }
  )
}

async function unarchiveTopic(id: string): Promise<void> {
  const topicId = new Types.ObjectId(id)
  await TopicModel.findByIdAndUpdate(topicId, { $set: { archived: false } })
  await InsightModel.updateMany(
    { topic: topicId },
    { $set: { 'archived': false } }
  )

}
interface FindTopicsOptions {
  pageNumber: number;
  limit: number;
  archived?: boolean | undefined;
  sortBy: 'time' | 'alphabet' | 'rank';
  sortOrder: 'asc' | 'desc';
  searchQuery: string
}
type AggregatePipeline = Array<{
  $match?: Record<string, any>;
  $unwind?: string | undefined;
  $addFields?: Record<string, any>;
  $sort?: { [key: string]: 1 | -1 } | undefined;
  $skip?: number | undefined;
  $limit?: number | undefined;
  $project?: Record<string, any> | undefined;
  $group?: Record<string, any> | undefined;
  $lookup?: {
    from: string;
    localField: string;
    foreignField: string;
    as: string;
  } | undefined;
}>;


async function findTopics(options: FindTopicsOptions): Promise<Topic[]> {
  const { pageNumber, limit, archived, sortBy, sortOrder, searchQuery } = options
  const skipValue = Math.max(0, limit * (pageNumber - 1))

  const baseQuery = {
    $or: [
      { 'versions.title': { $regex: new RegExp(searchQuery, 'i') } },
      { 'versions.description': { $regex: new RegExp(searchQuery, 'i') } },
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
        from: 'insights',
        localField: '_id',
        foreignField: 'topic',
        as: 'insights',
      },
    },
    {
      $project: {
        _id: 1,
        versions: 1,
        thumbnailImage: 1,
        category: 1,
        rank: 1,
        archived: 1,
        createdAt: 1,
        updatedAt: 1,
        insights: {
          $map: {
            input: '$insights',
            as: 'insight',
            in: {
              _id: '$$insight._id',
              versions: '$$insight.versions',
              thumbnailImage: '$$insight.thumbnailImage',
              category: '$$insight.category',
              rank: '$$insight.rank',
              archived: '$$insight.archived',
              createdAt: '$$insight.createdAt',
              updatedAt: '$$insight.updatedAt',
              stage: '$$insight.stage',
              reference: '$$insight.reference',
              reviewer: '$$insight.reviewer',
            },
          },
        },
      },
    },
  ]


  const result = await TopicModel.aggregate(aggregateOptions as any[])
  return result

}



async function findCount(
  archived: boolean | undefined,
  searchQuery: string
): Promise<number> {
  const baseQuery = {
    $or: [
      { 'versions.title': { $regex: new RegExp(searchQuery, 'i') } },
      { 'versions.description': { $regex: new RegExp(searchQuery, 'i') } },
    ],
  }

  if (archived === undefined)
    return TopicModel.find(baseQuery).countDocuments()
  return TopicModel.find({ ...baseQuery, archived: archived }).countDocuments()
}


async function findByIdwithInsights(id: Types.ObjectId): Promise<Topic | null> {

  const topic = await TopicModel.findOne({ _id: id }).lean().exec()
  if (!topic) return null
  const insights = await InsightModel.find({ topic: id }).lean().exec()
  const topicWithInsights = { ...topic, insights }

  return topicWithInsights

}


async function getLastTopicCreatedDateBefore(date: Date): Promise<Date | null> {
  const result = await TopicModel
    .find({ createdAt: { $lt: date } })
    .sort({ createdAt: -1 })
    .select('createdAt')
    .limit(1)
    .lean()
    .exec()

  return result && result.length > 0 ? (result[0].createdAt as Date) : null
}



async function getTopicCountBeforeDate(date: Date): Promise<number> {
  const count = await TopicModel.countDocuments({ createdAt: { $lte: date } })
  return count
}

async function getTopicsAddedStats(startDate: Date, endDate: Date): Promise<any[]> {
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

  const stats = await TopicModel.aggregate<any>(pipeline)
  return stats

}

async function findCountInRange(
  start: Date, end: Date
): Promise<number> {
  return TopicModel.find().countDocuments({
    createdAt: {
      $gte: start,
      $lt: end
    }
  })

}

async function findAllActiveCategories(id: Types.ObjectId) {
  return TopicModel.find({ archived: false, category: id })
}



export default {
  create,
  findAll,
  findById,
  update,
  deleteById,
  findByCategoryId,
  findTopicsWithRecentInsights,
  fuzzySearchTopics,
  findAllTopicswithInsights,
  findActiveTopicsSortedByAlphabet,
  findActiveTopicsSortedByRank,
  findActiveTopicsSortedByTime,
  findArchivedTopicsSortedByAlphabet,
  findArchivedTopicsSortedByRank,
  findArchivedTopicsSortedByTime,
  archiveTopic,
  unarchiveTopic,
  findTopics,
  findCount,
  findByIdwithInsights,
  getLastTopicCreatedDateBefore,
  getTopicCountBeforeDate,
  getTopicsAddedStats,
  findCountInRange,
  findAllActiveCategories
}
