import express from 'express'
import { getQuiz } from '../../controllers/quizCategoryController'
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'

const questionRouter = express.Router()

questionRouter.get('/v1/quiz/question/category/:id', isAuthorized,loggerMiddleware('Quiz', false),getQuiz)

export default questionRouter