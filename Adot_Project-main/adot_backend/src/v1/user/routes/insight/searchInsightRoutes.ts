import express from 'express'

import {
  SearchStageInsights,
  SearchSavedInsights,
  fuzzySearchInsights
  
} from '../../controllers/insightController'
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'

const insightSearchRouter = express.Router()


insightSearchRouter.get('/v1/insight/search/any', isAuthorized,loggerMiddleware('Insight', true), fuzzySearchInsights)
insightSearchRouter.get('/v1/insight/search/stage',isAuthorized,loggerMiddleware('Insight', true), SearchStageInsights) 
insightSearchRouter.get('/v1/insight/search/saved',isAuthorized, loggerMiddleware('Insight', true),SearchSavedInsights) 

export default insightSearchRouter
