import { Types } from 'mongoose'
import Sample, { SampleModel} from '../model/sampleModel'

async function create(sample: Sample): Promise<Sample> {
  const createdSample = await SampleModel.create(sample)
  return createdSample.toObject()
}

async function findById(id: Types.ObjectId): Promise<Sample | null> {
  return SampleModel.findOne({ _id: id }).lean().exec()
}

async function update(id: Types.ObjectId, updatedSample: Sample): Promise<Sample | null> {
  const updated = await SampleModel.findByIdAndUpdate(id, updatedSample, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await SampleModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

export default {
  create,
  findById,
  update,
  deleteById
}
