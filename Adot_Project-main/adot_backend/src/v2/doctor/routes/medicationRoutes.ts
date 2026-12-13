import express from "express"
import {  } from "../controllers/vitalsController"
import { isAuthorizedDoctor } from "../../../middlewares/doctor/authorization"
import { createMedication, deleteMedication, getAllMedications, updateMedication } from "../controllers/medicationController"

const medicationRoutes = express.Router()

medicationRoutes.post('/v2/doctor/medications/create/:id', isAuthorizedDoctor, createMedication)
medicationRoutes.get('/v2/doctor/medications/:id',isAuthorizedDoctor,getAllMedications )
medicationRoutes.put('/v2/doctor/medications/update',isAuthorizedDoctor,updateMedication )
medicationRoutes.delete('/v2/doctor/medications/delete', isAuthorizedDoctor,deleteMedication)

export default medicationRoutes