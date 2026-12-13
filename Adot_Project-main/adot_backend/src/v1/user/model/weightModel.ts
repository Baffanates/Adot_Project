import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Weight'
export const COLLECTION_NAME = 'weights'

export default interface Weight {
  _id: Types.ObjectId;
  userId: Types.ObjectId
  unit:string;
  value_kg: number;
  value_lb: number;
  flag:string;
  min: number;
  max: number;
  trimester: number;
  createdAt: Date;
  updatedAt: Date;
}

const schema = new Schema<Weight>(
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
    },
    value_kg: {
      type: Schema.Types.Number,
      required: true,
    },
    value_lb: {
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
    trimester: {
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

export const WeightModel = model<Weight>(DOCUMENT_NAME, schema, COLLECTION_NAME)