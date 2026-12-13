import { ProtectedRequest } from "app-request"
import { SuccessResponse } from "../../../core/ApiResponse"
import asyncHandler from "../../../helpers/asyncHandler"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import dueDateRepo from "../repositories/dueDateRepo"

export const calculateDueDate = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const { method, lastPeriodDate, conceptionDate, ultrasoundDate, gestationalAge } = req.body

        let dueDate: Date

        switch (method) {
            case 'lastPeriod':
                dueDate = dueDateRepo.calculateDueDateFromLastPeriod(new Date(lastPeriodDate))
                break
            case 'conception':
                dueDate = dueDateRepo.calculateDueDateFromConceptionDate(new Date(conceptionDate))
                break
            case 'ultrasound':
                dueDate =dueDateRepo.calculateDueDateFromUltrasound(new Date(ultrasoundDate), gestationalAge)
                break
            default:
                throw new Error('Invalid method provided')
        }

        new SuccessResponse('Due Date Calculated', { dueDate }).send(res)
    } catch (error: any) {
        handleErrorResponse(error, res)
    }
})