import express from "express"
import { addHospital, getHospital } from "../controllers/hospitalController"
import validator from "../../../helpers/validator"
import schema from "./schema"

const hospitalRouter = express.Router()

hospitalRouter.get('/v2/hospital', getHospital)
hospitalRouter.post('/v2/hospital', validator(schema.addHospital), addHospital)

export default hospitalRouter