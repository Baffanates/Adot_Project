import { ProtectedRequest } from "app-request"
import { ObjectId } from "mongodb"
import { BadRequestError, NotFoundError } from "../../../core/ApiError"
import { SuccessResponse } from "../../../core/ApiResponse"
import asyncHandler from "../../../helpers/asyncHandler"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import doctorPatientRepo from "../repositories/doctorPatientRepo"
import conversationRepo from "../../chat/repository/conversationRepository"
import { Types } from "mongoose"
import { ConversationParticipant } from "../../chat/model/conversationModel"

export const updateRequestStatus = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const userId = req.user._id
        const { id } = req.params
        const objectId = new ObjectId(id)

        const document = await doctorPatientRepo.findById(objectId)
        if (!document) throw new BadRequestError('Document could not be found')
        if (userId.equals(document.requestStatus)) throw new BadRequestError('You are not allowed to update this data')
        if (document.requestStatus) document.requestStatus = false
        else {
            document.requestStatus = true
            const participant1Id = new Types.ObjectId(document.doctor)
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

            if (!existingConversation) {
                const participants: ConversationParticipant[] = [
                    { user: participant1Id, role: participant1Type },
                    { user: participant2Id, role: participant2Type },
                ]

                await conversationRepo.createConversation(participants)

            }

        }
        const updatedInfo = await doctorPatientRepo.updateRequestStatus(document, objectId)
        new SuccessResponse('Request status updated successfully', { updatedInfo }).send(res)
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }
})
export const getAllMyDoctors = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const userId = req.user._id
        const doctors = await doctorPatientRepo.findMyDoctors(userId)
        new SuccessResponse('Your doctors', { doctors }).send(res)
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }
})

export const getAllMyDoctorById = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const userId = req.user._id
        const { id } = req.params
        const doctorId = new ObjectId(id)
        const doctors = await doctorPatientRepo.findMyDoctorById(userId, doctorId)
        new SuccessResponse('Your doctors', { doctors }).send(res)
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }
})