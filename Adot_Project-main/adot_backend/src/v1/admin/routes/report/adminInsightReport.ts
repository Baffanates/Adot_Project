import express from 'express'
import { createInsightReport, getInsightReport, updateInsightReport, deleteInsightReport, getAllInsightReports, getInsightReportsByUser, getInsightReportsGroupedByInsightId } from '../../controllers/adminReportingController'
import { isDashboardUser } from '../../../../middlewares/dashboard/authorization'

const ReportAdminrouter = express.Router()

ReportAdminrouter.post('/v1/admin/report/create', isDashboardUser, createInsightReport)
ReportAdminrouter.get('/v1/admin/report/:id', isDashboardUser, getInsightReport)
ReportAdminrouter.put('/v1/admin/report/update/:id', isDashboardUser, updateInsightReport)
ReportAdminrouter.delete('/v1/admin/report/delete/:id', isDashboardUser, deleteInsightReport)
ReportAdminrouter.get('/v1/admin/report/all', getAllInsightReports)
ReportAdminrouter.get('/v1/admin/report/user', isDashboardUser, getInsightReportsByUser)
ReportAdminrouter.get('/v1/admin/report/grouped-by-insight', getInsightReportsGroupedByInsightId)

export default ReportAdminrouter
