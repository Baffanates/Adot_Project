import express from 'express'
import { createWeight, updateWeight, getAllWeight, getWeightById,deleteWeight, getGraph } from '../../controllers/weightControllers'
import processWeightData from '../../../../middlewares/weightMiddleware'
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'
const weightRouter = express.Router()


weightRouter.post('/v1/weight/create', isAuthorized,loggerMiddleware('Weight', false), processWeightData,createWeight)
weightRouter.get('/v1/weight/:id', isAuthorized, loggerMiddleware('Weight', false),getWeightById)
weightRouter.get('/v1/weights',isAuthorized,loggerMiddleware('Weight', false),getAllWeight )
weightRouter.put('/v1/weight/:id', isAuthorized, loggerMiddleware('Weight', false),processWeightData, updateWeight)
weightRouter.delete('/v1/weight/delete/:id',isAuthorized,loggerMiddleware('Weight', false), deleteWeight)
weightRouter.post('/v1/graph/weight', isAuthorized,loggerMiddleware('Weight', false),getGraph)

export default weightRouter
