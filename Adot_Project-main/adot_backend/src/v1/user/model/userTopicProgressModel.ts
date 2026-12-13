import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'UserTopicProgress'
export const COLLECTION_NAME = 'userTopicProgress'

export default interface UserTopicProgress {
  _id: Types.ObjectId;
  userId: Types.ObjectId;
  topicId: Types.ObjectId;
  totalReadInsights: number;
  coveragePercentage: number;
}

const schema = new Schema<UserTopicProgress>(
  {
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    topicId: {
      type: Schema.Types.ObjectId,
      ref: 'Topic',
      required: true,
    },
    totalReadInsights: {
      type: Schema.Types.Number,
      required: true,
    },
    coveragePercentage: {
      type: Schema.Types.Number,
      required: true,
    },
  },
  {
    versionKey: false,
  }
)

export const UserTopicProgressModel = model<UserTopicProgress>(DOCUMENT_NAME, schema, COLLECTION_NAME)
