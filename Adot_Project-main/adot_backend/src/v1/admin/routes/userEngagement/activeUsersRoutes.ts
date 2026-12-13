import express from 'express'
import { getTimeBoundActiveUsers, getAllActiveUserWithLastActive} from '../../controllers/adminActiveUsersController'
import { getTimeBoundRegisteredUsers} from '../../../user/controllers/userController'
import { isDashboardUser } from '../../../../middlewares/dashboard/authorization'
import { getTimeBoundToolUsersCount } from '../../controllers/toolUserController'

const activeUserRouter = express.Router()

activeUserRouter.get('/v1/admin/time-bound-users', isDashboardUser,getTimeBoundActiveUsers )
activeUserRouter.get('/v1/admin/time-bound-registered-users', isDashboardUser, getTimeBoundRegisteredUsers)
activeUserRouter.get('/v1/admin/tool-users', isDashboardUser, getTimeBoundToolUsersCount)
activeUserRouter.get('/v1/admin/get-all-active-users', isDashboardUser, getAllActiveUserWithLastActive)

export default activeUserRouter
