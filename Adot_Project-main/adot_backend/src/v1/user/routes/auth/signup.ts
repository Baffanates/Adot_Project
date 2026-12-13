import  express  from "express"
import { signUp } from "../../controllers/userController"
import schema from "./schema"
import validator from "../../../../helpers/validator"


const signUpRouter = express.Router()

signUpRouter.post('/v1/signup', validator(schema.signup), signUp)

export default signUpRouter