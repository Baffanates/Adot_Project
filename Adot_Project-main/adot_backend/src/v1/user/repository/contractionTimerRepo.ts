import { Types } from 'mongoose'
import { CtModel, CT } from '../model/contractionTimerModel'

async function create(ctData: any): Promise<CT> {
  const createdContraction = await CtModel.create(ctData)
  return createdContraction.toObject()
}

async function findById(id: Types.ObjectId): Promise<CT | null> {
    return CtModel.findOne({ _id: id }).lean().exec()
}

async function findAllByUser(userId: Types.ObjectId): Promise<CT[]> {
    return CtModel.find({ userId }).lean().exec()
}

async function update(id: Types.ObjectId, updatedCt: CT): Promise<CT | null> {
    const updated = await CtModel.findByIdAndUpdate(id, updatedCt, { new: true })
    return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
    const result = await CtModel.deleteOne({ _id: id })
    return result.deletedCount === 1
}

export default {
    create,
    findById,
    update,
    deleteById,
    findAllByUser
}