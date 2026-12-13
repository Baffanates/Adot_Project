import express from 'express'
import { createBp, updateBp, getAllBp, getBpId, deleteBp } from '../../controllers/bloodPressureController'
import processBloodPressureData from '../../../../middlewares/bloodPressureLevelMiddleware'
import { getGraph } from '../../controllers/bloodPressureController'
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'
const bpRouter = express.Router()


bpRouter.post('/v1/bp/create', isAuthorized, loggerMiddleware('Blood Preasure', false),processBloodPressureData, createBp)
bpRouter.get('/v1/bp/:id',isAuthorized,loggerMiddleware('Blood Preasure', false), getBpId)
bpRouter.get('/v1/bps', isAuthorized,loggerMiddleware('Blood Preasure', false),getAllBp)
bpRouter.put('/v1/bp/:id', isAuthorized, loggerMiddleware('Blood Preasure', false), processBloodPressureData, updateBp)
bpRouter.delete('/v1/bp/delete/:id',isAuthorized,loggerMiddleware('Blood Preasure', false), deleteBp)
bpRouter.post('/v1/graph/bp',isAuthorized,loggerMiddleware('Blood Preasure', false), getGraph)


export default bpRouter
