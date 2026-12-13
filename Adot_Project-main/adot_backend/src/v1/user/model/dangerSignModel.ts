import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Danger'
export const COLLECTION_NAME = 'dangers'

export interface Questions {
  question: string;
  answer: string;
}

export default interface Danger {
  _id: Types.ObjectId
  userId:Types.ObjectId
  questions: Questions[]
  createdAt:Date
  updatedAt:Date
}

const schema = new Schema<Danger>(
  {
    userId: {
      type: Schema.Types.ObjectId,
      required: true,
    },
    questions: [
      {
        question: {
          type: Schema.Types.String,
          required: true,
        },
        answer: {
          type: Schema.Types.String,
          required: true,
        },
      },
    ],
    createdAt: {
      type: Schema.Types.Date,
      required: true,
      select: true,
      default: Date.now(),
    },
    updatedAt: {
      type: Schema.Types.Date,
      required: true,
      select: true,
      default: Date.now(),
    },
  },
  {
    versionKey: false,
  },
)

export const DangerModel = model<Danger>(DOCUMENT_NAME, schema, COLLECTION_NAME)
