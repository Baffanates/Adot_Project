import express from 'express'
import { createSugar, updateSugar, getAllSugar, getSugarById, deleteSugar, getGraph } from '../../controllers/sugarController'
import processBloodSugarData from '../../../../middlewares/bloodSugarLevelMiddleware'
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'
const sugarRouter = express.Router()


sugarRouter.post('/v1/sugar/create', isAuthorized,loggerMiddleware('Blood Sugar', false), processBloodSugarData, createSugar)
sugarRouter.get('/v1/sugar/:id',isAuthorized,loggerMiddleware('Blood Sugar', false), getSugarById)
sugarRouter.get('/v1/sugars',isAuthorized,loggerMiddleware('Blood Sugar', false), getAllSugar)
sugarRouter.put('/v1/sugar/update/:id', isAuthorized, loggerMiddleware('Blood Sugar', false), processBloodSugarData,updateSugar)
sugarRouter.delete('/v1/sugar/delete/:id',isAuthorized,loggerMiddleware('Blood Sugar', false), deleteSugar)
sugarRouter.post('/v1/graph/sugar',isAuthorized,loggerMiddleware('Blood Sugar', false), getGraph)


export default sugarRouter
