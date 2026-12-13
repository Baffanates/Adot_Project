import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Session'
export const COLLECTION_NAME = 'sessions'

export default interface Session {
  _id: Types.ObjectId;
  userId: string
  accessToken:string;
  refreshToken:string;
  createdAt: Date;
  updatedAt: Date;
}

const schema = new Schema<Session>(
  {
    userId: {
        type: Schema.Types.String,
        required: true,
      },
    accessToken: {
      type: Schema.Types.String,
      required: true,
    },
    refreshToken:{
        type: Schema.Types.String,
        required: true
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
schema.index({ useId: 1 })


export const SessionModel = model<Session>(DOCUMENT_NAME, schema, COLLECTION_NAME)