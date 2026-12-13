import express from 'express'
import schema from './schema'
import validator from '../../../../helpers/validator'
import { createKick, getAllKick,getKickId,deleteKick,updateKick, getGraph } from "../../controllers/kickCountController"
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'


const kickCounterRouter = express.Router()


kickCounterRouter.post('/v1/kick-counter/create', isAuthorized,loggerMiddleware('Kick Counter', false),validator(schema.kickCounter),isAuthorized, createKick)
kickCounterRouter.get('/v1/kick-counter/:id', isAuthorized,loggerMiddleware('Kick Counter', false),getKickId)
kickCounterRouter.get('/v1/kick-counter', isAuthorized,loggerMiddleware('Kick Counter', false), getAllKick)
kickCounterRouter.put('/v1/kick-counter/:id',isAuthorized,loggerMiddleware('Kick Counter', false),validator(schema.kickUpdate), updateKick)
kickCounterRouter.delete('/v1/kick-counter/:id',isAuthorized,loggerMiddleware('Kick Counter', false), deleteKick)
kickCounterRouter.post('/v1/graph/kick',isAuthorized,loggerMiddleware('Kick Counter', false), getGraph)

export default kickCounterRouter