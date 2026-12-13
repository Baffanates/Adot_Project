import { Types } from 'mongoose'
import Weight, { WeightModel } from '../model/weightModel'

async function create(weight: Weight): Promise<Weight> {
  const createdTopic = await WeightModel.create(weight)
  return createdTopic.toObject()
}

async function findById(id: Types.ObjectId): Promise<Weight | null> {
  return WeightModel.findOne({ _id: id }).lean().exec()
}
async function findAllByUser(id: Types.ObjectId): Promise<Weight[]> {
  return findDetailedWeight({ userId: id })
}

async function findDetailedWeight(
  query: Record<string, unknown>,
): Promise<Weight[]> {
  return WeightModel.find(query).sort({ createdAt: -1 })
    .lean()
    .exec()
}

async function update(id: Types.ObjectId, updatedWeight: any): Promise<Weight | null> {
  const updated = await WeightModel.findByIdAndUpdate(id, updatedWeight, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await WeightModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

async function computeAggregate(pipeline: any[]) {
  return WeightModel.aggregate(pipeline)
}

export default {
  create,
  findById,
  update,
  deleteById,
  findAllByUser,
  computeAggregate
}
