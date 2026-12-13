import express from "express"
import { isAuthorizedDoctor } from "../../../middlewares/doctor/authorization"
import { getAllCt } from "../controllers/contractionController"

const contractionRoutes = express.Router()

contractionRoutes.get('/v2/doctor/contraction/:id',isAuthorizedDoctor, getAllCt)

export default contractionRoutes