import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'UserLogging'
export const COLLECTION_NAME = 'userlogging'

export default interface UserLogging {
  _id?: Types.ObjectId
  userId: Types.ObjectId
  action:string
  featureName:string
  isSuccess:boolean
  payload:string
  responseMessage:string
  createdAt: Date
  updatedAt: Date
}
const schema = new Schema<UserLogging>(
  {
    userId: {
        type: Schema.Types.ObjectId,
        ref:'User',
        required: true,
      },
    action:{
        type:Schema.Types.String,
        required:true
    }, 
    featureName:{
        type:Schema.Types.String,
        enum: ['Kick Counter', 'Contraction Timer', 'Journal','Chat', 'Blood Preasure', 'Blood Sugar', 'Weight','Login','Quiz','Did you know','Feedback','Insight','Appointment','Medication','Profile','Logout'],
        required:true
    }, 
    isSuccess:{
        type:Schema.Types.Boolean,
        required:true
    },
    responseMessage:{
        type:Schema.Types.String,
        required:true
    },
    payload:{
      type:Schema.Types.String,
      required:false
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

export const UserLoggingModel = model<UserLogging>(DOCUMENT_NAME, schema, COLLECTION_NAME)