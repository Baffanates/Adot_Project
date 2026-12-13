import { Types } from "mongoose"
import UserTopicProgress, {
  UserTopicProgressModel,
} from "../model/userTopicProgressModel"

async function create(progress: UserTopicProgress): Promise<UserTopicProgress> {
  const createdTProgress = await UserTopicProgressModel.create(progress)
  return createdTProgress.toObject()
}

async function findByTopic(
  id: Types.ObjectId,
  user: Types.ObjectId
): Promise<UserTopicProgress | null> {
  return UserTopicProgressModel.findOne({ topicId: id, userId: user })
    .lean()
    .exec()
}
async function findAllByUser(id: Types.ObjectId): Promise<UserTopicProgress[]> {
  return findDetailedProgress({ userId: id })
}
async function findDetailedProgress(
  query: Record<string, unknown>
): Promise<UserTopicProgress[]> {
  return UserTopicProgressModel.find(query).lean().exec()
}

async function update(
  id: Types.ObjectId,
  updatedProgress: UserTopicProgress
): Promise<UserTopicProgress | null> {
  const updated = await UserTopicProgressModel.findByIdAndUpdate(
    id,
    updatedProgress
  )
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await UserTopicProgressModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

export default {
  create,
  findByTopic,
  update,
  deleteById,
  findAllByUser,
}
