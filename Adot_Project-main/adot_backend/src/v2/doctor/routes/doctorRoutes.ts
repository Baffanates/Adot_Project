import  express  from "express"
import { login, getDoctorById, getMyProfile, updateProfile, changePassword, deleteAccount, signUp, sendOtp, verifyOtpReset, resetPassword, logout, } from "../controllers/doctorAuthController"
import {isAuthorizedDoctor}  from "../../../middlewares/doctor/authorization"
import validator from "../../../helpers/validator"
import schema from "./schema"
import doctorPatientSchema from "./doctorPatientSchema"
import schemaResetPass from "./schemaResetPass"
import { addNewPatient, addPatient, findUserByPhoneNumber, getAllMyPatients, getPatientInfo, getPatientsNext30Days, updatePatientInfo, updateConnection } from "../controllers/doctorPatientController"
import { calculateDueDate } from "../controllers/dueDateController"
import { getAllReference, getReferencesById } from "../controllers/referenceController"
import { filterImage } from "../../../middlewares/multer"
import { isAuthorizedCombined } from '../../../middlewares/doctor/authorization'


const DoctorRouter = express.Router()


DoctorRouter.put('/v2/doctor/change-password', isAuthorizedDoctor, changePassword)
DoctorRouter.post('/v2/doctor/login',login)
DoctorRouter.delete('/v2/doctor/logout',isAuthorizedDoctor,logout)
DoctorRouter.get('/v2/doctor/profile', isAuthorizedDoctor, getMyProfile)
DoctorRouter.get('/v2/doctor/users/:id', isAuthorizedDoctor, getDoctorById)
DoctorRouter.put('/v2/doctor/profile/update', isAuthorizedDoctor, filterImage.single('profileImage'), updateProfile)
DoctorRouter.put('/v2/doctor/archive/user/:id', isAuthorizedDoctor,deleteAccount)
DoctorRouter.post('/v2/doctor/signup', validator(schema.signup), signUp)
DoctorRouter.post('/v2/doctor/send-otp', sendOtp)
DoctorRouter.post('/v2/doctor/verify-otp',verifyOtpReset)
DoctorRouter.post('/v2/doctor/reset-password-from-phone',validator(schemaResetPass.credential), resetPassword)
DoctorRouter.get('/v2/doctor/getMyPatients',isAuthorizedDoctor, getAllMyPatients)
DoctorRouter.post('/v2/doctor/addDoctorPatient',isAuthorizedDoctor, validator(doctorPatientSchema.add), addPatient)
DoctorRouter.get('/v2/doctor/getPatientInfo/:id', isAuthorizedDoctor, getPatientInfo)
DoctorRouter.put('/v2/doctor/updatepatientInfo', isAuthorizedDoctor, updatePatientInfo)
DoctorRouter.post('/v2/doctor/search/user', isAuthorizedDoctor, findUserByPhoneNumber)
DoctorRouter.post('/v2/doctor/add/user', isAuthorizedDoctor, addNewPatient)
DoctorRouter.post('/v2/doctor/calculate/due-date', isAuthorizedDoctor, calculateDueDate) 
DoctorRouter.get('/v2/doctor/ref/:id', isAuthorizedDoctor, getReferencesById) 
DoctorRouter.get('/v2/doctor/ref', isAuthorizedDoctor, getAllReference) 
DoctorRouter.get('/v2/doctor/due-30-days', isAuthorizedDoctor, getPatientsNext30Days)
DoctorRouter.put('/v2/updateConnection/:id',isAuthorizedCombined, updateConnection) 

export default DoctorRouter 