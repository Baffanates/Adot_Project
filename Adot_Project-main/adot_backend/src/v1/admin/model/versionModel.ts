import { model, Schema} from 'mongoose'

export const DOCUMENT_NAME = 'Version'
export const COLLECTION_NAME = 'versions'

export default interface Version {
  versionNumber:number;
  isActive:boolean,
  createdAt: Date;
  updatedAt: Date;
}

const schema = new Schema<Version>(
  {
    versionNumber: {
      type: Schema.Types.Number,
      required: true,
      unique:true
    },
    isActive:{
        type:Schema.Types.Boolean,
        required:true,
        default:true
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

export const VersionModel = model<Version>(DOCUMENT_NAME, schema, COLLECTION_NAME)
