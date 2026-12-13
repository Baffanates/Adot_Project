import  express  from "express"
import { isDashboardUser } from "../../../middlewares/dashboard/authorization"
import { getDoctorById, getFilteredAndSortUsers } from "../controllers/adminDoctorController"

const AdminDoctorRouter = express.Router()


AdminDoctorRouter.get('/v2/admin/doctor/get-all', isDashboardUser, getFilteredAndSortUsers)
AdminDoctorRouter.get('/v2/admin/doctor/get-by-id/:id', isDashboardUser, getDoctorById)


export default AdminDoctorRouter 