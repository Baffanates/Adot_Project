import { SuccessResponse } from '../../../core/ApiResponse'
import { ProtectedRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import { Types } from 'mongoose' 
import { ContractionTimer } from '../../../v1/user/model/contractionTimerModel'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import contractionRepo from '../repositories/contractionRepo'
import { BadRequestError } from '../../../core/ApiError'


export const getAllCt = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const { id } = req.params
        const userId = new Types.ObjectId(id)
        const cts = await contractionRepo.findAllByUser(req.user._id, userId)
        const sessions: {
            startTime: Date;
            endTime: Date;
            contractions: ContractionTimer[];
            totalContractions: number;
            averageDuration: number;
            _id: any;
            userId: Types.ObjectId;
        }[] = []

        if (cts == null)  throw new BadRequestError('This data is not shared with you')
        else {
        cts.forEach(ct => {
            sessions.push(...ct.sessions.map((session: any) => ({
                _id: ct._id,
                userId: ct.userId,
                ...session
            })))
        })

        new SuccessResponse('Ct found', sessions).send(res)}
    } catch (error) {
        handleErrorResponse(error, res)
    }
})


