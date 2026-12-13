import  express  from "express"
import { signUp } from "../../controllers/adminUserController"
import schema from "./schema"
import validator from "../../../../helpers/validator"

const signUpAdminRouter = express.Router()

signUpAdminRouter.post('/v1/admin/signup', validator(schema.signup), signUp)

export default signUpAdminRouter