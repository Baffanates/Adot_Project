// fcmTokenModel.ts
import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'FCMToken'
export const COLLECTION_NAME = 'fcmTokens'

export default interface FCMToken {
  _id: Types.ObjectId;
  userId: Types.ObjectId;
  token: string;
}

const schema = new Schema<FCMToken>(
  {
    userId: {
      type: Schema.Types.ObjectId,
      required: true,
      ref: 'User',
    },
    token: {
      type: Schema.Types.String,
      required: true,
    },
  },
  {
    versionKey: false,
  },
)

export const FCMTokenModel = model<FCMToken>(DOCUMENT_NAME, schema, COLLECTION_NAME)
