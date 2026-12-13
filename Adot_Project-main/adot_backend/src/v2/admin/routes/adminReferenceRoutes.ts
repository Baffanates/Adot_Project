import  express  from "express"
import { isDashboardUser } from "../../../middlewares/dashboard/authorization"
import { addReference, deleteReference, getAllReference, getReferencesById, updateReference } from "../controllers/adminReferenceControllers"
import { filterFile } from "../../../middlewares/multer"
import {  uploadReferenceFiles  } from "../../../middlewares/dashboard/bucket_image_upload"


const AdminReferenceRouter = express.Router()


AdminReferenceRouter.post('/v2/admin/ref/add', isDashboardUser, filterFile.fields([
    { name: "thumbnailImage", maxCount: 1 },
    { name: "document", maxCount: 1 }
  ]),uploadReferenceFiles, addReference)
AdminReferenceRouter.put('/v2/admin/ref/update/:id', isDashboardUser,filterFile.fields([
    { name: "thumbnailImage", maxCount: 1 },
    { name: "document", maxCount: 1 }
  ]),uploadReferenceFiles, updateReference )

AdminReferenceRouter.get('/v2/admin/ref/:id', isDashboardUser, getReferencesById)
AdminReferenceRouter.get('/v2/admin/ref', isDashboardUser, getAllReference)
AdminReferenceRouter.delete('/v2/admin/ref/:id', isDashboardUser, deleteReference)


export default AdminReferenceRouter 