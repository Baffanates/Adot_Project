import express from 'express'
import schema from './schema' 
import validator from '../../../../helpers/validator'
import {
  createFunFact,
  getFunFactById,
  updateFunFact,
  deleteFunFact,
} from '../../controllers/adminFunFactController'  
import { isDashboardUser } from '../../../../middlewares/dashboard/authorization'

const funFactRouter = express.Router()

funFactRouter.post('/v1/admin/funFact/create',isDashboardUser, validator(schema.funFact), createFunFact)
funFactRouter.get('/v1/admin/funFact/:id',isDashboardUser, getFunFactById)
funFactRouter.put('/v1/admin/funFact/:id',isDashboardUser, validator(schema.funFact), updateFunFact)
funFactRouter.delete('/v1/admin/funFact/:id',isDashboardUser, deleteFunFact)



export default funFactRouter
