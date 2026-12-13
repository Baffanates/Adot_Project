import { ProtectedRequest } from "app-request"
import mongoose, { Types } from "mongoose"
import { InternalError } from "../../../core/ApiError"
import UserTopicProgress from "../model/userTopicProgressModel"
import insightsRepo from "../../admin/repository/adminInsightsRepo"
import userTopicRepo from "../repository/userTopicRepo"
import asyncHandler from "../../../helpers/asyncHandler"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import { createContentAction } from "../../../helpers/createContentAction"

export async function updateProgress(
  userId: Types.ObjectId,
  TopicId: Types.ObjectId,
  isAdd: boolean
) {
  try {
    const topicProgress = await userTopicRepo.findByTopic(TopicId, userId)
    const total = await insightsRepo.counts(
      new mongoose.Types.ObjectId(TopicId)
    )
    if (topicProgress) {
      const count = isAdd
        ? topicProgress.totalReadInsights + 1
        : topicProgress.totalReadInsights - 1
      topicProgress.totalReadInsights = count
      const percent = Math.ceil((count / total) * 100)
      const previousProgress = topicProgress.coveragePercentage
      topicProgress.coveragePercentage = percent
      const addPercentage = await userTopicRepo.update(
        topicProgress._id,
        topicProgress
      )
      if (topicProgress.coveragePercentage < 100 && previousProgress == 100)  createContentAction(userId, TopicId, 'topic','uncomplete','Topic completed',true)
      if (topicProgress.coveragePercentage == 100) createContentAction(userId, TopicId, 'topic','complete','Topic completed',true)
      return addPercentage
    } else {
      try {
        const createdInsight = await userTopicRepo.create({
          userId: userId,
          coveragePercentage: Math.ceil((1 / total) * 100),
          totalReadInsights: 1,
          topicId: TopicId,
        } as unknown as UserTopicProgress)

        if (total == 1) createContentAction(userId, TopicId, 'topic','complete','Topic completed',true)

        return createdInsight.coveragePercentage
      } catch (error) {
        createContentAction(userId, TopicId, 'topic','complete','Could not add progress to topic',false)
        throw new InternalError("Could not add progress to topic")
      }
    }
  } catch (error) {
    createContentAction(userId, TopicId, 'topic','complete','Could not add progress to topic',false)
    throw new InternalError("Could not add progress to topic")
  }
}

export const topicPercent = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const topicId = new mongoose.Types.ObjectId(req.params.id)
    const progress = await userTopicRepo.findByTopic(topicId, req.user._id)
    if (progress) {
      res.status(200).json(progress)
    } else {
      res.status(401).json("Topic could not be found")
    }
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
