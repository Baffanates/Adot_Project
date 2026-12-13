import Feedback, { FeedbackModel } from '../model/feedbackModel'

async function create(feedback: Feedback): Promise<Feedback> {
  const createdFeedback = await FeedbackModel.create(feedback)
  return createdFeedback.toObject()
}

async function findAll(): Promise<Feedback[]> {
  return FeedbackModel.find().lean().exec()
}

export default {
  create,
  findAll,

}
