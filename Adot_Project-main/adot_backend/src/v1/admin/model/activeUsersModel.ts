import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'ActiveUsers'
export const COLLECTION_NAME = 'activeusers'

export default interface ActiveUser {
  userId:[Types.ObjectId];
  createdAt: Date;
  updatedAt: Date;
}

const schema = new Schema<ActiveUser>(
  {
    userId: {
      type: [Schema.Types.ObjectId],
      required: true,
      referance:'User'
    },
    createdAt: {
      type: Schema.Types.Date,
      required: true,
      default: Date.now(),
    },
    updatedAt: {
      type: Schema.Types.Date,
      required: true,
      default: Date.now(),
    },
  },
)

schema.index({ _id: 1, isActive: 1 })
schema.index({ createdAt: 1 })

export const ActiveUserModel = model<ActiveUser>(DOCUMENT_NAME, schema, COLLECTION_NAME)
