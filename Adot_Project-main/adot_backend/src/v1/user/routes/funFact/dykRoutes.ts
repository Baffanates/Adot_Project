import express from 'express'
import {
    getCurrentPregnancyFunFact,
    getFunFactByPregnancyDay
} from '../../controllers/funFactController'
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'


const dykRouter = express.Router()

dykRouter.get('/v1/funFact/currentPregnancy', isAuthorized, loggerMiddleware('Did you know', false),getCurrentPregnancyFunFact)
dykRouter.get('/v1/funFact/:pregnancyDay', isAuthorized, loggerMiddleware('Did you know', false),getFunFactByPregnancyDay)


export default dykRouter