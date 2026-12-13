import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'ContentAction'
export const COLLECTION_NAME = 'contentaction'

export default interface ContentAction {
  _id: Types.ObjectId;
  userId:Types.ObjectId;
  documentId:Types.ObjectId;
  documentName:string;
  action:string;
  payload:string;
  isSuccess:boolean;
  createdAt: Date;
  updatedAt: Date;
}

const schema = new Schema<ContentAction>(
  {
    userId: {
      type: Schema.Types.ObjectId,
      required: true,
      referance:'User'
    },
    documentId:{
      type:Schema.Types.ObjectId,
      required:true,
    },
    documentName:{
      type:Schema.Types.String,
      required:true,
      enum:['insight','topic','category']
    },
    action:{
      type:Schema.Types.String,
      enum:['read', 'save', 'unsave', 'complete','uncomplete'],
      required:true
    },
    payload:{
      type:Schema.Types.String,
      required:true
    },
    isSuccess:{
      type:Schema.Types.Boolean,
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
)

schema.index({ _id: 1, isActive: 1 })
schema.index({ createdAt: 1 })

export const ContentActionModel = model<ContentAction>(DOCUMENT_NAME, schema, COLLECTION_NAME)
