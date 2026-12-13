//set of routes that utilizes the message controller and make use of the authorizedCombined middleware as well
import { Router } from 'express'
import { addMessage } from '../controller/messageController'
import { isAuthorizedCombined } from '../../../middlewares/doctor/authorization'
const messageRouter = Router()

messageRouter.post('/v2/chat/message/:id', isAuthorizedCombined, addMessage)

export default messageRouter
