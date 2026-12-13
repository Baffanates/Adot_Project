import { Router } from 'express'
import { createFeedback } from '../../controllers/feedbackController'
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'


const feedbackrouter = Router()

feedbackrouter.post('/v1/feedback/create', isAuthorized,loggerMiddleware('Feedback', true), createFeedback)

export default feedbackrouter
