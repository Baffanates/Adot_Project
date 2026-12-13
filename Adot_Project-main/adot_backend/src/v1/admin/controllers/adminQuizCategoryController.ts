import { ProtectedRequest } from 'app-request'
import mongoose from 'mongoose'
import cloudinary from '../../../config/cloudinary'
import { NotFoundResponse, SuccessResponse } from '../../../core/ApiResponse'
import quizCategoryRepo from '../repository/adminQuizCategoryRepo'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'


export const addRelatedCategory = asyncHandler(async (req: ProtectedRequest, res) => {
    let cloudinaryImage = null
    if (req.file) {
        cloudinaryImage = await cloudinary.uploader.upload(req.file.path, {
            folder: 'Quiz Category Images',
            use_filename: true,
        })
    }
    const url = cloudinaryImage ? cloudinaryImage.secure_url : ''
    const processedData = {
        titles: req.body.titles,
        imageUrl: url
    }
    try {
        const createdQuizCategory = await quizCategoryRepo.create(processedData)

        new SuccessResponse('Quiz category has been created', createdQuizCategory).send(res)

    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }
})

export const updateCategory = asyncHandler(async (req: ProtectedRequest, res) => {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const QuizCategory = await quizCategoryRepo.findById(objectId)
    
    if (!QuizCategory) return new NotFoundResponse('Could not find quiz category').send(res)
    
    try {
        if (req.file) {
            const cloudinaryImage = await cloudinary.uploader.upload(req.file.path, {
                folder: '/Adot/Question/Images',
                use_filename: true,
            }); QuizCategory.imageUrl = cloudinaryImage?.secure_url
        }
        if (req.body.titles) QuizCategory.titles = req.body.titles

        await quizCategoryRepo.updateInfo(QuizCategory)

        return new SuccessResponse('Quiz category updated successfully', QuizCategory).send(res)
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
export const findAllCategory = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const pageNumber = parseInt(req.query.pageNumber as string)
        const limit = parseInt(req.query.limit as string)

        const filterOptions: FilterOptions = {
            sortBy: req.query.sortBy as 'name' | 'date',
            sortOrder: req.query.sortOrder as 'asc' | 'desc',
            searchQuery: req.query.keyword as string
        }
        
        const categories = await quizCategoryRepo.findAllCategories(filterOptions, pageNumber, limit)
        new SuccessResponse('categories found', categories).send(res)
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }
})

export const deleteCategory = asyncHandler(async (req: ProtectedRequest, res) => {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    try {
        const quizCategory = await quizCategoryRepo.findById(objectId)
        if (!quizCategory) {
            new NotFoundResponse('Quiz Category of given id is not found').send(res)
        }
        await quizCategoryRepo.deleteById(objectId)
        new SuccessResponse('Quiz Category Found and Deleted', quizCategory).send(res)
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }

})