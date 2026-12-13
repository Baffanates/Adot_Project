import { model, Schema, Types } from 'mongoose'
export const DOCUMENT_NAME = 'Feedback'
export const COLLECTION_NAME = 'feedbacks'

export default interface Feedback {
  _id: Types.ObjectId;
  userId?: Types.ObjectId; // Optional for anonymous feedback
  feedback: string;
  rating: number;
  isAnonymous: boolean;
  createdAt: Date;
}

const schema = new Schema<Feedback>(
  {
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: false,
    },
    feedback: {
      type: Schema.Types.String,
      required: true,
    },
    rating: {
      type: Schema.Types.Number,
      required: false,
    },
    isAnonymous: {
      type: Schema.Types.Boolean,
      required: true,
      default: false,
    },
    createdAt: {
      type: Schema.Types.Date,
      required: true,
      default: Date.now(),
    },
  },
  {
    versionKey: false,
  },
)

export const FeedbackModel = model<Feedback>(DOCUMENT_NAME, schema, COLLECTION_NAME)
