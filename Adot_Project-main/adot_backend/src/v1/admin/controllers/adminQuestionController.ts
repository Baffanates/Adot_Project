import { ProtectedRequest } from 'app-request'
import mongoose from 'mongoose'
import cloudinary from '../../../config/cloudinary'
import { NotFoundResponse, SuccessMsgResponse, SuccessResponse } from '../../../core/ApiResponse'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import questionRepo from '../repository/adminQuestionRepo'

export const addQuestion = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        let cloudinaryImage = null
        if (req.file) {
            cloudinaryImage = await cloudinary.uploader.upload(req.file.path, {
                folder: '/Adot/Question/Images',
                use_filename: true,
            })
        }
        const url = cloudinaryImage ? cloudinaryImage.secure_url : ''
        const processedData = {
            question: req.body.question,
            choices: req.body.choices,
            explanation: req.body.explanation,
            explanationImage: url,
            answer: req.body.answer,
            relatedCategory: req.body.relatedCategory
        }
        const createdQuestion = await questionRepo.create(processedData)
        new SuccessResponse('Question created successfully', createdQuestion).send(res)
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }
})

export const updateQuestion = asyncHandler(async (req: ProtectedRequest, res) => {
    try {

        const { id } = req.params
        const objectId = new mongoose.Types.ObjectId(id)
        const Question = await questionRepo.findById(objectId)
        if (!Question) return new NotFoundResponse('Could not found the question').send(res)

        if (req.file) {
            const cloudinaryImage = await cloudinary.uploader.upload(req.file.path, {
                folder: '/Adot/Question/Images',
                use_filename: true,
            }); Question.explanationImage = cloudinaryImage?.secure_url
        }
        if (req.body.question) Question.question = req.body.question
        if (req.body.choices) Question.choices = req.body.choices
        if (req.body.explanation) Question.explanation = req.body.explanation
        if (req.body.relatedCategory) Question.relatedCategory = req.body.relatedCategory
        if (req.body.answer) Question.answer = req.body.answer

        await questionRepo.updateInfo(Question)

        return new SuccessResponse('Question updated', Question).send(res)
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }

})
interface FilterOptions {
    sortBy?: 'name' | 'date';
    sortOrder?: 'asc' | 'desc';
    searchQuery: string
}
export const findAllQuestion = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const limit = parseInt(req.query.limit as string)
        const pageNumber = parseInt(req.query.pageNumber as string)

        const filterOptions: FilterOptions = {
            sortBy: req.query.sortBy as 'name' | 'date',
            sortOrder: req.query.sortOrder as 'asc' | 'desc',
            searchQuery: req.query.keyword as string
        }
        const questions = await questionRepo.findAllQuestions(filterOptions, pageNumber, limit)
        new SuccessResponse('All Questions found', questions).send(res)
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }
})

export const findOneQuestion = asyncHandler(async (req: ProtectedRequest, res) => {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    try {
        const quizCategory = await questionRepo.findById(objectId)

        if (!quizCategory) {
            new NotFoundResponse('Question of given id is not found').send(res)
        }
        new SuccessResponse('Question Found', quizCategory).send(res)

    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }
})

export const findByCategory = asyncHandler(async (req: ProtectedRequest, res) => {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    try {
        const questions = await questionRepo.findByCategory(objectId)

        if (!questions) {
            new NotFoundResponse('Question of given category is not found').send(res)
        }
        new SuccessResponse('Question of given category is found', questions).send(res)

    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }
})

export const deleteQuestion = asyncHandler(async (req: ProtectedRequest, res) => {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    try {
        const question = await questionRepo.findById(objectId)
        if (!question) {
            new NotFoundResponse('Question of given id is not found').send(res)
        }
        await questionRepo.deleteById(objectId)
        new SuccessMsgResponse('Question found and deleted').send(res)

    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }

})