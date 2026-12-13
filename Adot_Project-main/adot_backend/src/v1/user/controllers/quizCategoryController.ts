import { ProtectedRequest } from 'app-request'
import mongoose from 'mongoose'
import {  NotFoundResponse, SuccessResponse } from '../../../core/ApiResponse'
import questionRepo from '../repository/quizCategoryRepo'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import quizCategoryRepo from '../repository/quizCategoryRepo'


export const getQuiz = asyncHandler(async (req: ProtectedRequest, res) => {
try {
    const numQuestions = 5
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const randomQuestions = await questionRepo.getRandomQuestionsByCategory(objectId, numQuestions)

    new SuccessResponse("Random questions for the quiz", randomQuestions).send(res)
} catch (error) {
    handleErrorResponse(error, res)
}
})

export const getRandomCategory = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const randomCategory = await quizCategoryRepo.getRandomCategory()
        if (!randomCategory)
            return new NotFoundResponse('Quiz category found').send(res)

        new SuccessResponse("Random category", randomCategory).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})


