import  express  from "express"
import { getAdminUsersController } from "../../controllers/adminUserController"



const verifiedAdminRouter = express.Router()

verifiedAdminRouter.get('/v1/admin/checkVerified', getAdminUsersController)

export default verifiedAdminRouter