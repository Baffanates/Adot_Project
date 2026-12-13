import express from 'express'
import { createMedication, getMedication,getAllMedications, updateMedication, deleteMedication, updateTestMedication } from '../../controllers/medicationController'
import { isAuthorized } from '../../../../middlewares/user/authorization' 
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'


const medicationRouter = express.Router()


medicationRouter.post('/v1/medication/create',isAuthorized,loggerMiddleware('Medication', false), createMedication)
medicationRouter.get('/v1/medications',isAuthorized,loggerMiddleware('Medication', false), getAllMedications)
medicationRouter.get('/v1/medication/:id', isAuthorized,loggerMiddleware('Medication', false),getMedication)
medicationRouter.put('/v1/medication/:id',isAuthorized,loggerMiddleware('Medication', false), updateMedication)
medicationRouter.put('/v1/medication/test/:id',isAuthorized,loggerMiddleware('Medication', false), updateTestMedication)
medicationRouter.delete('/v1/medication/:id',isAuthorized,loggerMiddleware('Medication', false), deleteMedication)



export default medicationRouter