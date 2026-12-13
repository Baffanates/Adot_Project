import { ProtectedRequest } from 'app-request'
import mongoose from 'mongoose'
import { BadRequestError, InternalError } from '../../../core/ApiError'
import { SuccessResponse } from '../../../core/ApiResponse'
import ReportModel from '../../user/model/reportInsightModel'
import insightReportRepo from '../../user/repository/reportingInsightRepo'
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

export const getInsightReport = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const report = await insightReportRepo.findById(objectId)

    if (!report) {
      throw new BadRequestError('Insight report not found')
    }

    new SuccessResponse('Insight report found', report).send(res)
  } catch {
    throw new InternalError('Could not get the insight report')
  }
})

export const updateInsightReport = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const updatedReport = await insightReportRepo.update(objectId, req.body as ReportModel)

    if (!updatedReport) {
      throw new BadRequestError('Insight report not found')
    }

    new SuccessResponse('Insight report updated successfully', updatedReport).send(res)
  } catch {
    throw new InternalError('Could not update the insight report')
  }
})

export const deleteInsightReport = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const deletedReport = await insightReportRepo.deleteById(objectId)

    if (!deletedReport) {
      throw new BadRequestError('Insight report not found')
    }

    new SuccessResponse('Insight report deleted successfully', deletedReport).send(res)
  } catch {
    throw new InternalError('Could not delete the insight report')
  }
})

export const getAllInsightReports = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const reports = await insightReportRepo.getAllReports()
    new SuccessResponse('Insight reports found', reports).send(res)
  } catch (err) {
    throw new InternalError('Could not get all insight reports')
  }
})

export const getInsightReportsByUser = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const reports = await insightReportRepo.getReportsByUser(req.user._id)
      new SuccessResponse('Insight reports found', reports).send(res)
    } catch (err) {
      throw new InternalError('Could not get insight reports for the user')
    }
  })
  
export const getInsightReportsGroupedByInsightId = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const groupedReports = await insightReportRepo.getReportsGroupedByInsightId()
    new SuccessResponse('Insight reports grouped by insight ID', groupedReports).send(res)
  } catch (err) {
    throw new InternalError('Could not get insight reports grouped by insight ID')
  }
})
