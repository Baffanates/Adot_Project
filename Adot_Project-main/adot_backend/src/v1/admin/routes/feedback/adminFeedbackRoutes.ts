import { Router } from 'express'
import { getAllFeedback } from '../../controllers/adminFeedbackController'
import { isDashboardUser } from '../../../../middlewares/dashboard/authorization'


const FeedbackRouter = Router()

FeedbackRouter.get('/v1/admin/feedbacks', isDashboardUser, getAllFeedback)

export default FeedbackRouter