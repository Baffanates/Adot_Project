//give me a controller that use the create conversation function from the conversation repo to create a conversation
import { ProtectedRequest } from 'app-request'
import { Types } from 'mongoose'
import { NotFoundError } from '../../../core/ApiError'
import { SuccessResponse } from '../../../core/ApiResponse'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { ConversationParticipant } from '../model/conversationModel'
import conversationRepo from '../repository/conversationRepository'
import messageRepo from '../repository/messageRepository'
import userRepo from '../../../v1/user/repository/userRepo'
import doctorAuthRepo from '../../../v2/doctor/repositories/doctorAuthRepo'

export const createConversation = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const participant1Id = new Types.ObjectId(req.params.id)
        const participant2Id = new Types.ObjectId(req.user._id)

        const participant1Type = await conversationRepo.identifyUserType(participant1Id)
        const participant2Type = await conversationRepo.identifyUserType(participant2Id)

        if (!participant1Type) {
            throw new NotFoundError('Couldnt find one of the conversation participant')
        }

        if (!participant2Type) {
            throw new NotFoundError('Couldnt find one of the conversation participant')

        }
        const existingConversation = await conversationRepo.findConversationByParticipants(
            participant1Id,
            participant2Id,
            participant1Type,
            participant2Type
        )

        if (existingConversation) {
            new SuccessResponse('Conversation already exists', existingConversation).send(res)
            return
        }

        const participants: ConversationParticipant[] = [
            { user: participant1Id, role: participant1Type },
            { user: participant2Id, role: participant2Type },
        ]

        const createdConversation = await conversationRepo.createConversation(participants)

        new SuccessResponse('Conversation created successfully', createdConversation).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})

const sortParticipants = (participants: ConversationParticipant[], currentUserId: Types.ObjectId) => {
    return participants.sort((a) => (String(a.user._id) === String(currentUserId) ? 1 : -1))
}

export const getAllConversation = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const currentUserId = new Types.ObjectId(req.user._id)
        const keyword = req.query.keyword as string

        const userType = await conversationRepo.identifyUserType(currentUserId)
        if (!userType) {
            throw new NotFoundError('User not found')
        }
        const conversations = await conversationRepo.findConversations(currentUserId, userType, keyword)
        if (!conversations) {
            new SuccessResponse("Conversations found", conversations).send(res)
        }

        const conversationsWithMessages = await Promise.all(conversations.map(async (conversation) => {
            const message = await messageRepo.findLastMessage(conversation._id)
            const sortedParticipants = sortParticipants(conversation.participants, currentUserId)

            return {
                ...conversation,
                participants: sortedParticipants,
                latestMessage: message ? { content: message.content, updatedAt: message.updatedAt } : null,
            }
        }))
        conversationsWithMessages.sort((a, b) => {
            const dateA = a.latestMessage ? a.latestMessage.updatedAt : new Date(0)
            const dateB = b.latestMessage ? b.latestMessage.updatedAt : new Date(0)
            if (!dateA && !dateB) {
                return 0
            } else if (!dateA) {
                return 1
            } else if (!dateB) {
                return -1
            } else {
                return dateB.getTime() - dateA.getTime()
            }
        })
        new SuccessResponse("Conversations found", conversationsWithMessages).send(res)

    } catch (error) {
        handleErrorResponse(error, res)
    }
})

export const getConversationMessages = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const conversationId = new Types.ObjectId(req.params.id)
        const conversation = await conversationRepo.findById(conversationId)
        if (!conversation) {
            throw new NotFoundError('Conversation not found')
        }
        const pageNumber = parseInt(req.query.pageNumber as string)
        const limit = parseInt(req.query.limit as string)
        const messages = await messageRepo.findAllGrouped(conversationId, pageNumber, limit)
        const userId = new Types.ObjectId(req.user._id)

        await conversationRepo.updateUnreadCount(conversationId, userId, 0)        
        new SuccessResponse('Messages found', messages).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})

export const getUserConversationMessages = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const currentUserId = new Types.ObjectId(req.user._id)
        const currentUserType = await conversationRepo.identifyUserType(currentUserId)
        if(!currentUserType){
            throw new NotFoundError('Current User Not Found')
        }

        if(currentUserType === 'User'){
            const userInfo = await userRepo.findById(currentUserId)
            if (!userInfo?.addedBy){
                throw new NotFoundError('It seems like you do not have a doctor onboarded yet')
            }
            else{
                const participant2Id = new Types.ObjectId(userInfo.addedBy)
                const participant2Type = await conversationRepo.identifyUserType(participant2Id)
                if (!participant2Type) {
                    throw new NotFoundError('We could not find one of the your doctors information details')
                }

                const existingConversation = await conversationRepo.findConversationByParticipants(
                    currentUserId,
                    participant2Id,
                    currentUserType,
                    participant2Type
                )
                if (!existingConversation) {
                    throw new NotFoundError('It seems like a conversation has not started yet. Accept your doctors invitation to start a conversation to do so')
                }
                else {
                    const conversationId = new Types.ObjectId(existingConversation._id)
                    const conversation = await conversationRepo.findById(conversationId)
                    if (!conversation) {
                        throw new NotFoundError('Conversation not found')
                    }
                    const pageNumber = parseInt(req.query.pageNumber as string)
                    const limit = parseInt(req.query.limit as string)

                    const messages = await messageRepo.findAllGrouped(conversationId, pageNumber, limit)
                    const userId = new Types.ObjectId(req.user._id)
                    const doctorInfo = await doctorAuthRepo.findById(participant2Id)
                    type DoctorDetails = {
                        firstName: string | null;
                        lastName: string | null;
                        phoneNumber: string | null;
                        profileImage: string | null;
                        _id: Types.ObjectId | null
                        conversationId: Types.ObjectId | null
                    }

                    let doctorDetails: DoctorDetails = {
                        firstName: null,
                        lastName: null,
                        phoneNumber: null,
                        profileImage: null,
                        _id: null,
                        conversationId: null
                    }
                    
                    if (doctorInfo){
                        const { firstName = null, lastName = null, phoneNumber = null, profileImage = null, _id } = doctorInfo
                        doctorDetails = { firstName, lastName, phoneNumber, profileImage , _id, conversationId: conversationId }
                    }

                    await conversationRepo.updateUnreadCount(conversationId, userId, 0)
                    const combineInfo = {
                        messages,
                        doctor: doctorDetails
                    }
                    new SuccessResponse('Messages found', combineInfo).send(res)
                }

            }


        }




    } catch (error) {
        handleErrorResponse(error, res)
    }
})





