// contractionTimerModel.ts

import { model, Schema, Types, Document } from 'mongoose'

export interface ContractionTimer {
    startTime: Date;
    endTime: Date;
}

export interface Session {
    startTime: Date;
    endTime: Date;
    contractions: ContractionTimer[];
    totalContractions: number;
    averageDuration: number;
    averageFrequency:number;
}

export interface CT extends Document {
    userId: Types.ObjectId;
    sessions: Session[];
}

const contractionTimerSchema = new Schema<ContractionTimer>(
    {
        startTime: {
            type: Schema.Types.Date,
            required: true,
        },
        endTime: {
            type: Schema.Types.Date,
            required: true,
        },
    },
    { _id: false }
)

const sessionSchema = new Schema<Session>(
    {
        startTime: {
            type: Schema.Types.Date,
            required: true,
        },
        endTime: {
            type: Schema.Types.Date,
            required: true,
        },
        contractions: [contractionTimerSchema],
        totalContractions: {
            type: Schema.Types.Number,
            default: 0,
        },
        averageDuration: {
            type: Schema.Types.Number,
            default: 0,
        },
        averageFrequency: {
            type: Schema.Types.Number,
            default: 0,
        },
    },
    { _id: false }
)

const schema = new Schema<CT>(
    {
        userId: {
            type: Schema.Types.ObjectId,
            ref: 'User',
            required: true,
        },
        sessions: [sessionSchema],
    },
    { versionKey: false }
)

export const CtModel = model<CT>('CT', schema)