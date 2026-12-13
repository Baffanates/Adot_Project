import { Types } from 'mongoose'
import Doctors, { DoctorModel } from '../models/doctorModel'


async function exists(id: Types.ObjectId): Promise<boolean> {
  const user = await DoctorModel.exists({ _id: id, status: true })
  return user !== null && user !== undefined
}

async function findById(id: Types.ObjectId): Promise<Doctors | null> {
  return DoctorModel.findOne({ _id: id })
    .lean()
    .exec()
}

async function findByEmail(email: string): Promise<Doctors | null> {
  return DoctorModel.findOne({ email: email })
    .lean()
    .exec()
}

async function findByPhone(phone: string): Promise<Doctors | null> {
  return DoctorModel.findOne({ phoneNumber: phone })
    .lean()
    .exec()
}

async function findAll(): Promise<Doctors[]> {
  return findDetailedUsers()
}
async function findDetailedUsers(
): Promise<Doctors[]> {
  return DoctorModel.find()
    .lean()
    .exec()
}

async function create(
  user: Doctors,
): Promise<{ user: Doctors}> {
  const now = new Date()
  user.createdAt = user.updatedAt = now
  const createdUser = await DoctorModel.create(user)
  return {
    user: { ...createdUser.toObject() },
  }
}

async function search(query: string): Promise<Doctors[]> {
  return DoctorModel.find({ $text: { $search: query } })
    .lean()
    .exec()
}
async function findPrivateProfileById(
  id: Types.ObjectId,
): Promise<Doctors | null> {
  return DoctorModel.findOne({ _id: id })
}

async function updateInfo(user: Doctors): Promise<any> {
  user.updatedAt = new Date()
  return DoctorModel.updateOne({ _id: user._id }, { $set: { ...user } })
}

async function getDoctors(): Promise<{ verified: Doctors[]; notVerified: Doctors[] }> {
  try {
    const verifiedAdmins = await DoctorModel.find({ isVerified: true })
    const notVerifiedAdmins = await DoctorModel.find({ isVerified: false })

    return { verified: verifiedAdmins, notVerified: notVerifiedAdmins }
  } catch (error) {
    throw new Error('Error fetching admin users')
  }
}
export default {
  exists,
  findById,
  findByEmail,
  findByPhone,
  create,
  findAll,
  getDoctors,
  search,
  findPrivateProfileById,
  updateInfo,
}
