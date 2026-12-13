import  express  from "express"
import { login, getAdminUserById, getAllAdminUser, searchUser, getMyProfile, updateProfile, getAllAdminUsersByRole, forgotPassword, changePassword, checkValidToken, updateRole, getFilteredUsersByStatusAndRole, deleteAccount, getFilteredAndSortUsers, fuzzySearchAdmins, fuzzySearchUsers } from "../../controllers/adminUserController"
import { canDeleteUser, isDashboardUser, isSuperAdmin } from "../../../../middlewares/dashboard/authorization"
import { getPopularCategories, getPopularInsights, getPopularTopics } from "../../controllers/contentActionController"

const AdminRouter = express.Router()


AdminRouter.post('/v1/admin/forgot-password', forgotPassword)
AdminRouter.get('/v1/admin/reset-password', checkValidToken)
AdminRouter.put('/v1/admin/change-password', changePassword)
AdminRouter.post('/v1/admin/login',login)
AdminRouter.get('/v1/admin/users/filter', isDashboardUser, getAllAdminUsersByRole)
AdminRouter.get('/v1/admin/users', isDashboardUser, getAllAdminUser)
AdminRouter.get('/v1/admin/users/search', isDashboardUser, searchUser)
AdminRouter.get('/v1/admin/profile', isDashboardUser, getMyProfile)
AdminRouter.get('/v1/admin/users/:id', isDashboardUser, getAdminUserById)
AdminRouter.put('/v1/admin/profile/update', isDashboardUser, updateProfile)
AdminRouter.put('/v1/admin/update-role', isSuperAdmin, updateRole)
AdminRouter.get('/v1/admin/users-filter-by-status-and-role', isDashboardUser,getFilteredUsersByStatusAndRole)
AdminRouter.put('/v1/admin/archive/user/:id', canDeleteUser,deleteAccount)
AdminRouter.get('/v1/admin/users-filtered-sorted', isDashboardUser,getFilteredAndSortUsers)
AdminRouter.get('/v1/admin/insights/popular', isDashboardUser,getPopularInsights )
AdminRouter.get('/v1/admin/topics/popular', isDashboardUser,getPopularTopics )
AdminRouter.get('/v1/admin/categories/popular', isDashboardUser,getPopularCategories )
AdminRouter.get('/v1/admin/dashboard/users/search', isDashboardUser,fuzzySearchAdmins)
AdminRouter.get('/v1/admin/mobile/users/search', isDashboardUser,fuzzySearchUsers)


export default AdminRouter