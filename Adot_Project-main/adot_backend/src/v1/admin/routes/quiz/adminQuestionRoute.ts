import express from 'express'
import { addQuestion, deleteQuestion, findAllQuestion, findByCategory, findOneQuestion, updateQuestion } from '../../controllers/adminQuestionController'
import validator from '../../../../helpers/validator'
import { isDashboardUser } from '../../../../middlewares/dashboard/authorization'
import { filterImage } from '../../../../middlewares/multer'
import schema from './schema'

const adminQuestionRouter = express.Router()

adminQuestionRouter.post('/v1/admin/quiz/addQuestion', filterImage.single('file'), validator(schema.questionAdded), isDashboardUser, addQuestion)
adminQuestionRouter.get('/v1/admin/quiz/getOneQuestion/:id', isDashboardUser,findOneQuestion)
adminQuestionRouter.get('/v1/admin/quiz/getAllQuestions',isDashboardUser, findAllQuestion)
adminQuestionRouter.get('/v1/admin/quiz/getQuestionByCategory/:id',isDashboardUser, findByCategory)
adminQuestionRouter.put('/v1/admin/quiz/updateQuestion/:id', filterImage.single('file'), validator(schema.questionUpdated), isDashboardUser, updateQuestion)
adminQuestionRouter.delete('/v1/admin/quiz/deleteQuestion/:id', isDashboardUser, deleteQuestion)

export default adminQuestionRouter