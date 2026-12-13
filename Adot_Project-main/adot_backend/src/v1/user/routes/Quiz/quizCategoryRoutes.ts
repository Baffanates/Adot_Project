import express from 'express'
import {  getRandomCategory } from '../../controllers/quizCategoryController'
import { isAuthorized } from '../../../../middlewares/user/authorization'
const quizRouter = express.Router()

quizRouter.get('/v1/quiz/getRandomCategory', isAuthorized, getRandomCategory)

export default quizRouter