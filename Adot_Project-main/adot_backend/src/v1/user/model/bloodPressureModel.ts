import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'BP'
export const COLLECTION_NAME = 'bps'

export default interface BP {
  _id: Types.ObjectId;
  userId: Types.ObjectId
  unit:string;
  systolic : number;
  diastolic :number;
  flag:string;
  createdAt: Date;
  updatedAt: Date;
  sysmin: number;
  sysmax: number;
  diamin: number;
  diamax: number;
}

const schema = new Schema<BP>(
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
      default: 'mm/Hg',
    },
    systolic: {
      type: Schema.Types.Number,
      required: true,
    },
    diastolic:{
        type:Schema.Types.Number,
        required:true
    },
    flag:{
        type: Schema.Types.String,
        enum:['Normal', 'High', 'Low'],
        required: false
    },
    sysmin: {
      type: Schema.Types.Number,
      required: false,
      default: 0
    },
    sysmax: {
      type: Schema.Types.Number,
      required: false,
      default: 0
    },
    diamin: {
      type: Schema.Types.Number,
      required: false,
      default: 0
    },
    diamax: {
      type: Schema.Types.Number,
      required: false,
      default: 0
    },
    createdAt:{
        type: Schema.Types.Date,
        required:true,
        default:Date.now()
    },
    updatedAt:{
        type:Schema.Types.Date,
        required: true,
        default:Date.now()
    }

  },
  {
    versionKey: false,
  },
)

schema.index({ _id: 1, status: 1 })
schema.index({ status: 1 })

export const BpModel = model<BP>(DOCUMENT_NAME, schema, COLLECTION_NAME)