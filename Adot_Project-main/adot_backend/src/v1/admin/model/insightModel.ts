import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Insight'
export const COLLECTION_NAME = 'insights'

export interface LanguageVersion {
  language: string;
  title: string;
  content: string;
}

export default interface Insight {
  _id: Types.ObjectId;
  versions: LanguageVersion[];
  topic: Types.ObjectId;
  category: Types.ObjectId;
  archived: boolean;
  stage: number;
  thumbnailImage: string;
  reference: string[];
  reviewer: Types.ObjectId;
  rank: number;
  status: boolean;
  createdAt: Date;
  updatedAt: Date;
}

const schema = new Schema<Insight>(
  {
    versions: [
      {
        language: {
          type: Schema.Types.String,
          required: true,
          default: 'English',
        },
        title: {
          type: Schema.Types.String,
          maxlength: 50,
          required: true,
        },
        content: {
          type: Schema.Types.String,
          required: true,
        },
      },
    ],
    topic: {
      type: Schema.Types.ObjectId,
      ref: 'Topic',
      required: true,
    },
    category: {
      type: Schema.Types.ObjectId,
      ref: 'Category',
      required: true,
    },
    archived: {
      type: Schema.Types.Boolean,
      required: false,
      default:false
 
    },
    stage: {
      type: Schema.Types.Number,
      required: true,
    },
    thumbnailImage: {
      type: Schema.Types.String,
      required: true,
    },
    reference: {
      type: [Schema.Types.String],
      required: false,
    },
    reviewer: {
      type: Schema.Types.ObjectId,
      ref: 'User',
      required: true,
    },
    rank: {
      type: Schema.Types.Number,
      required: false,
      default: 1,
    },
    status: {
      type: Schema.Types.Boolean,
      required: false,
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
  {
    versionKey: false,
  },
)


schema.index({ _id: 1, status: 1 })
schema.index({ status: 1 })
schema.index({ topic: 1 })
schema.index({ category: 1 })
schema.index({ stage: 1 })


export const InsightModel = model<Insight>(DOCUMENT_NAME, schema, COLLECTION_NAME)
