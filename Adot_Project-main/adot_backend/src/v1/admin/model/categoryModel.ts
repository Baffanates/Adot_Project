import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Category'
export const COLLECTION_NAME = 'categories'

export interface LanguageVersion {
  language: string;
  title: string;
  desc: string;
}

export default interface Category {
  _id: Types.ObjectId;
  versions: LanguageVersion[];
  rank:number;
  archived: boolean;
  createdAt: Date;
  updatedAt: Date;
 
}

const schema = new Schema<Category>(
  {
    versions: [
      {
        language: {
          type: Schema.Types.String,
          required: true,
          default: 'English',
        },
        title: {
          type: Schema.Types.String,
          maxlength: 50,
          required: true,
        },
        desc: {
          type: Schema.Types.String,
          maxlength: 50,
          required: false,
        },
       
      },
    ],
    rank :{
      type: Schema.Types.Number,
      required:true
    },
    archived: {
      type: Schema.Types.Boolean,
      required: false,
      default:false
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
  {
    versionKey: false,
  },
)

export const CategoryModel = model<Category>(DOCUMENT_NAME, schema, COLLECTION_NAME)
