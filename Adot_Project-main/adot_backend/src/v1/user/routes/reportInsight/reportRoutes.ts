import express from 'express'
import { createInsightReport } from '../../controllers/reportingController'
import { isAuthorized } from '../../../../middlewares/user/authorization'

const Reportrouter = express.Router()

Reportrouter.post('/v1/report/create', isAuthorized, createInsightReport)

export default Reportrouter
