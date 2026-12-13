import { Types } from 'mongoose'
import { UserModel } from '../../../v1/user/model/userModel'
import { DoctorModel } from '../../doctor/models/doctorModel'
import { Conversation, ConversationModel, ConversationParticipant } from '../model/conversationModel'



async function createConversation(participants: ConversationParticipant[]): Promise<Conversation> {
    const conversation = await ConversationModel.create({ participants })
    return conversation.toObject()
}

async function findConversationByParticipants(
    participant1: Types.ObjectId,
    participant2: Types.ObjectId,
    p1Type: string,
    p2Type: string,
): Promise<Conversation | null> {
    return ConversationModel.findOne({
        participants: {
            $all: [
                {$elemMatch: { user: participant1, role: p1Type }},
                {$elemMatch: { user: participant2, role: p2Type }},
            ],
        },
    })
        .lean()
        .exec()
}

async function findConversations(
    userId: Types.ObjectId,
    role: string,
    keyword: string
): Promise<Conversation[]> {
    const filter: any = {
        'participants.user': userId,
        'participants.role': role,
    }
    
        const conversations = await ConversationModel.find(filter)
            .populate('participants.user', '_id firstName lastName profileImage')
            .lean()
            .exec()

    if (keyword && conversations.length > 0) {
        const filteredConversations = conversations.filter((conversation:any) =>
            conversation.participants.some((participant:any) =>
                participant.user.firstName.toLowerCase().includes(keyword.toLowerCase()) ||
                participant.user.lastName.toLowerCase().includes(keyword.toLowerCase())
            )
        )
        return filteredConversations
    }

        return conversations
    }



async function identifyUserType(userId: Types.ObjectId): Promise<'Doctors' | 'User' | null> {
    const userExistsInDoctor = await DoctorModel.exists({ _id: userId })
    if (userExistsInDoctor) {
        return 'Doctors'
    }

    const userExistsInUser = await UserModel.exists({ _id: userId })
    if (userExistsInUser) {
        return 'User'
    }

    return null
}


async function findById(id: Types.ObjectId): Promise<Conversation | null> {
    return ConversationModel.findById(id).lean().exec()
}

async function updateUnreadCount(
        conversationId: Types.ObjectId,
        participantId: Types.ObjectId,
        unreadCount: number
    ): Promise < void> {
        await ConversationModel.updateOne(
            {
                _id: conversationId,
                'participants.user': participantId
            },
            {
                $set: {
                    'participants.$.unreadCount': unreadCount
                }
            }
        ).exec()
    }

export default {
    createConversation,
    findConversationByParticipants,
    findConversations,
    identifyUserType,
    findById,
    updateUnreadCount
}
