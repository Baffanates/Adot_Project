import { sendOtp, resetPassword } from "../../controllers/myProfileController"
import schemaReset from "../profile/schemaReset"
import validator from "../../../../helpers/validator"
import express from "express"
import { verifyOtpReset } from "../../controllers/myProfileController"

const resetRouter = express.Router()

resetRouter.post('/v1/sendOtp', sendOtp)
resetRouter.post('/v1/resetPassword', validator(schemaReset.credential), resetPassword)
resetRouter.post('/v1/resetOtpVerify',verifyOtpReset ) 

export default resetRouter