import { model, Schema } from 'mongoose'

export const DOCUMENT_NAME = 'References'
export const COLLECTION_NAME = 'references'

export interface IReferences {
    title: string
    description:string
    document:string
    thumbnailImage:string
    createdAt?: Date
    updatedAt?: Date
   
}

const referenceSchema = new Schema<IReferences>(
    {
        title: {
            type: Schema.Types.String,
            required: true,
        },
        description: {
            type: Schema.Types.String,
            required: true,
        },
        document: {
            type: Schema.Types.String,
            required: true,
        },
        thumbnailImage: {
            type: Schema.Types.String,
            required: true,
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
    }
  
)
export const ReferenceModel = model<IReferences>(
    DOCUMENT_NAME,
    referenceSchema,
    COLLECTION_NAME,
)
