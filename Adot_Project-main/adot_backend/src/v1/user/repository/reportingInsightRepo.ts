import { Types } from 'mongoose'
import Report, { ReportModel } from '../model/reportInsightModel'

async function create(report: Report): Promise<Report> {
  const createdReport = await ReportModel.create(report)
  return createdReport.toObject()
}

async function findById(id: Types.ObjectId): Promise<Report | null> {
  return ReportModel.findOne({ _id: id }).lean().exec()
}

async function update(id: Types.ObjectId, updatedReport: Report): Promise<Report | null> {
  const updated = await ReportModel.findByIdAndUpdate(id, updatedReport, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await ReportModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

async function getAllReports(): Promise<Report[]> {
  return await ReportModel.find().lean().exec()
}

async function getReportsByUser(userId: Types.ObjectId): Promise<Report[]> {
  return ReportModel.find({ userId }).lean().exec()
}

async function getReportsGroupedByInsightId(): Promise<Record<string, Report[]>> {
  const reports = await ReportModel.find().lean().exec()
  const groupedReports: Record<string, Report[]> = {}

  reports.forEach((report) => {
    const insightId = report.insightId.toString()

    if (!groupedReports[insightId]) {
      groupedReports[insightId] = []
    }

    groupedReports[insightId].push(report)
  })

  return groupedReports
}

export default {
  create,
  findById,
  update,
  deleteById,
  getAllReports,
  getReportsByUser,
  getReportsGroupedByInsightId,
}
