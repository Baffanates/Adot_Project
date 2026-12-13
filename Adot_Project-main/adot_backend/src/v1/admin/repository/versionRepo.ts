import { Types } from 'mongoose'
import Version, { VersionModel} from '../model/versionModel'


async function findById(id: Types.ObjectId): Promise<Version | null> {
  return VersionModel.findOne({ _id: id }).lean().exec()
}
async function findByVersion(versionNumber: number): Promise<Version | null> {
    return VersionModel.findOne({ versionNumber: versionNumber }).lean().exec()
  }
async function create(version: Version): Promise<Version> {
const createdCategory = await VersionModel.create(version)
return createdCategory.toObject()
}

async function update(id: Types.ObjectId, updatedVersion: Version): Promise<Version | null> {
  const updated = await VersionModel.findByIdAndUpdate(id, updatedVersion, { new: true })
  return updated ? updated.toObject() : null
}


async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await VersionModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}
async function updateStatus(id: Types.ObjectId): Promise<void> {
  const currentStatus = await VersionModel.findById(id)
  await VersionModel.findByIdAndUpdate(id, { $set: { isActive: !currentStatus?.isActive } })
  
}
export default {
  findById,
  create,
  findByVersion,
  update,
  deleteById,
  updateStatus
}
