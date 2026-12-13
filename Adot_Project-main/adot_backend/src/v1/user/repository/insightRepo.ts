import { Types } from 'mongoose'
import Insight, { InsightModel } from '../../admin/model/insightModel'

async function findRandomTodaysInsights(count: number, stage: number): Promise<Insight[]> {
    const randomInsights = await InsightModel.aggregate([
      { $match: { stage: stage } },
      { $sample: { size: count } },
    ]).exec()
  
    return randomInsights
  }

async function findAll(): Promise<Insight[]> {
  return InsightModel.find({}).lean().exec()
}
async function findAllWithSavedStatus(savedInsights: Types.ObjectId[]): Promise<Insight[]> {
  try {
    if (!savedInsights) return [] 

    const insightIds = savedInsights.map((id) => new Types.ObjectId(id))

    const populatedInsights = await InsightModel.find({ _id: { $in: insightIds } }).exec()

    return populatedInsights
  } catch (error) {
    throw new Error('Failed to fetch insights saved by the user')
  }
}

async function findById(id: Types.ObjectId): Promise<Insight | null> {
  return InsightModel.findOne({ _id: id }).lean().exec()
}

async function findRankedInsights(
    count: number,
    currentRank: number,
    topicId: Types.ObjectId
  ): Promise<Insight[]> {
    const rankedInsights = await InsightModel.find({
      rank: { $gt: currentRank },
      topic: topicId,
    })
      .lean()
      .limit(count)
      .sort({ rank: 1 })
      .exec()
  
    return rankedInsights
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

async function searchStageInsights(query: string, stage: any): Promise<Insight[]> {
    try {
      return InsightModel.find({
        $and: [
          { stage: stage },
          {
            $or: [
              { 'versions.title': { $regex: new RegExp(query, 'i') } },
              { 'versions.content': { $regex: new RegExp(query, 'i') } },
            ],
          },
        ],
      }).lean().exec()
    } catch (error) {
      throw new Error('Error fetching insights')
    }
  }

async function searchSavedInsights(query: string, savedInsights: any): Promise<Insight[]> {
    try {
      return InsightModel.find({
        $and: [
          { _id: { $in: savedInsights } },
          {
            $or: [
              { 'versions.title': { $regex: new RegExp(query, 'i') } },
              { 'versions.content': { $regex: new RegExp(query, 'i') } },
            ],
          },
        ],
      }).lean().exec()
    } catch (error) {
      throw new Error('Error fetching insights')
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
  
async function findByStage(trimester: number): Promise<Insight[]> {
  const insights = await InsightModel.find({ stage: trimester })
    .lean()
    .exec()
  return insights
}

async function counts(topicId: Types.ObjectId): Promise<number> {
    const totalInsights = await InsightModel.countDocuments({
      topic: topicId,
    }).exec()
    return totalInsights
  }



export default {
  findAll,
  findAllWithSavedStatus,
  findById,
  findByTopic,
  findByTopicAndRecent,
  findByStage,
  searchInsights,
  searchStageInsights,
  searchSavedInsights,
  findRankedInsights,
  findRandomTodaysInsights,
  counts,
  fuzzySearchInsights
}