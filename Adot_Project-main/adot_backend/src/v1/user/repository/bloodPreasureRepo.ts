import { Types } from 'mongoose'
import BP, { BpModel } from '../model/bloodPressureModel'

async function create(bp: BP): Promise<BP> {
  const createdTopic = await BpModel.create(bp)
  return createdTopic.toObject()
}

async function findById(id: Types.ObjectId): Promise<BP | null> {
  return BpModel.findOne({ _id: id }).lean().exec()
}
async function findAllByUser(id: Types.ObjectId): Promise<BP[]> {
  return findDetailedBp({ userId: id })
}

async function findDetailedBp(
  query: Record<string, unknown>,
): Promise<BP[]> {
  return BpModel.find(query).sort({ createdAt: -1 })
    .lean()
    .exec()
}

async function update(id: Types.ObjectId, updatedBp: any): Promise<BP | null> {
  const updated = await BpModel.findByIdAndUpdate(id, updatedBp, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await BpModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

async function computeAggregate(pipeline: any[]) {
  return BpModel.aggregate(pipeline)
}

export default {
  create,
  findById,
  update,
  deleteById,
  findAllByUser,
  computeAggregate
}
