import  express  from "express"
import { logout } from "../../controllers/userController"
import { isAuthorized } from "../../../../middlewares/user/authorization"

import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'

const logoutRouter = express.Router()

logoutRouter.delete('/v1/logout', isAuthorized,loggerMiddleware('Logout', false), logout)

export default logoutRouter