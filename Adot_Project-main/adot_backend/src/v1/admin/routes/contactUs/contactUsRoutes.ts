import  express  from "express"
import { sendEmailContact } from "../../controllers/contactUsController"

const contactUsRouter = express.Router()

contactUsRouter.post('/v1/admin/contact-us', sendEmailContact)

export default contactUsRouter