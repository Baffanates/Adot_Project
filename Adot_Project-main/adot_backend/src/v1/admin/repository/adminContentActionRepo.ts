import { PipelineStage, Types } from 'mongoose'
import ContentAction, { ContentActionModel} from '../model/contentActionsModel'

async function create(contentAction: ContentAction): Promise<ContentAction> {
  const createdContentAction = await ContentActionModel.create(contentAction)
  return createdContentAction.toObject()
}

interface FilterOptions1 {
  sortBy?: 'view' | 'rank' | 'completion' | 'popularity' |'title';
  sortOrder?: 'asc' | 'desc';
}

async function findAllTimeBoundInsightPopularity(
  startDate: Date,
  endDate: Date,
  options: FilterOptions1,
  pageNumber: number,
  limit: number
) {
  const { sortBy, sortOrder } = options
  const skipValue = Math.max(0, limit * (pageNumber - 1))

  const basePipeline: PipelineStage[] = [
    {
      $match: {
        $or: [
          { action: { $in: ['read', 'complete', 'incomplete'] } }
        ],
        documentName: 'insight',
        createdAt: {
          $gte: new Date(startDate),
          $lte: new Date(endDate)
        }
      }
    },
    {
      $group: {
        _id: { documentId: '$documentId', userId: '$userId', action: '$action' },
        count: { $sum: 1 }
      }
    },
    {
      $group: {
        _id: '$_id.documentId',
        viewCount: {
          $sum: {
            $cond: {
              if: { $eq: ['$_id.action', 'read'] },
              then: '$count',
              else: 0
            }
          }
        },
        completionCount: {
          $sum: {
            $cond: {
              if: { $eq: ['$_id.action', 'complete'] },
              then: '$count',
              else: 0
            }
          }
        },
      }
    },
    {
      $lookup: {
        from: 'insights',
        localField: '_id',
        foreignField: '_id',
        as: 'insight'
      }
    },
    {
      $unwind: '$insight'
    },
    {
      $project: {
        _id: 0,
        documentId: '$_id',
        documentName: 'insight',
        viewCount: 1,
        completionCount: 1,
        insight: 1
      }
    },
    {
      $addFields: {
        popularityLevel: {
          $cond: {
            if: { $eq: ['$viewCount', 0] },
            then: 0,
            else:  {
              $multiply: [
                {
                  $divide: [
                    { $toDouble: '$completionCount' },
                    { $toDouble: '$viewCount' }
                  ]
                },
                100
              ]
            }
          }
        }
      }
    },
    {
      $sort: {
        
          ...(sortBy === 'title' && {
            'insights.versions.language': sortOrder === 'asc' ? -1 : -1,
            'insights.versions.title': sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'completion' && {
            completionCount: sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'view' && {
            viewCount: sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'rank' && {
            'insights.rank': sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'popularity' && {
            popularityLevel: sortOrder === 'asc' ? 1 : -1
          }),
        
      }
    },
  ]
  
  const paginationPipeline = [...basePipeline, { $skip: skipValue }, { $limit: limit }]
  const insights = await ContentActionModel.aggregate(paginationPipeline)
  const count = (await ContentActionModel.aggregate(basePipeline)).length
  const result = {insights, count}

  return result
}

async function findAllTimeBoundTopicPopularity(
  startDate: Date,
  endDate: Date,
  options: FilterOptions1,
  pageNumber: number,
  limit: number
) {
  const { sortBy, sortOrder } = options
  const skipValue = Math.max(0, limit * (pageNumber - 1))

  const basePipeline: PipelineStage[] = [
    {
      $match: {
        $or: [
          { action: { $in: ['read', 'complete', 'incomplete'] } }
        ],
        documentName: 'topic',
        createdAt: {
          $gte: new Date(startDate),
          $lte: new Date(endDate)
        }
      }
    },
    {
      $group: {
        _id: { documentId: '$documentId', userId: '$userId', action: '$action' },
        count: { $sum: 1 }
      }
    },
    {
      $group: {
        _id: '$_id.documentId',
        viewCount: {
          $sum: {
            $cond: {
              if: { $eq: ['$_id.action', 'read'] },
              then: '$count',
              else: 0
            }
          }
        },
        completionCount: {
          $sum: {
            $cond: {
              if: { $eq: ['$_id.action', 'complete'] },
              then: '$count',
              else: 0
            }
          }
        },
      }
    },
    {
      $lookup: {
        from: 'topics',
        localField: '_id',
        foreignField: '_id',
        as: 'topic'
      }
    },
    {
      $unwind: '$topic'
    },
    {
      $project: {
        _id: 0,
        documentId: '$_id',
        documentName: 'topic',
        viewCount: 1,
        completionCount: 1,
        topic: 1
      }
    },
    {
      $addFields: {
        popularityLevel: {
          $cond: {
            if: { $eq: ['$viewCount', 0] },
            then: 0,
            else:  {
              $multiply: [
                {
                  $divide: [
                    { $toDouble: '$completionCount' },
                    { $toDouble: '$viewCount' }
                  ]
                },
                100
              ]
            }
          }
        }
      }
    },
    {
      $sort: {
        
          ...(sortBy === 'title' && {
            'topics.versions.language': sortOrder === 'asc' ? -1 : -1,
            'topics.versions.title': sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'completion' && {
            completionCount: sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'view' && {
            viewCount: sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'rank' && {
            'topics.rank': sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'popularity' && {
            popularityLevel: sortOrder === 'asc' ? 1 : -1
          }),
        
      }
    },
  ]
  const paginationPipeline = [...basePipeline, { $skip: skipValue }, { $limit: limit }]
  const topics = await ContentActionModel.aggregate(paginationPipeline)
  const count = (await ContentActionModel.aggregate(basePipeline)).length
  const result = {topics, count}

  return result
}


async function findAllTimeBoundCategoryPopularity(
  startDate: Date,
  endDate: Date,
  options: FilterOptions1,
  pageNumber: number,
  limit: number
) {
  const { sortBy, sortOrder } = options
  const skipValue = Math.max(0, limit * (pageNumber - 1))

  const basePipeline: PipelineStage[] = [
    {
      $match: {
        $or: [
          { action: { $in: ['read', 'complete', 'incomplete'] } }
        ],
        documentName: 'category',
        createdAt: {
          $gte: new Date(startDate),
          $lte: new Date(endDate)
        }
      }
    },
    {
      $group: {
        _id: { documentId: '$documentId', userId: '$userId', action: '$action' },
        count: { $sum: 1 }
      }
    },
    {
      $group: {
        _id: '$_id.documentId',
        viewCount: {
          $sum: {
            $cond: {
              if: { $eq: ['$_id.action', 'read'] },
              then: '$count',
              else: 0
            }
          }
        },
        completionCount: {
          $sum: {
            $cond: {
              if: { $eq: ['$_id.action', 'complete'] },
              then: '$count',
              else: 0
            }
          }
        },
      }
    },
    {
      $lookup: {
        from: 'categories',
        localField: '_id',
        foreignField: '_id',
        as: 'category'
      }
    },
    {
      $unwind: '$category'
    },
    {
      $project: {
        _id: 0,
        documentId: '$_id',
        documentName: 'category',
        viewCount: 1,
        completionCount: 1,
        category: 1
      }
    },
    {
      $addFields: {
        popularityLevel: {
          $cond: {
            if: { $eq: ['$viewCount', 0] },
            then: 0,
            else: {
              $multiply: [
                {
                  $divide: [
                    { $toDouble: '$completionCount' },
                    { $toDouble: '$viewCount' }
                  ]
                },
                100
              ]
            }
          }
        }
      }
    },
    {
      $sort: {
        
          ...(sortBy === 'title' && {
            'categories.versions.language': sortOrder === 'asc' ? -1 : -1,
            'categories.versions.title': sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'completion' && {
            completionCount: sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'view' && {
            viewCount: sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'rank' && {
            'categories.rank': sortOrder === 'asc' ? 1 : -1
          }),
          ...(sortBy === 'popularity' && {
            popularityLevel: sortOrder === 'asc' ? 1 : -1
          }),
        
      }
    },
  ]
  const paginationPipeline = [...basePipeline, { $skip: skipValue }, { $limit: limit }]
  const categories = await ContentActionModel.aggregate(paginationPipeline)
  const count = (await ContentActionModel.aggregate(basePipeline)).length
  const result = {categories, count}

  return result
}


async function checkExistingRecord (userId: Types.ObjectId, documentId:Types.ObjectId,action:string, documentName:string)
{
  const exist = await ContentActionModel.find({userId:userId,documentId:documentId,action:action, documentName:documentName})
  if (exist.length > 0) return true
  return false
}
export default {
    create,
    findAllTimeBoundInsightPopularity,
    findAllTimeBoundTopicPopularity,
    findAllTimeBoundCategoryPopularity,
    checkExistingRecord
}