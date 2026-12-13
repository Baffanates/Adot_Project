import { Types } from 'mongoose'
import QuizCategory, { QuizCategoryModel } from '../model/quizCategoryModel'


async function create(quizCategory: Partial<QuizCategory>): Promise<QuizCategory> {
    const createdCategory = await QuizCategoryModel.create(quizCategory)
    return createdCategory.toObject()
}

async function update(id: Types.ObjectId, updatedCategory: Partial<QuizCategory>): Promise<QuizCategory | null> {
    const updated = await QuizCategoryModel.findByIdAndUpdate(id, updatedCategory, { new: true })
    return updated ? updated.toObject() : null
}

interface FilterOptions {
    sortBy?: 'name' | 'date';
    sortOrder?: 'asc' | 'desc';
    searchQuery: string
}

interface CategoriesResult {
    categories: QuizCategory[];
    count: number;
}

async function findAllCategories(options: FilterOptions, pageNumber: number, limit: number): Promise<CategoriesResult> {
    let query = QuizCategoryModel.find()
    const { sortBy, sortOrder, searchQuery } = options
    const skipValue = Math.max(0, limit * (pageNumber - 1))

    if (searchQuery !== '') {
        query = query.find({ 'titles.English': { $regex: new RegExp(searchQuery.trim(), 'i') } })
    }

    if (sortBy && sortBy === 'name') {
        query = query.sort({ 'titles.English': sortOrder === 'asc' ? 1 : -1 })
    }

    else if (sortBy && sortBy === 'date') {
        query = query.sort({ createdAt: sortOrder === 'asc' ? 1 : -1 })
    }

    const categories = await query.exec()

    const count = categories.length

    const paginated = categories.slice(skipValue, skipValue + limit)

    return { categories: paginated, count }

}

async function findById(id: Types.ObjectId): Promise<QuizCategory | null> {
    return QuizCategoryModel.findOne({ _id: id }).lean().exec()
}

async function deleteById(id: Types.ObjectId): Promise<any> {
    const result = await QuizCategoryModel.deleteOne({ _id: id })
    return result.deletedCount === 1
}

async function updateInfo(quizCategory: QuizCategory): Promise<any> {
    quizCategory.updatedAt = new Date()
    return QuizCategoryModel.updateOne({ _id: quizCategory._id }, { $set: { ...quizCategory } })
        .lean()
        .exec()
}

export default {
    create,
    findAllCategories,
    findById,
    update,
    deleteById,
    updateInfo
}
