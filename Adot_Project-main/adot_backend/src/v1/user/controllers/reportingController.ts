import { ProtectedRequest } from 'app-request'
import { InternalError } from '../../../core/ApiError'
import { SuccessResponse } from '../../../core/ApiResponse'
import ReportModel from '../model/reportInsightModel'
import insightReportRepo from '../repository/reportingInsightRepo'
import asyncHandler from '../../../helpers/asyncHandler'

export const createInsightReport = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const createdReport = await insightReportRepo.create({
        insightId: req.body.insightId,
        userId: req.body.isAnonymous? undefined:req.user._id,
        reason: req.body.reason,
        isAnonymous: req.body.isAnonymous
    } as unknown as ReportModel)

    new SuccessResponse('Insight report created successfully', createdReport).send(res)
  } catch (error) {
    throw new InternalError('Could not create the insight report')
  }
})
