import { Router } from 'express'
import { createConversation, getAllConversation, getConversationMessages, getUserConversationMessages } from '../controller/conversationController'
import { isAuthorizedCombined } from '../../../middlewares/doctor/authorization'
import { isAuthorized } from '../../../middlewares/user/authorization'
const conversationRouter = Router()

conversationRouter.post('/v2/chat/conversation/:id', isAuthorizedCombined, createConversation)
conversationRouter.get('/v2/chat/conversation/:id', isAuthorizedCombined, getConversationMessages)
conversationRouter.get('/v2/chat/conversation', isAuthorizedCombined, getAllConversation)
conversationRouter.get('/v2/chat/user/conversation', isAuthorized, getUserConversationMessages)

export default conversationRouter
