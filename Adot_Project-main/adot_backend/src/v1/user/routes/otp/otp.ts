import express from 'express'
import { verifyOtp, resendOtp } from '../../controllers/userController'

const otpRouter = express.Router()

otpRouter.post('/v1/resendOtp', resendOtp)
otpRouter.post('/v1/verifyOtp', verifyOtp)

export default otpRouter