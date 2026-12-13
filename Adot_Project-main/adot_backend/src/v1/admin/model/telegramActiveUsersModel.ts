import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'TelegramActiveUsers'
export const COLLECTION_NAME = 'telegramactiveusers'

export default interface TelegramActiveUsers {
  userId:[Types.ObjectId]
  requestFrom:string
  createdAt: Date
  updatedAt: Date
}

const schema = new Schema<TelegramActiveUsers>(
  {
    userId: {
      type: [Schema.Types.ObjectId],
      required: true,
      referance:'User'
    },
    requestFrom:{
        type:Schema.Types.String,
        required:true,
        default:'telegram'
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

export const TelegramActiveUserModel = model<TelegramActiveUsers>(DOCUMENT_NAME, schema, COLLECTION_NAME)
