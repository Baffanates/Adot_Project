import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Contact'
export const COLLECTION_NAME = 'contacts'

export default interface Contact {
  _id: Types.ObjectId;
  phoneNumber: string;
  hospitalName: string;
  location:string;
}

const schema = new Schema<Contact>(
  {
    phoneNumber: {
      type: Schema.Types.String,
      maxlength: 50,
      required: true,
    },
    hospitalName: {
      type: Schema.Types.String,
      required: true,
    },
    location: {
        type: Schema.Types.String,
        required: true,
      }
  },
  {
    versionKey: false,
  },
)

schema.index({ _id: 1, status: 1 })
schema.index({ status: 1 })

export const ContactModel = model<Contact>(DOCUMENT_NAME, schema, COLLECTION_NAME)