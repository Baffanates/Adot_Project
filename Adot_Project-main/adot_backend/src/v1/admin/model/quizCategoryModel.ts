import { model, Schema, Document } from 'mongoose'

export const DOCUMENT_NAME = 'QuizCategory'
export const COLLECTION_NAME = 'QuizCategories'

export default interface QuizCategory extends Document {
    titles: {
        [language:string]:string
    }
    imageUrl: string
    createdAt?:Date
    updatedAt?:Date

}

const schema = new Schema<QuizCategory>(
    {
        titles: {
            type: Schema.Types.Mixed,
            required: true,
        },
        imageUrl: {
            type: Schema.Types.String,
            required: false,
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

export const QuizCategoryModel = model<QuizCategory>(DOCUMENT_NAME, schema, COLLECTION_NAME)