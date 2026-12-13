import express from 'express'
import schema from './schema'
import validator from '../../../../helpers/validator'
import {getTopicById} from "../../controllers/adminTopicController"
import { filterImage } from '../../../../middlewares/multer'
import { isDashboardUser } from '../../../../middlewares/dashboard/authorization'
 
import { getAllTopicsWithInsights } from '../../controllers/adminTopicController'
 
import { createTopic, getAllTopics,  getTopicsByCategory, getTopicsWithRecentInsights, fuzzySearchTopics, updateTopic, deleteTopic,getActiveTopicsByDate,getActiveTopicsByRank,getActiveTopicsByTitle, getArchivedTopicsByDate, getArchivedTopicsByTitle, getArchivedTpoicsByRank, getSortedTopics, archiveTopic, unarchiveTopic } from '../../controllers/adminTopicController'
 

const adminTopicRouter = express.Router()

adminTopicRouter.get('/v1/admin/topics', isDashboardUser, getAllTopics)
adminTopicRouter.get('/v1/admin/topicswithInsight', getAllTopicsWithInsights)
adminTopicRouter.get('/v1/admin/topics/search', isDashboardUser, fuzzySearchTopics)
adminTopicRouter.post('/v1/admin/topics/create',filterImage.single('file'), validator(schema.topic), isDashboardUser, createTopic)
adminTopicRouter.get('/v1/admin/topics/:id', isDashboardUser, getTopicById)
adminTopicRouter.put('/v1/admin/topics/:id', filterImage.single('file'),validator(schema.topicUpdate), isDashboardUser, updateTopic)
adminTopicRouter.delete('/v1/admin/topics/:id', isDashboardUser, deleteTopic)
adminTopicRouter.get('/v1/admin/topics/categories/:categoryId', isDashboardUser, getTopicsByCategory)
adminTopicRouter.get('/v1/admin/topics/recent/:days', isDashboardUser, getTopicsWithRecentInsights)

adminTopicRouter.get('/v1/admin/topics/active/by-date',isDashboardUser, getActiveTopicsByDate)
adminTopicRouter.get('/v1/admin/topics/active/by-title', isDashboardUser, getActiveTopicsByTitle)
adminTopicRouter.get('/v1/admin/topics/active/by-rank',isDashboardUser, getActiveTopicsByRank)

adminTopicRouter.get('/v1/admin/topics/archived/by-date', isDashboardUser, getArchivedTopicsByDate)
adminTopicRouter.get('/v1/admin/topics/archived/by-title', isDashboardUser, getArchivedTopicsByTitle)
adminTopicRouter.get('/v1/admin/topics/archived/by-rank', isDashboardUser, getArchivedTpoicsByRank)


adminTopicRouter.put('/v1/admin/archiveTopic/:id',isDashboardUser, archiveTopic)
adminTopicRouter.put('/v1/admin/unarchiveTopic/:id',isDashboardUser, unarchiveTopic)

adminTopicRouter.get('/v1/admin/sorted-topics', isDashboardUser,getSortedTopics)

 
export default adminTopicRouter
