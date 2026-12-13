import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'ToolUsers'
export const COLLECTION_NAME = 'toolusers'

export default interface ToolUsers {
  _id?: Types.ObjectId;
  userId: Types.ObjectId
  action:string;
  toolName:string;
  createdAt: Date;
  updatedAt: Date;
}
const schema = new Schema<ToolUsers>(
  {
    userId: {
        type: Schema.Types.ObjectId,
        ref:'User',
        required: true,
      },
    action:{
        type:Schema.Types.String,
        enum: ['Create', 'Read'],
        required:true
    }, 
    toolName:{
        type:Schema.Types.String,
        enum: ['Kick Counter', 'Contraction Timer', 'Journal','Chat', 'Blood Preasure', 'Blood Sugar', 'Weight'],
        required:true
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
)

export const ToolUsersModel = model<ToolUsers>(DOCUMENT_NAME, schema, COLLECTION_NAME)