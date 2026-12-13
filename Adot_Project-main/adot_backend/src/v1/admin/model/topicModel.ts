import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Topic'
export const COLLECTION_NAME = 'topics'

export interface LanguageVersion {
  language: string;
  title: string;
  description: string;
}

export default interface Topic {
  _id: Types.ObjectId;
  thumbnailImage: string;
  versions: LanguageVersion[];
  category: Types.ObjectId;
  rank: number;
  archived: boolean;
  createdAt?: Date;
  updatedAt?: Date;
}

const schema = new Schema<Topic>(
  {
    thumbnailImage: {
      type: Schema.Types.String,
      required: true,
    },
    versions: [
      {
        language: {
          type: Schema.Types.String,
          required: true,
          default: 'English',
        },
        title: {
          type: Schema.Types.String,
          required: true,
        },
        description: {
          type: Schema.Types.String,
          required: true,
        },
      },
    ],
    category: {
      type: Schema.Types.ObjectId,
      ref: 'Category',
      required: true,
    },
    rank: {
      type: Schema.Types.Number,
      required: true,
      default: Number.MAX_VALUE,
    },
    archived: {
      type: Schema.Types.Boolean,
      required: false,
      default:false
    },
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

export const TopicModel = model<Topic>(DOCUMENT_NAME, schema, COLLECTION_NAME)
