import express from 'express'

import {
  getAllInsights,
  deleteInsight,
  getByPhone,
  getActiveCategoriesByRank,
  getActiveCategoriesByDate,
  getActiveCategoriesByTitle,
} from '../../controllers/webController'
import { getInsightById } from '../../controllers/webController'
import {getAllCategoriesWithTopics} from '../../controllers/webController'
import { getCategoryById } from '../../controllers/categoryController'
import { getAllTopics, getTopicById, getTopicsByCategory } from '../../controllers/topicController'
import { getInsightsByTopic,getTopicsWithRecentInsights } from '../../controllers/webController'

const webRouter = express.Router()

webRouter.get('/v1/web/insight', getAllInsights)
webRouter.get('/v1/web/insight/:id', getInsightById)
webRouter.delete('/v1/web/insight/:id', deleteInsight)
webRouter.get('/v1/web/getByPhone', getByPhone)

webRouter.get('/v1/web/category/:id', getCategoryById)
webRouter.get('/v1/web/category', getAllCategoriesWithTopics)
webRouter.get('/v1/web/categories/active/by-rank', getActiveCategoriesByRank)
webRouter.get('/v1/web/categories/active/by-date', getActiveCategoriesByDate)
webRouter.get('/v1/web/categories/active/by-title', getActiveCategoriesByTitle)

webRouter.get('/v1/web/topic', getAllTopics)
webRouter.get('/v1/web/topic/:id', getTopicById)
webRouter.get('/v1/web/topic/category/:categoryId', getTopicsByCategory)
webRouter.get('/v1/web/topic/recent/:days', getTopicsWithRecentInsights)

webRouter.get('/v1/web/insight/bytopic/:topicId', getInsightsByTopic)

export default webRouter
