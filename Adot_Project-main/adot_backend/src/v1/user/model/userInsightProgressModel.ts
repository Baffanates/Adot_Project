import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'UserInsightProgress'
export const COLLECTION_NAME = 'userInsightProgress'

export default interface UserInsightProgress {
  _id: Types.ObjectId;
  userId: Types.ObjectId;
  insightId: Types.ObjectId;
  topicId: Types.ObjectId
  isRead: boolean;
}

const schema = new Schema<UserInsightProgress>(
  {
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    insightId: {
      type: Schema.Types.ObjectId,
      ref: 'Insight',
      required: true,
    },
    topicId: {
      type: Schema.Types.ObjectId,
      ref: 'Insight',
      required: true,
    },
    isRead: {
      type: Schema.Types.Boolean,
      required: true,
    },
  },
  {
    versionKey: false,
  }
)

export const UserInsightProgressModel = model<UserInsightProgress>(DOCUMENT_NAME, schema, COLLECTION_NAME)
