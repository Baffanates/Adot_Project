import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'AdditionalNotes'
export const COLLECTION_NAME = 'additionalNotes'

export interface IAdditionalNotes {
    note: string
    createdAt?: Date
    updatedAt?: Date
    doctor: Types.ObjectId
    title: string
    patient: Types.ObjectId
}

const additionalNotesSchema = new Schema<IAdditionalNotes>(
    {
        note: {
            type: Schema.Types.String,
            required: true,
        },
        doctor: {
            type: Schema.Types.ObjectId,
            ref: 'Doctors',
            required: true,
        },
        title: {
            type: Schema.Types.String,
            required: true,
        },
        patient: {
            type: Schema.Types.ObjectId,
            ref: 'User',
            required: true,
        },

    },
    {
        timestamps: {
            createdAt: 'createdAt',
            updatedAt: 'updatedAt',
        },
    },
)

export const AdditionalNotesModel = model<IAdditionalNotes>(
    DOCUMENT_NAME,
    additionalNotesSchema,
    COLLECTION_NAME,
)
