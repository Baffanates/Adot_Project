import { Request, Response } from 'express'
import { SuccessMsgResponse, SuccessResponse } from '../../../core/ApiResponse'
import { ProtectedRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import ctRepo from '../repository/contractionTimerRepo'
import mongoose, { Types } from 'mongoose' 
import {   CT, ContractionTimer, CtModel, Session } from '../model/contractionTimerModel'
import { BadRequestError, NotFoundError } from '../../../core/ApiError'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import toolUsersRepo from '../repository/toolUsersRepo'

export const createCt = asyncHandler(async (req: ProtectedRequest, res: Response) => {
    try {
        const userId = req.user._id
        const { startTime, endTime, contractions } = req.body

        const sessionStartTime = new Date(startTime)
        const sessionEndTime = new Date(endTime)

        const contractionsData: ContractionTimer[] = []
        for (const contractionData of contractions) {
            const start = new Date(contractionData.startTime)
            const end = new Date(contractionData.endTime)
            contractionsData.push({ startTime: start, endTime: end })
        }

        const totalContractions = contractionsData.length
        const averageDuration = totalContractions > 0 ? calculateAverageDuration(contractionsData) : 0
        const averageFrequency = totalContractions > 0 ? calculateAverageFrequency(contractionsData) : 0

        const session: Session = {
            startTime: sessionStartTime,
            endTime: sessionEndTime,
            contractions: contractionsData,
            totalContractions: totalContractions,
            averageDuration: averageDuration,
            averageFrequency:averageFrequency
        }

        const ctData: CT = new CtModel({
            userId: userId,
            sessions: [session],
        })

        const createdCt = await ctRepo.create(ctData)
        if (!createdCt) {
            throw new BadRequestError('Something went wrong')
        }

        const responseData = {
            userId: userId,
            ...session,
            _id: createdCt._id
        }

        const toolData = {
            userId: userId,
            action: 'Create',
            toolName: 'Contraction Timer',
            createdAt: new Date(),
            updatedAt: new Date(),
        }
        await toolUsersRepo.create(toolData)

        new SuccessResponse('Ct created successfully', responseData).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})
function calculateAverageFrequency(contractions: ContractionTimer[]): number {
    const totalContractions = contractions.length
    return totalContractions / 10
}

function calculateAverageDuration(contractions: ContractionTimer[]): number {
    let totalDuration = 0
    for (const contraction of contractions) {
        const startTime = contraction.startTime.getTime()
        const endTime = contraction.endTime.getTime()
        totalDuration += endTime - startTime
    }
    return totalDuration / contractions.length
}



export const getCtId = asyncHandler(async (req: Request, res: Response) => {
    try {
        const { id } = req.params
        const objectId = new mongoose.Types.ObjectId(id)
        const ct = await ctRepo.findById(objectId)

        if (!ct) {
            throw new BadRequestError('Ct not found')
        }

        const session = ct.sessions?.[0] ?? {} 

        const responseData = {
            _id: ct._id,
            userId: ct.userId,
            startTime: session.startTime || null,
            endTime: session.endTime || null,
            contractions: session.contractions || [],
            totalContractions: session.totalContractions || 0,
            averageDuration: session.averageDuration || 0
        }

        new SuccessResponse('Ct found', responseData).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})


export const getAllCt = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const userId = req.user._id
        const cts = await ctRepo.findAllByUser(userId)
        const toolData = { userId: req.user._id, action: 'Read', toolName: 'Contraction Timer', createdAt: new Date(), updatedAt: new Date() }
        await toolUsersRepo.create(toolData)

        const sessions: {
            startTime: Date;
            endTime: Date;
            contractions: ContractionTimer[];
            totalContractions: number;
            averageDuration: number;
            _id: any;
            userId: Types.ObjectId;
        }[] = []

        cts.forEach(ct => {
            sessions.push(...ct.sessions.map((session: any) => ({
                _id: ct._id,
                userId: ct.userId,
                ...session
            })))
        })

        new SuccessResponse('Ct found', sessions).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})



export const updateCt = asyncHandler(async (req: Request, res: Response) => {
    try {
        const { id } = req.params
        const objectId = new mongoose.Types.ObjectId(id)
        const updatedCt = await ctRepo.update(objectId, req.body)
        if (!updatedCt) {
            throw new BadRequestError('Ct not found')
        }
        return new SuccessResponse('Ct updated successfully', updatedCt).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})

export const deleteCt = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const { id } = req.params
        const objectId = new mongoose.Types.ObjectId(id)
        const success = await ctRepo.deleteById(objectId)
        if (success) {
            return new SuccessMsgResponse('Ct deleted successfully').send(res)
        }
        throw new NotFoundError('Ct not found')
    } catch (error) {
        handleErrorResponse(error, res)
    }
})