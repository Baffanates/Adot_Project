import express from 'express'
import schema from './schema'
import validator from '../../../../helpers/validator'

import {
  getAllInsights,
  fuzzySearchInsights,
} from '../../../user/controllers/insightController'
import { filterImage } from '../../../../middlewares/multer'
import { isDashboardUser } from '../../../../middlewares/dashboard/authorization'
import {createInsight,updateInsight, deleteInsight,SearchInsights, archiveInsight,unarchiveInsight, getInsightById, getActiveInsightsByDate,getActiveInsightsByRank,getActiveInsightsByTitle, getArchivedInsightsByDate, getArchivedInsightsByRank, getArchivedInsightsByTitle, getSortedInsights , getInsightsByTopic} from '../../controllers/adminInsightController'
const adminInsightRouter = express.Router()

adminInsightRouter.get('/v1/admin/insights', isDashboardUser, getAllInsights)
adminInsightRouter.get('/v1/admin/insights/search', isDashboardUser, fuzzySearchInsights)
adminInsightRouter.get('/v1/admin/insights/liveSearch', isDashboardUser, SearchInsights)
adminInsightRouter.get('/v1/admin/insights/bytopic/:topicId',isDashboardUser, getInsightsByTopic)
adminInsightRouter.get('/v1/admin/insights/:id',isDashboardUser, getInsightById)

adminInsightRouter.put('/v1/admin/insights/:id',  filterImage.single('file'),validator(schema.insightUpdate), isDashboardUser, updateInsight)
adminInsightRouter.post('/v1/admin/insights/create', filterImage.single('file'), validator(schema.insight), isDashboardUser, createInsight)
adminInsightRouter.delete('/v1/admin/insights/:id', isDashboardUser, deleteInsight)

adminInsightRouter.get('/v1/admin/insights/active/by-date',isDashboardUser, getActiveInsightsByDate)
adminInsightRouter.get('/v1/admin/insights/active/by-title', isDashboardUser, getActiveInsightsByTitle)
adminInsightRouter.get('/v1/admin/insights/active/by-rank',isDashboardUser, getActiveInsightsByRank)
 

adminInsightRouter.put('/v1/admin/archiveInsight/:id',isDashboardUser, archiveInsight)
adminInsightRouter.put('/v1/admin/unarchiveInsight/:id',isDashboardUser, unarchiveInsight)


adminInsightRouter.get('/v1/admin/insights/archived/by-date', isDashboardUser, getArchivedInsightsByDate)
adminInsightRouter.get('/v1/admin/insights/archived/by-title', isDashboardUser, getArchivedInsightsByTitle)
adminInsightRouter.get('/v1/admin/insights/archived/by-rank', isDashboardUser, getArchivedInsightsByRank)

adminInsightRouter.get('/v1/admin/sorted-insights', isDashboardUser, getSortedInsights)

export default adminInsightRouter