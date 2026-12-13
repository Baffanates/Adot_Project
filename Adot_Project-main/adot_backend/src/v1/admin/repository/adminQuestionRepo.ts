import { Types } from 'mongoose'
import Question, { QuestionModel } from '../model/QuestionModel'


async function create(quizQuestion: Partial<Question>): Promise<Question> {
    const createdCategory = await QuestionModel.create(quizQuestion)
    return createdCategory.toObject()
}

async function update(id: Types.ObjectId, updatedQuestion: Partial<Question>): Promise<Question | null> {
    const updated = await QuestionModel.findByIdAndUpdate(id, updatedQuestion, { new: true })
    return updated ? updated.toObject() : null
}
interface FilterOptions {
    sortBy?: 'name' | 'date';
    sortOrder?: 'asc' | 'desc';
    searchQuery: string
}

interface QuestionResult {
    questions: Question[];
    count: number;
}
async function findAllQuestions(options: FilterOptions, pageNumber: number, limit: number): Promise<QuestionResult> {
    let query = QuestionModel.find()
    const { sortBy, sortOrder, searchQuery } = options
    const skipValue = Math.max(0, limit * (pageNumber - 1))

    if (searchQuery !== '') {
        query = query.or([
            { 'question.English': { $regex: new RegExp(searchQuery, 'i') } },
            { 'choices.choiceA.English': { $regex: new RegExp(searchQuery, 'i') } },
            { 'choices.choiceB.English': { $regex: new RegExp(searchQuery, 'i') } },
            { 'choices.choiceC.English': { $regex: new RegExp(searchQuery, 'i') } },
            { 'choices.choiceD.English': { $regex: new RegExp(searchQuery, 'i') } },
        ])
    }

    if (sortBy && sortBy === 'name') {
        query = query.sort({ 'question.English': sortOrder === 'asc' ? 1 : -1 })
    }

    else if (sortBy && sortBy === 'date') {
        query = query.sort({ createdAt: sortOrder === 'asc' ? 1 : -1 })
    }


    const questions = await query.lean().exec()

    const count = questions.length

    const paginated = questions.slice(skipValue, skipValue + limit)

    return { questions: paginated, count }

}

async function findById(id: Types.ObjectId): Promise<Question | null> {
    return QuestionModel.findOne({ _id: id }).lean().exec()
}

async function findByCategory(id: Types.ObjectId): Promise<Question[] | null> {
    return QuestionModel.find({relatedCategory: id}).lean().exec()
}

async function deleteById(id: Types.ObjectId): Promise<any> {
    const result = await QuestionModel.deleteOne({ _id: id })
    return result.deletedCount === 1
}

async function updateInfo(question: Question): Promise<any> {
    question.updatedAt = new Date()
    return QuestionModel.updateOne({ _id: question._id }, { $set: { ...question } })
      .lean()
      .exec()
  }

export default {
    create,
    findAllQuestions,
    findById,
    update,
    deleteById,
    findByCategory,
    updateInfo
}