import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'KickCount'
export const COLLECTION_NAME = 'kickcounts'

export default interface KickCount {
  _id: Types.ObjectId;
  count: number;
  date: Date;
  userId:Types.ObjectId;
  createdAt?: Date;
  updatedAt?:Date
}

const schema = new Schema<KickCount>(
  {
    count: {
      type: Schema.Types.Number,
      maxlength: 50,
      required: true,
    },
    date:{
      type:Schema.Types.Date,
      required:false,
      default:Date.now()
    },
    userId:{
      type:Schema.Types.ObjectId,
      required:true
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

export const KickCountModel = model<KickCount>(DOCUMENT_NAME, schema, COLLECTION_NAME)