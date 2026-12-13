import express from "express"
import { markRead } from "../../controllers/userInsightController"
import { topicPercent } from "../../controllers/userTopicController"
import { isAuthorized } from "../../../../middlewares/user/authorization"
const progressRoute = express.Router()

progressRoute.get("/v1/read/insight/:id",isAuthorized, markRead)
progressRoute.get("/v1/percent/:id",isAuthorized, topicPercent)

export default progressRoute
