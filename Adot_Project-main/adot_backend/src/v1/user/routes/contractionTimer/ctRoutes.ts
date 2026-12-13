import express from 'express'
import { createCt, updateCt, getAllCt, getCtId,deleteCt } from '../../controllers/contractionTimerController'
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'


const ctRouter = express.Router()


ctRouter.post('/v1/ct/create',isAuthorized,loggerMiddleware('Contraction Timer', false), createCt)
ctRouter.get('/v1/ct/:id', isAuthorized,loggerMiddleware('Contraction Timer', false),getCtId)
ctRouter.get('/v1/cts',isAuthorized,loggerMiddleware('Contraction Timer', false), getAllCt )
ctRouter.put('/v1/ct/:id',isAuthorized,loggerMiddleware('Contraction Timer', false), updateCt)
ctRouter.delete('/v1/ct/delete/:id',isAuthorized, loggerMiddleware('Contraction Timer', false), deleteCt)


export default ctRouter