import { getMyProfile, updateProfile, updatePassword, deleteAccount, gestationalInfo } from "../../controllers/myProfileController"
import express from 'express'
import schemaPass from "./schemaPass"
import validator from "../../../../helpers/validator"
import { filterImage } from "../../../../middlewares/multer"
import { isAuthorized } from "../../../../middlewares/user/authorization"
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'
const myProfileRouter = express.Router()

myProfileRouter.get('/v1/profile',isAuthorized,loggerMiddleware('Profile', false), getMyProfile)
myProfileRouter.get('/v1/profile/gestationInfo',isAuthorized,loggerMiddleware('Profile', false), gestationalInfo)
myProfileRouter.put('/v1/updateProfile',filterImage.single('file'),loggerMiddleware('Profile', false),isAuthorized, updateProfile)

myProfileRouter.put('/v1/updatePass', isAuthorized,loggerMiddleware('Profile', false),validator(schemaPass.credential), updatePassword)
myProfileRouter.delete('/v1/delete',isAuthorized, isAuthorized,loggerMiddleware('Profile', false),deleteAccount)

export default myProfileRouter