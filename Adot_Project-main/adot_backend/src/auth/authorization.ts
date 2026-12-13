import express from 'express'
import { ProtectedRequest } from 'app-request'
import UserRepo from '../v1/user/repository/userRepo'
import {
  AuthFailureError,
  AccessTokenError,
  TokenExpiredError,
} from '../core/ApiError'
import JWT from '../core/JWT'
import KeystoreRepo from '../v1/user/repository/keystoreRepo'
import { Types } from 'mongoose'
import { getAccessToken, validateTokenData } from './authUtils'
import validator, { ValidationSource } from '../helpers/validator'
import schema from './schema'
import asyncHandler from '../helpers/asyncHandler'
import userAdminRepo from '../v1/user/repository/userAdminRepo'

const router = express.Router()

export default router.use(
  validator(schema.auth, ValidationSource.HEADER),
  asyncHandler(async (req: ProtectedRequest, res, next) => {
    req.accessToken = getAccessToken(req.headers.authorization) 

    try {
      const payload = await JWT.validate(req.accessToken)
      
      validateTokenData(payload)

      const user = await UserRepo.findById(new Types.ObjectId(payload.sub))
      
      if (!user) throw new AuthFailureError('User not registered')
      req.user = user
      const keystore = await KeystoreRepo.findforKey(req.user, payload.prm)
      if (!keystore) throw new AuthFailureError('Invalid access token')
      req.keystore = keystore

      return next()
    } catch (e) {
      if (e instanceof TokenExpiredError) throw new AccessTokenError(e.message)
      throw e
    }
  }),
)


export const allowContentManagement = router.use(
  validator(schema.auth, ValidationSource.HEADER),
  asyncHandler(async (req: ProtectedRequest, res, next) => {
    req.accessToken = getAccessToken(req.headers.authorization)

    try {
      const payload = await JWT.validate(req.accessToken)
      validateTokenData(payload)

      const user = await userAdminRepo.findById(new Types.ObjectId(payload.sub))
      
      if (!user) throw new AuthFailureError('User not registered')
 
      req.user = user

      const keystore = await KeystoreRepo.findforKey(req.user, payload.prm)
      if (!keystore) throw new AuthFailureError('Invalid access token')
      req.keystore = keystore

      if (req.user.role === 'ContentManager' || req.user.role === 'Admin' || req.user.role === 'Super Admin') {
        return next()
      } else {
        throw new AuthFailureError('You are not authorized to access this resource')
      }
    } catch (e) {
      if (e instanceof TokenExpiredError) throw new AccessTokenError(e.message)
      throw e
    }
  }),
)


export const allowUserManagement = router.use(
  validator(schema.auth, ValidationSource.HEADER),
  asyncHandler(async (req: ProtectedRequest, res, next) => {
    req.accessToken = getAccessToken(req.headers.authorization)

    try {
      const payload = await JWT.validate(req.accessToken)
      validateTokenData(payload)

      const user = await userAdminRepo.findById(new Types.ObjectId(payload.sub))
      if (!user) throw new AuthFailureError('User not registered')
      req.user = user

      const keystore = await KeystoreRepo.findforKey(req.user, payload.prm)
      if (!keystore) throw new AuthFailureError('Invalid access token')
      req.keystore = keystore

      if (req.user.role === 'Super Admin') {
        return next()
      } else {
        throw new AuthFailureError('You are not authorized to access this resource')
      }
    } catch (e) {
      if (e instanceof TokenExpiredError) throw new AccessTokenError(e.message)
      throw e
    }
  }),
)

