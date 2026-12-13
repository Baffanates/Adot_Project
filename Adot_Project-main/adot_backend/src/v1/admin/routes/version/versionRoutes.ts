import express from 'express'
import { isDashboardUser } from '../../../../middlewares/dashboard/authorization'
import { Update, UpdateStatus, getVersionByVersionNumber } from '../../controllers/versionController'

const versionRouter = express.Router()


versionRouter.get('/v1/admin/version/number/:number',getVersionByVersionNumber)
versionRouter.put('/v1/admin/version/status-update/:id', isDashboardUser,UpdateStatus)
versionRouter.put('/v1/admin/version/update/:id', isDashboardUser,Update)


export default versionRouter