import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Sugar'
export const COLLECTION_NAME = 'sugars'

export default interface Sugar {
  _id: Types.ObjectId;
  userId: Types.ObjectId
  unit:string;
  value: number;
  flag:string;
  createdAt: Date;
  updatedAt: Date;
  min: number;
  max: number;
}

const schema = new Schema<Sugar>(
  {
    userId: {
        type: Schema.Types.ObjectId,
        maxlength: 15,
        ref:'User',
        required: true,
      },
    unit: {
      type: Schema.Types.String,
      maxlength: 15,
      required: true,
      default:'mg/dL',
    },
    value: {
      type: Schema.Types.Number,
      required: true,
    },
    flag:{
        type: Schema.Types.String,
        enum:['Normal', 'High', 'Low'],
        required: false
    },
    min: {
      type: Schema.Types.Number,
      required: false,
    },
    max: {
      type: Schema.Types.Number,
      required: false,
    },
    createdAt:{
        type: Schema.Types.Date,
        required:false,
        default:Date.now()
    },
    updatedAt:{
        type:Schema.Types.Date,
        required: false,
        default:Date.now()
    }

  },
  {
    versionKey: false,
  },
)

schema.index({ _id: 1, status: 1 })
schema.index({ status: 1 })

export const SugarModel = model<Sugar>(DOCUMENT_NAME, schema, COLLECTION_NAME)