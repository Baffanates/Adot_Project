import { ProtectedRequest } from "app-request"
import mongoose from "mongoose"
import { SuccessResponse } from "../../../core/ApiResponse"
import UserInsightProgress from "../model/userInsightProgressModel"
import insightsRepo from "../../admin/repository/adminInsightsRepo"
import userInsightRepo from "../repository/userInsightRepo"
import asyncHandler from "../../../helpers/asyncHandler"
import { updateProgress } from "./userTopicController"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import { createContentAction } from "../../../helpers/createContentAction"

export const markRead = asyncHandler(async (req: ProtectedRequest, res) => {
  const userId = req.user._id
  const insightId = new mongoose.Types.ObjectId(req.params.id)
  const isProcessed = await userInsightRepo.findByInsight(insightId, userId)
  const rawInsight = await insightsRepo.findById(insightId)
  const topicId = new mongoose.Types.ObjectId(rawInsight?.topic)
  if (!isProcessed) {
    try {
      const createdInsight = await userInsightRepo.create({
        userId: userId,
        insightId: insightId,
        isRead: true,
        topicId: topicId
      } as unknown as UserInsightProgress)
      
      await updateProgress(
        userId,
        topicId,
        true
      )
      createContentAction(req.user._id, insightId, 'insight','complete','Insight tracked for the user',true)
      new SuccessResponse("Insight tracked for the user", createdInsight).send(
        res
      )
    } catch (error:any) {
      createContentAction(req.user._id, insightId, 'insight','complete',error.message,false)
      handleErrorResponse(error, res)
    }
  } else {
    try {
      const flag = isProcessed.isRead
      isProcessed.isRead = !isProcessed.isRead
      await userInsightRepo.update(isProcessed._id, isProcessed)
      await updateProgress(
        userId,
        topicId,
        isProcessed.isRead
      )

      if (flag)
      createContentAction(req.user._id, insightId, 'insight','uncomplete','isRead status changed',true)
      else  createContentAction(req.user._id, insightId, 'insight','complete','isRead status changed',true)

      new SuccessResponse(`isRead status changed`, isProcessed).send(res)
    } catch (error:any) {
      createContentAction(req.user._id, insightId, 'insight','uncomplete',error.message,false)
      handleErrorResponse(error, res)
    }
  }
})
