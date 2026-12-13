import { Router } from 'express'
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { getAllMyDoctorById, getAllMyDoctors, updateRequestStatus } from '../../controller/doctorPatientController'


const patientDoctor = Router()
patientDoctor.get('/v2/my-doctors', isAuthorized, getAllMyDoctors)
patientDoctor.post('/v2/update/request/:id', isAuthorized, updateRequestStatus)
patientDoctor.get('/v2/my-doctor/:id', isAuthorized, getAllMyDoctorById)

export default patientDoctor
