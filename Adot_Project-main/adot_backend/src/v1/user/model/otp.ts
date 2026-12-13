import { model, Schema } from 'mongoose'
export const DOCUMENT_NAME = 'Otp'
export const COLLECTION_NAME = 'otps'


export default interface Otp {

  phoneNumber?: string;
  otpCode: string;
  email?:string
}

const schema = new Schema<Otp>(
  {
    phoneNumber: {
      type: Schema.Types.String,
      maxlength: 14,
      required: false,
      unique: true,
      sparse:true
    },
    otpCode: {
      type: Schema.Types.String,
      required: true,
      maxlength: 6
    },
    email: {
      type: Schema.Types.String,
      required: false,
      unique: true,
      sparse:true
    },
  },
  {
    versionKey: false,
    expireAfterSeconds: 3600
  },
)

schema.index({ _id: 1, status: 1 })
schema.index({ email: 1 })
schema.index({ status: 1 })

export const OtpModel = model<Otp>(DOCUMENT_NAME, schema, COLLECTION_NAME)