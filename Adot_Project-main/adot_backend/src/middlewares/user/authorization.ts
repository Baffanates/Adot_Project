import { Response, NextFunction } from 'express'
import { ProtectedRequest } from 'app-request'
import validator, { ValidationSource } from '../../helpers/validator'
import { getAccessToken, validateTokenData } from '../../auth/authUtils'
import { TokenExpiredError } from '../../core/ApiError'
import UserRepo from '../../v1/user/repository/userRepo'
import KeystoreRepo from '../../v1/user/repository/keystoreRepo'
import schema from './schema'
import JWT from '../../core/JWT'
import { Types } from 'mongoose'
import { AuthFailureResponse } from '../../core/ApiResponse'
import { AccessTokenErrorResponse } from '../../core/ApiResponse'


export const isAuthorized = async (req: ProtectedRequest, res: Response, next: NextFunction) => {
        try {
    
            await validator(schema.auth, ValidationSource.HEADER)(req, res, async (error) => {
                if (error) {
                    return next(new AuthFailureResponse(error).send(res))
                }})

            req.accessToken = getAccessToken(req.headers.authorization)
            const payload = await JWT.validate(req.accessToken)
            validateTokenData(payload)

    
            const user = await UserRepo.findById(new Types.ObjectId(payload.sub))
            if (!user) return next(new AuthFailureResponse('User not registered').send(res))
            req.user = user
    
            const keystore = await KeystoreRepo.findforKey(req.user, payload.prm)
            if (!keystore)
                next(new AuthFailureResponse('Invalid access token').send(res))
            req.keystore = keystore
            return next()
        } catch (e) {
            if (e instanceof TokenExpiredError) return next( new AccessTokenErrorResponse(e.message).send(res))
            return next(e)
        }
    }
