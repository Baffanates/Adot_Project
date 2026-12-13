import { Types } from 'mongoose'
import FunFact, { FunFactModel } from '../model/funfactModel'

async function create(funFact: FunFact): Promise<FunFact> {
  const createdFunFact = await FunFactModel.create(funFact)
  return createdFunFact.toObject()
}

async function findById(id: Types.ObjectId): Promise<FunFact | null> {
  return FunFactModel.findOne({ _id: id })
    .select({ _id: 1, category: 1, trimester: 1, day: 1, text: 1 })
    .lean()
    .exec()
}

async function update(id: Types.ObjectId, updatedFunFact: FunFact): Promise<FunFact | null> {
  const updated = await FunFactModel.findByIdAndUpdate(id, updatedFunFact, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await FunFactModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

async function bulkCreate(funFacts: FunFact[]): Promise<FunFact[]> {
  const createdFunFacts = await FunFactModel.insertMany(funFacts)
  return createdFunFacts.map((funFact) => funFact.toObject())
}

async function findByPregnancyDay(pregnancyDay: number): Promise<FunFact | null> {
  return FunFactModel.findOne({ day: pregnancyDay })
    .select({ _id: 1, category: 1, trimester: 1, day: 1,  text: 1 })
    .lean()
    .exec()
}

export default {
  create,
  findById,
  update,
  deleteById,
  bulkCreate,
  findByPregnancyDay,
}
