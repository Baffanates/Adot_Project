import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Sample'
export const COLLECTION_NAME = 'samples'

export default interface Sample {
  _id: Types.ObjectId;
  title: string;
  desc: string;
}

const schema = new Schema<Sample>(
  {
    title: {
      type: Schema.Types.String,
      maxlength: 50,
      required: true,
    },
    desc: {
      type: Schema.Types.String,
      maxlength: 50,
      required: true,
    }
  },
  {
    versionKey: false,
  },
)

schema.index({ _id: 1, status: 1 })
schema.index({ status: 1 })

export const SampleModel = model<Sample>(DOCUMENT_NAME, schema, COLLECTION_NAME)