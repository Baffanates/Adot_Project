import express from 'express'
import { getGraphDataForActiveUsers, getGraphDataForCategory, getGraphDataForInsight, getGraphDataForRegisteredUsers, getGraphDataForTelegramActiveUsers, getGraphDataForTopic, getPopularFeatures, getStatCounts, getUsersCountByChildren, getUsersCountByage } from '../../controllers/statController'
import { isDashboardUser } from '../../../../middlewares/dashboard/authorization'
const statRouter = express.Router()

statRouter.get('/v1/admin/data/count',isDashboardUser, getStatCounts)
statRouter.get('/v1/admin/graph/category', isDashboardUser, getGraphDataForCategory)
statRouter.get('/v1/admin/graph/topic', isDashboardUser, getGraphDataForTopic)
statRouter.get('/v1/admin/graph/insight', isDashboardUser, getGraphDataForInsight)
statRouter.get('/v1/admin/graph/users/active', isDashboardUser, getGraphDataForActiveUsers)
statRouter.get('/v1/admin/graph/users/registered', isDashboardUser, getGraphDataForRegisteredUsers)
statRouter.get('/v1/admin/graph/children', isDashboardUser,getUsersCountByChildren)
statRouter.get('/v1/admin/graph/age', isDashboardUser,getUsersCountByage)
statRouter.get('/v1/admin/graph/telegram/active-users', isDashboardUser,getGraphDataForTelegramActiveUsers)
statRouter.get('/v1/admin/popular/features', isDashboardUser, getPopularFeatures)


export default statRouter