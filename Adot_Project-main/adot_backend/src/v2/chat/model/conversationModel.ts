import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Conversation'
export const COLLECTION_NAME = 'conversations'

export interface ConversationParticipant {
    user: Types.ObjectId;
    role: 'User' | 'Doctors';
    unreadCount?: number;
}

export interface Conversation {
    participants: ConversationParticipant[]
    _id?: Types.ObjectId
}

export const ConversationSchema = new Schema<Conversation>({
    participants: [{
        user: {
            type: Schema.Types.ObjectId,
            refPath: 'participants.role',
            required: true,
        },
        role: {
            type: String,
            enum: ['User', 'Doctors'],
            required: true,
        },
        unreadCount: {
            type: Number,
            default: 0,
        },
    }]
},
    {
        timestamps: {
            createdAt: 'createdAt',
            updatedAt: 'updatedAt'
        }

    })

export const ConversationModel = model<Conversation>(
    DOCUMENT_NAME,
    ConversationSchema,
    COLLECTION_NAME
)
