//implement controllers for adding a message
import { ProtectedRequest } from 'app-request'
import { Types } from 'mongoose'
import { NotFoundError } from '../../../core/ApiError'
import { SuccessResponse } from '../../../core/ApiResponse'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { Message } from '../../chat/model/messageModel'
import conversationRepo from '../repository/conversationRepository'
import messageRepo from '../repository/messageRepository'
import { getReceiverSocketId, io } from '../../utils/socket'
import { sendPushNotification } from '../../../helpers/notificationService'
import userRepo from '../../../v1/user/repository/userRepo'
import doctorAuthRepo from '../../doctor/repositories/doctorAuthRepo'
export const addMessage = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const conversationId = new Types.ObjectId(req.params.id)
        const senderId = new Types.ObjectId(req.user._id)
        const participant1 = new Types.ObjectId(req.query.p1 as string)
        const receiverId = participant1

        const senderType = await conversationRepo.identifyUserType(senderId)
        if (!senderType) {
            throw new NotFoundError('User not found')
        }
        const receiverType = await conversationRepo.identifyUserType(receiverId)
        if (!receiverType) {
            throw new NotFoundError('User not found')
        }

        const existingConversation = await conversationRepo.findConversationByParticipants(
            senderId,
            receiverId,
            senderType,
            receiverType
        )
        if (!existingConversation) {
            throw new NotFoundError('Conversation not started between these individuals or this is the wrong chat')
        }

        if (!req.body.content) {
            throw new NotFoundError('Content is required')
        }

        const message: Message = {
            sender: senderId,
            receiver: receiverId,
            senderType: senderType,
            receiverType: receiverType,
            conversation: conversationId,
            content: req.body.content,
        }

        const createdMessage = await messageRepo.create(message)

        const receiverSocketIds = getReceiverSocketId(String(receiverId))
        if (receiverSocketIds) {
            receiverSocketIds.forEach(socketId => {
                io.to(socketId).emit('message', message)
            })
        }
        const receiverUnreadCount = existingConversation.participants.find(participant =>
            participant.user.equals(receiverId)
        )?.unreadCount || 0

        await conversationRepo.updateUnreadCount(
            existingConversation._id!,
            receiverId,
            receiverUnreadCount + 1
        )
        let senderInfo = null
        let senderName = ''
        if (senderType === 'User'){
            senderInfo = await userRepo.findById(senderId)
            senderName = `${senderInfo?.firstName} has sent you a message`
        }else{
            senderInfo = await doctorAuthRepo.findById(senderId)
            senderName = `Dr. ${senderInfo?.firstName} has sent you a message`
        }
        let recieverInfo = null
        if (receiverType === 'User'){
            recieverInfo = await userRepo.findById(receiverId)
        }else{
            recieverInfo = await doctorAuthRepo.findById(receiverId)
        }
        const title = senderName
        const body = req.body.content
        if (recieverInfo?.deviceToken) {
            sendPushNotification(recieverInfo?.deviceToken, title, body)
        }
        new SuccessResponse('Message created successfully', createdMessage).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})
