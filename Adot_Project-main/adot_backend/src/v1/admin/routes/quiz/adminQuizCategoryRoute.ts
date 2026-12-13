import express from 'express'
import { addRelatedCategory, deleteCategory, updateCategory, findAllCategory } from '../../controllers/adminQuizCategoryController'
import { isDashboardUser } from '../../../../middlewares/dashboard/authorization'
import { filterImage } from '../../../../middlewares/multer'
import validator from '../../../../helpers/validator'
import schema from './schema'

const adminQuizRouter = express.Router()

adminQuizRouter.post('/v1/admin/quiz/addCategory', filterImage.single('file'), validator(schema.quizCategory), isDashboardUser, addRelatedCategory)
adminQuizRouter.put('/v1/admin/quiz/updateCategory/:id', filterImage.single('file'), validator(schema.quizCategoryUpdate), isDashboardUser, updateCategory)
adminQuizRouter.delete('/v1/admin/quiz/deleteCategory/:id', isDashboardUser, deleteCategory)
adminQuizRouter.get('/v1/admin/quiz/getAllCategory', isDashboardUser, findAllCategory)

export default adminQuizRouter