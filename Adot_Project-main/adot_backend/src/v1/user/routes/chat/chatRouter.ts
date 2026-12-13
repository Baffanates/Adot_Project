import { Router } from "express"
import {userChat} from "../../controllers/chatController"
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'

const chatRouter = Router()

chatRouter.post("/v1/chat", isAuthorized,loggerMiddleware('Chat', false),userChat)


export default chatRouter