import { Types } from 'mongoose'
import Kickcount, { KickCountModel} from '../model/kickCounterModel'

async function create(kick: Kickcount): Promise<Kickcount> {
  const createdKick = await KickCountModel.create(kick)
  return createdKick.toObject()
}

async function findById(id: Types.ObjectId): Promise<Kickcount | null> {
  return KickCountModel.findOne({ _id: id }).lean().exec()
}

async function update(id: Types.ObjectId, updatedKick: Kickcount): Promise<Kickcount | null> {
  const updated = await KickCountModel.findByIdAndUpdate(id, updatedKick, { new: true })
  return updated ? updated.toObject() : null
}
async function updateInfo(kick: Kickcount): Promise<any> {
  return KickCountModel.updateOne({ _id: kick._id }, { $set: { ...kick } })
    .lean()
    .exec()
}
async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await KickCountModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

async function findPrivateKickById(
  id: Types.ObjectId,
): Promise<Kickcount | null> {
  return KickCountModel.findOne({ _id: id })
    .lean<Kickcount>()
    .exec()
}
async function getAll(): Promise<Kickcount[]> {
  return await KickCountModel.find({}).lean().exec()
}


async function findAllByUser(id:Types.ObjectId): Promise<Kickcount[]> {
    return findDetailedKick({userId:id})
  }
  
  async function findDetailedKick(
    query: Record<string, unknown>,
  ): Promise<Kickcount[]> {
    return KickCountModel.find(query)
      .lean()
      .exec()
  }

async function computeAggregate(pipeline: any[]) {
  return KickCountModel.aggregate(pipeline)
}
async function findKickByDateAndUserId(date: Date, userId: string): Promise<Kickcount | null> {
  return KickCountModel.findOne({ date, userId }).lean<Kickcount>().exec()
}
export default {
  create,
  findById,
  update,
  deleteById,
  getAll,
  findPrivateKickById,
  findAllByUser,
  updateInfo,
  computeAggregate,
  findKickByDateAndUserId
}
