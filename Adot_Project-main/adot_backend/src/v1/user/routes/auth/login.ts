import  express  from "express"
import { login } from "../../controllers/userController"
import schema from "./schema"
import validator from "../../../../helpers/validator"
import { filterImage } from "../../../../middlewares/multer"
import { isAuthorized } from "../../../../middlewares/user/authorization"
import { updateProfile } from "../../controllers/myProfileController"


const loginRouter = express.Router()

loginRouter.post('/v1/login', validator(schema.credential), login)
loginRouter.put('/v1/updateProfile',filterImage.single('file'),isAuthorized, updateProfile)

export default loginRouter