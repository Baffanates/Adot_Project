import express from 'express'
import { getAllCategoriesWithTopics, getCategoryById, fuzzySearchCategories} from "../../controllers/categoryController"
import { isAuthorized } from '../../../../middlewares/user/authorization'

const categoryRouter = express.Router()

categoryRouter.get('/v1/category/search', isAuthorized, fuzzySearchCategories)
categoryRouter.get('/v1/category/:id', isAuthorized, getCategoryById)
categoryRouter.get('/v1/category',isAuthorized, getAllCategoriesWithTopics)


export default categoryRouter
