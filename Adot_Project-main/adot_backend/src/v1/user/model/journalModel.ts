import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Journal'
export const COLLECTION_NAME = 'journals'

export default interface Journal {
  _id: Types.ObjectId;
  title: string;
  content: string;
  voice:string;
  imageArray:string[];
  voiceUrl:string
  imageUrl:string
  userId:Types.ObjectId;
  createdAt:Date
  updatedAt:Date
}

const schema = new Schema<Journal>(
  {
    title: {
      type: Schema.Types.String,
      required: false,
    },
    content: {
      type: Schema.Types.String,
      required: false,
    },
    voice:{
      type:Schema.Types.String,
      required:false
    },
    imageArray:{
      type:[Schema.Types.String],
      required:false,
      default:[]
    },
    voiceUrl:{
      type: Schema.Types.String,
      required:false
    },
    imageUrl:{
      type:Schema.Types.String,
      required:false
    },
    userId:{
      type:Schema.Types.ObjectId,
      required:true
    },
    createdAt:{
      type:Schema.Types.Date,
      required:false,
      default:Date.now()
    },
    updatedAt:{
      type:Schema.Types.Date,
      required:false,
      default:Date.now()
    }
  },
  {
    versionKey: false,
  },
)

schema.index({ _id: 1, status: 1 })
schema.index({ status: 1 })
schema.index({ title: "text", content: "text" })


export const JournalModel = model<Journal>(DOCUMENT_NAME, schema, COLLECTION_NAME)