import express from 'express'
import { getAllTopics, getTopicById, getTopicsByCategory, getTopicsWithRecentInsights, fuzzySearchTopics } from "../../controllers/topicController"
import { isAuthorized } from "../../../../middlewares/user/authorization"

const topicRouter = express.Router()

topicRouter.get('/v1/topic/search', isAuthorized,fuzzySearchTopics)
topicRouter.get('/v1/topic', isAuthorized,getAllTopics)
topicRouter.get('/v1/topic/:id',isAuthorized, getTopicById)
topicRouter.get('/v1/topic/category/:categoryId', isAuthorized,getTopicsByCategory)
topicRouter.get('/v1/topic/recent/:days', isAuthorized,getTopicsWithRecentInsights)


export default topicRouter
