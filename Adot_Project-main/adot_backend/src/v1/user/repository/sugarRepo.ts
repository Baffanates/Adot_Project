import { Types } from 'mongoose'
import Sugar, { SugarModel} from '../model/sugarModel'

async function create(sugar: Sugar): Promise<Sugar> {
  const createdSugar = await SugarModel.create(sugar)
  return createdSugar.toObject()
}

async function findById(id: Types.ObjectId): Promise<Sugar | null> {
  return SugarModel.findOne({ _id: id }).lean().exec()
}
async function findAllByUser(id:Types.ObjectId): Promise<Sugar[]> {
  return findDetailedSugar({userId:id})
}

async function findDetailedSugar(
  query: Record<string, unknown>,
): Promise<Sugar[]> {
  return SugarModel.find(query).sort({ createdAt: -1 })
    .lean()
    .exec()
}
  
async function update(id: Types.ObjectId, updatedWeight: any): Promise<Sugar | null> {
  const updated = await SugarModel.findByIdAndUpdate(id, updatedWeight, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await SugarModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

async function computeAggregate(pipeline: any[]) {
  return SugarModel.aggregate(pipeline)
}

export default {
  create,
  findById,
  update,
  deleteById,
  findAllByUser,
  computeAggregate
}
