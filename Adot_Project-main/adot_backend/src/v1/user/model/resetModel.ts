import { model, Schema, Types } from 'mongoose'
export const DOCUMENT_NAME = 'Token'
export const COLLECTION_NAME = 'tokens'


export default interface Token {
  _id: Types.ObjectId;
  email: string;
  resetToken: string;  
  expirationTime: Date,
}

const schema = new Schema<Token>(
  {
    email: {
      type: Schema.Types.String,
      required: true,
      unique: true
    },
    resetToken: {
      type: Schema.Types.String,
      required: true,
    },
    expirationTime: {
        type: Schema.Types.Date,
        required: true
      }
  },
  {
    versionKey: false,
    expireAfterSeconds: 604800
  },
)

schema.index({ _id: 1, status: 1 })
schema.index({ email: 1 })
schema.index({ status: 1 })
schema.index({ "expirationTime": 1 }, { expireAfterSeconds: 0 })

export const TokenModel = model<Token>(DOCUMENT_NAME, schema, COLLECTION_NAME)