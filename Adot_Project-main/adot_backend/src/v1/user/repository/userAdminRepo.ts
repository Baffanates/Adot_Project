import { Types } from 'mongoose'
import KeystoreRepo from './keystoreRepo'
import Keystore from '../model/keystoreModel'
import AdminUser, { AdminUserModel } from '../../admin/model/adminUserModel'
import User, { UserModel } from '../model/userModel'

async function exists(id: Types.ObjectId): Promise<boolean> {
  const user = await AdminUserModel.exists({ _id: id, status: true })
  return user !== null && user !== undefined
}

async function findById(id: Types.ObjectId): Promise<AdminUser | null> {
  return AdminUserModel.findOne({ _id: id })
    .lean()
    .exec()
}

async function findByEmail(email: string): Promise<AdminUser | null> {
  return AdminUserModel.findOne({ email: email })
    .select(
      '+email +password +role',
    )
    .lean()
    .exec()
}

async function findByPhone(phone: string): Promise<AdminUser | null> {
  return AdminUserModel.findOne({ phoneNumber: phone })
    .select(
      '+email +password +role',
    )
    .lean()
    .exec()
}

async function findAll(): Promise<AdminUser[]> {
  return findDetailedUsers()
}
async function findDetailedUsers(
): Promise<AdminUser[]> {
  return AdminUserModel.find()
    .lean()
    .exec()
}

async function create(
  user: AdminUser,
  accessTokenKey: string,
  refreshTokenKey: string,
): Promise<{ user: AdminUser; keystore: Keystore }> {
  const now = new Date()

  user.createdAt = user.updatedAt = now
  const createdUser = await AdminUserModel.create(user)
  const keystore = await KeystoreRepo.createAdmin(
    createdUser,
    accessTokenKey,
    refreshTokenKey,
  )
  return {
    user: { ...createdUser.toObject(), role: user.role },
    keystore: keystore,
  }
}

async function search(query: string): Promise<AdminUser[]> {
  return AdminUserModel.find({ $text: { $search: query } })
    .lean()
    .exec()
}
async function findPrivateProfileById(
  id: Types.ObjectId,
): Promise<any> {
  return AdminUserModel.findOne({ _id: id }, {password:0}).lean().exec()
}

async function updateInfo(user: AdminUser): Promise<any> {
  user.updatedAt = new Date()
  return AdminUserModel.updateOne({ _id: user._id }, { $set: { ...user } })
}

async function getAdminUsers(): Promise<{ verified: AdminUser[]; notVerified: AdminUser[] }> {
  try {
    const verifiedAdmins = await AdminUserModel.find({ isVerified: true })
    const notVerifiedAdmins = await AdminUserModel.find({ isVerified: false })

    return { verified: verifiedAdmins, notVerified: notVerifiedAdmins }
  } catch (error) {
    throw new Error('Error fetching admin users')
  }
}

async function findByRole(role: string): Promise<AdminUser[] | null> {
  return AdminUserModel.find({ role: role })
    .lean()
    .exec()
}

interface FilterOptions {
  sortCreatedAt?: 'asc' | 'desc';
  sortAlphabetical?: 'asc' | 'desc';
  roleFilter?: 'All' | 'Admin' | 'Super Admin' | 'Content Manager';
}

interface FilterOptions {
  status?: 'Pending' | 'Archived' | 'Active';
  roleFilter?: 'All' | 'Admin' | 'Super Admin' | 'Content Manager';
}
const findFilteredByStatusAndRole = async (options: FilterOptions): Promise<AdminUser[] | null> => {
  const users: AdminUser[] | null = await AdminUserModel.find().lean().exec()

  let filteredUsers = [...users]

  const { status, roleFilter } = options

  if (status) {
    switch (status) {
      case 'Pending':
        filteredUsers = filteredUsers.filter((user) => user.isVerified === false)
        break
      case 'Archived':
        filteredUsers = filteredUsers.filter((user) => user.isActive === false)
        break
      case 'Active':
        filteredUsers = filteredUsers.filter((user) => user.isActive === true)
        break
      default:
        filteredUsers = filteredUsers.filter((user) => user.isActive === true)
        break
    }
  }

  if (roleFilter && roleFilter !== 'All') {
    filteredUsers = filteredUsers.filter((user) => user.role === roleFilter)
  }

  return filteredUsers
}

const findFilteredAndSorted = async (
  options: FilterOptions1,
  pageNumber: number,
  limit: number
) => {
  const { sortBy, sortOrder, status, role, searchQuery } = options
  const skipValue = Math.max(0, limit * (pageNumber - 1))

  let query = AdminUserModel.find()

  if (status && Array.isArray(status) && status.length > 0) {
    const statusFilters = status.map((s) => {
      switch (s) {
        case 'Archived':
          return { isActive: false }
        case 'Pending':
          return { isVerified: false, isActive: true }
        case 'Active':
          return { isActive: true, isVerified: true }
        default:
          return { isActive: true, isVerified: true }
      }
    })
    query = query.or(statusFilters)
  }

  if (role && Array.isArray(role) && role.length > 0) {
    query = query.where('role').in(role)
  }
  
  if (searchQuery) {
    const searchFilter = [
      { firstName: { $regex: new RegExp(searchQuery.trim(), 'i') } },
      { lastName: { $regex: new RegExp(searchQuery.trim(), 'i') } },
      { title: { $regex: new RegExp(searchQuery.trim(), 'i') } },
      { bio: { $regex: new RegExp(searchQuery.trim(), 'i') } },
    ]
    query = query.and([{ $or: searchFilter }])
  }



  const users: AdminUser[] = await query.lean().exec()


  if (sortBy === 'name') {
    users.sort((a, b) => {
      if (sortOrder === 'asc') {
        return a.firstName.localeCompare(b.firstName, undefined, { sensitivity: 'base' })
      } else {
        return b.firstName.localeCompare(a.firstName, undefined, { sensitivity: 'base' })
      }
    })
  } else if (sortBy === 'role') {
    users.sort((a, b) => {
      if (sortOrder === 'asc') {
        return a.role.localeCompare(b.role, undefined, { sensitivity: 'base' })
      } else {
        return b.role.localeCompare(a.role, undefined, { sensitivity: 'base' })
      }
    })
  } else if (sortBy === 'date') {
    users.sort((a, b) => (sortOrder === 'asc' ? a.createdAt.getTime() - b.createdAt.getTime() : b.createdAt.getTime() - a.createdAt.getTime()))
  }
  const paginated = users.slice(skipValue, skipValue + limit)
  const userCount = users.length
  return { users: paginated, count: userCount }
}

interface FilterOptions1 {
  sortBy?: 'name' | 'date' | 'role';
  sortOrder?: 'asc' | 'desc';
  status?: 'Pending' | 'Archived' | 'Active' | string[];
  role?: 'Admin' | 'Super Admin' | 'Content Manager' | string[];
  searchQuery?: string
}
async function fuzzySearchAdmins(query: string): Promise<AdminUser[]> {
  try {
    return AdminUserModel.find({
      $or: [
        { 'firstName': { $regex: new RegExp(query, 'i') } },
        { 'lastName': { $regex: new RegExp(query, 'i') } },
      ],
    }).lean().exec()
  } catch (error) {
    throw new Error('Error fetching user')
  }
}

async function fuzzySearchUsers(query: string): Promise<User[]> {
  try {
    return UserModel.find({
      $or: [
        { 'firstName': { $regex: new RegExp(query, 'i') } },
        { 'lastName': { $regex: new RegExp(query, 'i') } },
      ],
    }).lean().exec()
  } catch (error) {
    throw new Error('Error fetching user')
  }
}
export default {
  exists,
  findById,
  findByEmail,
  findByPhone,
  create,
  findAll,
  getAdminUsers,
  search,
  findPrivateProfileById,
  updateInfo,
  findByRole,
  findFilteredByStatusAndRole,
  findFilteredAndSorted,
  fuzzySearchAdmins,
  fuzzySearchUsers
}
