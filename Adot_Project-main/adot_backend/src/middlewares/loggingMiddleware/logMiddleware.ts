import { Response, NextFunction } from 'express'
import { UserLoggingModel } from '../../v1/admin/model/loggingModel'
import { ProtectedRequest } from 'app-request'
export const loggerMiddleware = (featureName: string, needPayload:boolean) => async (req: ProtectedRequest, res: Response, next: NextFunction) => {
    
    try {
        const userId = req.user._id
        const action = req.method
        let payload = ''
        if (needPayload){
            if (needPayload && Object.keys(req.body).length > 0)
            {   
                payload = JSON.stringify(req.body)}
            else {
                payload = JSON.stringify(req.query)
            } 
        }
        const loggerData = { userId, action, featureName, payload }
        res.locals.loggerData = loggerData
        const captureAfterResponse = () => {
            const { userId, action, featureName, payload } = loggerData
            const isSuccess = res.statusCode >= 200 && res.statusCode < 300
            const responseMessage = res.statusMessage
            const logEntry = new UserLoggingModel({
                userId,
                action,
                featureName,
                isSuccess,
                payload,
                responseMessage,
            })
            logEntry.save().catch(error => {
                next(error)
            })
        }

        res.once('finish', captureAfterResponse)
         next()
    } catch (error) {
         next(error)
    }
}