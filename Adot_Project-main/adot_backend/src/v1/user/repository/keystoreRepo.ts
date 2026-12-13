import { Types } from 'mongoose'
import Keystore, { KeystoreModel } from '../model/keystoreModel'
import User from '../model/userModel'
import AdminUser from '../../admin/model/adminUserModel'
import Doctors from '../../../v2/doctor/models/doctorModel'


async function findforKey(client: User, key: string): Promise<Keystore | null> {
  return KeystoreModel.findOne({
    client: client,
    primaryKey: key,
    status: true,
  })
    .lean()
    .exec()
}

async function findforAdminKey(client: AdminUser, key: string): Promise<Keystore | null> {
  return KeystoreModel.findOne({
    client: client,
    primaryKey: key,
    status: true,
  })
    .lean()
    .exec()
}

async function findforDoctorKey(client: Doctors, key: string): Promise<Keystore | null> {
  return KeystoreModel.findOne({
    client: client,
    primaryKey: key,
    status: true,
  })
    .lean()
    .exec()
}

async function remove(id: Types.ObjectId): Promise<Keystore | null> {
  return KeystoreModel.findByIdAndDelete(id).lean().exec()
}

async function removeAllForClient(client: User) {
  return KeystoreModel.deleteMany({ client: client }).exec()
}

async function removeAllForAdminClient(client: AdminUser) {
  return KeystoreModel.deleteMany({ client: client }).exec()
}

async function find(
  client: User,
  primaryKey: string,
  secondaryKey: string,
): Promise<Keystore | null> {
  return KeystoreModel.findOne({
    client: client,
    primaryKey: primaryKey,
    secondaryKey: secondaryKey,
  })
    .lean()
    .exec()
}

async function findAdmin(
  client: AdminUser,
  primaryKey: string,
  secondaryKey: string,
): Promise<Keystore | null> {
  return KeystoreModel.findOne({
    client: client,
    primaryKey: primaryKey,
    secondaryKey: secondaryKey,
  })
    .lean()
    .exec()
}

async function create(
  client: User,
  primaryKey: string,
  secondaryKey: string,
): Promise<Keystore> {
  const now = new Date()
  const keystore = await KeystoreModel.create({
    client: client,
    primaryKey: primaryKey,
    secondaryKey: secondaryKey,
    createdAt: now,
    updatedAt: now,
  })
  return keystore.toObject()
}

async function createAdmin(
  client: AdminUser,
  primaryKey: string,
  secondaryKey: string,
): Promise<Keystore> {
  const now = new Date()
  const keystore = await KeystoreModel.create({
    client: client,
    primaryKey: primaryKey,
    secondaryKey: secondaryKey,
    createdAt: now,
    updatedAt: now,
  })
  return keystore.toObject()
}

async function createDoctor(
  client: Doctors,
  primaryKey: string,
  secondaryKey: string,
): Promise<Keystore> {
  const now = new Date()
  const keystore = await KeystoreModel.create({
    client: client,
    primaryKey: primaryKey,
    secondaryKey: secondaryKey,
    createdAt: now,
    updatedAt: now,
  })
  return keystore.toObject()
}

export default {
  findforKey,
  remove,
  removeAllForClient,
  find,
  create,
  createAdmin,
  findforAdminKey,
  findAdmin,
  createDoctor,
  removeAllForAdminClient,
  findforDoctorKey
}