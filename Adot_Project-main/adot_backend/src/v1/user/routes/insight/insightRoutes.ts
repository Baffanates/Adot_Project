import express from 'express'

import {
  getInsightById,
  getAllInsights,
  getInsightsByTopic,
  getInsightsByTopicAndRecent,
  getInsightsByStage,
  getSavedInsights  
} from '../../controllers/insightController'
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'

const insightRouter = express.Router()

insightRouter.get('/v1/insight/stage',isAuthorized, loggerMiddleware('Insight', false), getInsightsByStage)
insightRouter.get('/v1/insight/saved',isAuthorized, loggerMiddleware('Insight', false),getSavedInsights)
insightRouter.get('/v1/insight', isAuthorized, loggerMiddleware('Insight', false), getAllInsights)
insightRouter.get('/v1/insight/:id',isAuthorized, loggerMiddleware('Insight', false), getInsightById)
insightRouter.get('/v1/insight/bytopicandrecent/:topicId/:recent', isAuthorized,loggerMiddleware('Insight', false), getInsightsByTopicAndRecent)
insightRouter.get('/v1/insight/bytopic/:topicId',isAuthorized, loggerMiddleware('Insight', false), getInsightsByTopic)

export default insightRouter
