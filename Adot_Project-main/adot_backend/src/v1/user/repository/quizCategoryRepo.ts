import { Types } from 'mongoose'
import Question, { QuestionModel } from '../../admin/model/QuestionModel'
import QuizCategory, { QuizCategoryModel} from '../../admin/model/quizCategoryModel'

async function getRandomQuestionsByCategory(categoryId: Types.ObjectId, numQuestions: number): Promise<Question[]> {
  const randomQuestions = await QuestionModel.aggregate([
  { $match: { relatedCategory:categoryId } }, 
  { $sample: { size: numQuestions } }, 
  ])
  return randomQuestions 
}

async function getRandomCategory(): Promise<QuizCategory | null> {
      const randomCategory = await QuizCategoryModel.aggregate([
        { $sample: { size: 1 } }, 
      ])
  
      return randomCategory[0] 
    }

    
export default {
    getRandomCategory,
    getRandomQuestionsByCategory
}
