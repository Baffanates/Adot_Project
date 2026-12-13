import { Types } from 'mongoose'
import Session, { SessionModel } from '../model/sessionModel'

async function create(session: Session): Promise<Session> {
  const createdSession = await SessionModel.create(session)
  return createdSession.toObject()
}

async function findById(id: Types.ObjectId): Promise<Session | null> {
  return SessionModel.findOne({ _id: id }).lean().exec()
}


async function findByUser(userId: string): Promise<Session | null> {
  return SessionModel.findOne({ userId: userId })
    .lean()
    .exec()
}
  
  
async function update(id: string, updatedSession: Session): Promise<Session | null> {
  const user_tele = await findByUser(id)
  if (user_tele)
  {
    user_tele.accessToken = updatedSession.accessToken
    user_tele.refreshToken = updatedSession.refreshToken
  }

  return user_tele ? user_tele : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await SessionModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}


export default {
  create,
  findById,
  update,
  deleteById,
  findByUser,
}
