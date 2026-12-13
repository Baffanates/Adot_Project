import { Types } from 'mongoose'
import Danger, { DangerModel } from '../../user/model/dangerSignModel'

async function findAllByUser(userId: Types.ObjectId): Promise<Danger | null> {
    return DangerModel
      .findOne({ userId: userId })
      .sort({ createdAt: -1 }) 
      .lean()
      .exec()
  }
  
async function create(danger: Danger): Promise<Danger> {
    const createdDanger = await DangerModel.create(danger)
    return createdDanger.toObject()
  }


export default {
  findAllByUser,
  create
}