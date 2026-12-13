import express from 'express'
import { createSession, updateSession, getSessionByUser, getSessionById, deleteSession } from '../../controllers/sessionController'

const sessionRouter = express.Router()


sessionRouter.post('/v1/session/create', createSession)
sessionRouter.get('/v1/session/:id', getSessionById)
sessionRouter.get('/v1/session/user/:id', getSessionByUser)
sessionRouter.put('/v1/session/update/:id', updateSession)
sessionRouter.delete('/v1/session/delete/:id', deleteSession)


export default sessionRouter
