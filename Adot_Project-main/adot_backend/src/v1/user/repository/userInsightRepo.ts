import { Types } from "mongoose"
import UserInsightProgress, {
  UserInsightProgressModel,
} from "../model/userInsightProgressModel"

async function create(
  progress: UserInsightProgress
): Promise<UserInsightProgress> {
  const createdTProgress = await UserInsightProgressModel.create(progress)
  return createdTProgress.toObject()
}

async function findByInsight(
  id: Types.ObjectId,
  user: Types.ObjectId
): Promise<UserInsightProgress | null> {
  return UserInsightProgressModel.findOne({ insightId: id, userId: user })
    .lean()
    .exec()
}
async function findAllByUser(
  id: Types.ObjectId
): Promise<UserInsightProgress[]> {
  return findDetailedProgress({ userId: id })
}
async function findDetailedProgress(
  query: Record<string, unknown>
): Promise<UserInsightProgress[]> {
  return UserInsightProgressModel.find(query).lean().exec()
}

async function update(
  id: Types.ObjectId,
  updatedProgress: UserInsightProgress
): Promise<UserInsightProgress | null> {
  const updated = await UserInsightProgressModel.findByIdAndUpdate(
    id,
    updatedProgress
  )
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await UserInsightProgressModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}
async function findByTopicAndUser(
  topicId: Types.ObjectId,
  userId: Types.ObjectId
): Promise<UserInsightProgress[]> {
  return UserInsightProgressModel.find({ topicId: topicId, userId: userId })
    .lean()
    .exec()
}

export default {
  create,
  findByInsight,
  update,
  deleteById,
  findAllByUser,
  findByTopicAndUser,
}
