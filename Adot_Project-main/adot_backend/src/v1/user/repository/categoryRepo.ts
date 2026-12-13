import { Types } from 'mongoose'
import Category, { CategoryModel } from '../../admin/model/categoryModel'

async function findAllCategoriesWithTopics(pipeline: any[]) {
  return CategoryModel.aggregate(pipeline)
}

async function findById(id: Types.ObjectId): Promise<Category | null> {
  return CategoryModel.findOne({ _id: id }).lean().exec()
}


async function fuzzySearchCategories(query: string): Promise<Category[]> {
  try {
    return CategoryModel.find({
          $or: [
            { 'versions.title': { $regex: new RegExp(query, 'i') } },
          ],
    }).lean().exec()
  } catch (error) {
    throw new Error('Error fetching categories')
  }
}
export default {
  findAllCategoriesWithTopics,
  findById,
  fuzzySearchCategories
}
