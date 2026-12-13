import { Response, NextFunction } from 'express'
import { ProtectedRequest } from 'app-request'
import validator, { ValidationSource } from '../../helpers/validator'
import { getAccessToken, validateTokenData } from '../../auth/authUtils'
import { AccessTokenError, AuthFailureError, TokenExpiredError } from '../../core/ApiError'
import AdminUserRepo from '../../v1/user/repository/userAdminRepo'
import KeystoreRepo from '../../v1/user/repository/keystoreRepo'
import schema from './schema'
import JWT from '../../core/JWT'
import { Types } from 'mongoose'


export const isDashboardUser = async (req: ProtectedRequest, res: Response, next: NextFunction) => {
        try {
            await validator(schema.auth, ValidationSource.HEADER)(req, res, async (error) => {
                if (error) {
                    return next(error)
                }})
            req.accessToken = getAccessToken(req.headers.authorization)
    
            const payload = await JWT.validate(req.accessToken)
            validateTokenData(payload)
    
            const user = await AdminUserRepo.findById(new Types.ObjectId(payload.sub))
            
            if (!user) return next(new AuthFailureError('User not registered'))
            req.user = user
    
            const keystore = await KeystoreRepo.findforKey(req.user, payload.prm)
            if (!keystore) return next(new AuthFailureError('Invalid access token'))
            req.keystore = keystore
    
            if (req.user.role === 'Content Manager' || req.user.role === 'Admin' || req.user.role === 'Super Admin') {
                return next()
              } else {
                return next(new AuthFailureError('You are not authorized to access this resource'))
              }
        } catch (e) {
            if (e instanceof TokenExpiredError) return next(new AccessTokenError(e.message))
            return next(e)
        }
    }

    export const isSuperAdmin = async (req: ProtectedRequest, res: Response, next: NextFunction) => {
        try {
            await validator(schema.auth, ValidationSource.HEADER)(req, res, async (error) => {
                if (error) {
                    return next(error)
                }})
            req.accessToken = getAccessToken(req.headers.authorization)
    
            const payload = await JWT.validate(req.accessToken)
            validateTokenData(payload)
    
            const user = await AdminUserRepo.findById(new Types.ObjectId(payload.sub))
            
            if (!user) return next(new AuthFailureError('User not registered'))
            req.user = user
    
            const keystore = await KeystoreRepo.findforKey(req.user, payload.prm)
            if (!keystore) return next(new AuthFailureError('Invalid access token'))
            req.keystore = keystore
            
            if (req.user.role === 'Super Admin') {
                return next()
              } else {
                return next(new AuthFailureError('You are not authorized to access this resource'))
              }
        } catch (e) {
            if (e instanceof TokenExpiredError) return next(new AccessTokenError(e.message))
            return next(e)
        }
    }


    export const canDeleteUser = async (req: ProtectedRequest, res: Response, next: NextFunction) => {
        try {
            await validator(schema.auth, ValidationSource.HEADER)(req, res, async (error) => {
                if (error) {
                    return next(error)
                }
            })
    
            req.accessToken = getAccessToken(req.headers.authorization)
    
            const payload = await JWT.validate(req.accessToken)
            validateTokenData(payload)
    
            const user = await AdminUserRepo.findById(new Types.ObjectId(payload.sub))
    
            if (!user) {
                return next(new AuthFailureError('User not registered'))
            }
    
            req.user = user
    
            if (req.user.role === 'Super Admin' || req.params.id === req.user._id.toString()) {
                return next()
            }
    
            return next(new AuthFailureError('You are not authorized to delete this user'))
    
        } catch (e) {
            if (e instanceof TokenExpiredError) {
                return next(new AccessTokenError(e.message))
            }
    
            return next(e)
        }
    }