import express from 'express'
import { createDanger, getAllDanger } from "../../controllers/dangerController"
import { isAuthorized } from '../../../../middlewares/user/authorization'

const dangerRouter = express.Router()

dangerRouter.post('/v1/danger/create',isAuthorized, createDanger)
dangerRouter.get('/v1/dangers', isAuthorized, getAllDanger)

export default dangerRouter
