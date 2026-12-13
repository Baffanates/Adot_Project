import express from 'express'
import schema from './schema'
import validator from '../../../../helpers/validator'
import { createSample, getSampleById, updateSample, deleteSample } from "../../controllers/sampleController"

const sampleRouter = express.Router()



sampleRouter.post('/v1/sample/create', validator(schema.sample), createSample)
sampleRouter.get('/v1/sample/:id', getSampleById)
sampleRouter.put('/v1/sample/:id', validator(schema.sample), updateSample)
sampleRouter.delete('/v1/sample/:id', deleteSample)




export default sampleRouter
