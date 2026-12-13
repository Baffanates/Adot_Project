import { Types } from 'mongoose'
import Topic, { TopicModel } from '../../admin/model/topicModel'

async function fuzzySearchTopics(query: string): Promise<Topic[]> {
  try {
    return TopicModel.find({
          $or: [
            { 'versions.title': { $regex: new RegExp(query, 'i') } },
            { 'versions.description': { $regex: new RegExp(query, 'i') } },
          ],
    }).lean().exec()
  } catch (error) {
    throw new Error('Error fetching topics')
  }
}

async function findAll(): Promise<Topic[]> {
    return TopicModel.find({}).sort({ rank: 1 }).lean().exec()
  }

  async function findById(id: Types.ObjectId): Promise<Topic | null> {
    return TopicModel.findOne({ _id: id }).lean().exec()
  }

  async function findByCategoryId(categoryId: Types.ObjectId): Promise<Topic[]> {
    return TopicModel.find({ category: categoryId }).sort({ rank: 1 }).lean().exec()
  }


export default {
  findAll,
  findById,
  findByCategoryId,
  fuzzySearchTopics,
}
