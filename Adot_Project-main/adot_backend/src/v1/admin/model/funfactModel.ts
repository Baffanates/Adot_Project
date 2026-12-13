import { model, Schema, Document } from 'mongoose'

export const DOCUMENT_NAME = 'FunFact'
export const COLLECTION_NAME = 'funFacts'

interface LanguageText {
    [languageCode: string]: string;
}

export default interface FunFact extends Document {
    category: LanguageText;
    trimester: number;
    day: number;
    text: LanguageText;
    createdAt?: Date;
    updatedAt?: Date;
}

const schema = new Schema<FunFact>(
    {
        category: {
            type: Schema.Types.Mixed,
            required: true,
        },
        trimester: {
            type: Schema.Types.Number,
            required: true,
        },
        day: {
            type: Schema.Types.Number,
            required: true,
        },
        text: {
            type: Schema.Types.Mixed,
            required: true,
        },
        createdAt: {
            type: Schema.Types.Date,
            required: false,
            default: Date.now(),
        },
        updatedAt: {
            type: Schema.Types.Date,
            required: false,
            default: Date.now(),
        },
    },
    {
        versionKey: false,
    },
)

schema.index({ category: 1, trimester: 1, day: 1 })

export const FunFactModel = model<FunFact>(DOCUMENT_NAME, schema, COLLECTION_NAME)
