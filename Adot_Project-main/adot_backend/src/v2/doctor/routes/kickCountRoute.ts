import express from "express"
import { isAuthorizedDoctor } from "../../../middlewares/doctor/authorization"
import { getAllKickByUser } from "../controllers/kickCountController"

const kickCountRoutes = express.Router()

kickCountRoutes.get('/v2/doctor/kick/:id',isAuthorizedDoctor, getAllKickByUser)

export default kickCountRoutes