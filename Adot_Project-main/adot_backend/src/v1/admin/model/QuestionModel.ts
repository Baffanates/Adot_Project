import {model, Schema, Document, Types} from 'mongoose'

export const DOCUMENT_NAME = 'Question'
export const COLLECTON_NAME = 'questions'

interface LanguageText {
    [languageCode: string]: string;
}

export default interface Question extends Document {
    question: LanguageText;
    choices: {
        choiceA: LanguageText;
        choiceB: LanguageText;
        choiceC: LanguageText;
        choiceD: LanguageText;
    };
    explanation: LanguageText;
    explanationImage: string;
    answer: string;
    relatedCategory: Types.ObjectId;
    updatedAt?:Date
    createdAt?:Date
}

const questionSchema = new Schema<Question>({
    question: {
        type: Schema.Types.Mixed,
        required: true,
    },
    choices: {
        choiceA: {
            type: Schema.Types.Mixed,
            required: true,
        },
        choiceB: {
            type: Schema.Types.Mixed,
            required: true,
        },
        choiceC: {
            type: Schema.Types.Mixed,
            required: false,
        },
        choiceD: {
            type: Schema.Types.Mixed,
            required: false,
        },
    },
    explanation: {
        type: Schema.Types.Mixed,
        required: true,
    },
    explanationImage: {
        type: Schema.Types.String,
        required: true,
    },
    answer: {
        type: Schema.Types.String,
        required: true,
    },
    relatedCategory: {
        type: Schema.Types.ObjectId,
        ref: 'QuizCategory', 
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
})

export const QuestionModel = model<Question>(DOCUMENT_NAME, questionSchema, COLLECTON_NAME)