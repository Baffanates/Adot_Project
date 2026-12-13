import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Message'
export const COLLECTION_NAME = 'messages'

export interface Message {
    sender: Types.ObjectId;
    receiver: Types.ObjectId;
    senderType: string;
    receiverType: string;
    conversation: Types.ObjectId
    content: string;
    createdAt?: Date;
    updatedAt?: Date;
}

export const MessageSchema = new Schema<Message>({
    sender: {
        type: Schema.Types.ObjectId,
        refPath: 'senderType',
        required: true,
    },
    receiver: {
        type: Schema.Types.ObjectId,
        refPath: 'receiverType',
        required: true,
    },
    senderType: {
        type: String,
        enum: ['User', 'Doctors'],
        required: true,
    },
    receiverType: {
        type: String,
        enum: ['User', 'Doctors'],
        required: true,
    },
    conversation: {
        type: Schema.Types.ObjectId,
        ref: 'Conversation',
        required: true,
    },
    content: {
        type: String,
        required: true,
    },
},
    {
        timestamps: {
            createdAt: 'createdAt',
            updatedAt: 'updatedAt'
        }

    })

export const messageModel = model<Message>(DOCUMENT_NAME, MessageSchema, COLLECTION_NAME)