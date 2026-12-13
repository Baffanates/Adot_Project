import User from '../model/userModel'
import AdminUser from '../../admin/model/adminUserModel'
import _ from 'lodash'
import Doctors from '../../../v2/doctor/models/doctorModel'

export const enum AccessMode {
  LOGIN = 'LOGIN',
  SIGNUP = 'SIGNUP',
}

export async function getUserData(user: User) {
  const data = _.pick(user, ['_id', 'name', 'roles, profileImage'])
  return data
}

export async function getAdminUserData(user: AdminUser) {
  const data = _.pick(user, ['_id', 'name', 'roles, profileImage'])
  return data
}
export async function getDoctorUserData(user: Doctors) {
  const data = _.pick(user, ['_id', 'name', 'profileImage'])
  return data
}