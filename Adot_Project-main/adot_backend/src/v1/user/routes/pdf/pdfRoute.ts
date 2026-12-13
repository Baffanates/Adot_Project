/* eslint-disable @typescript-eslint/no-var-requires */
const express = require('express')
const pdfController = require('../../controller/PDFController')
import { isAuthorized } from '../../../../middlewares/user/authorization'  

const pdfRouter = express.Router()
pdfRouter.get('/v1/generate-pdf',isAuthorized, pdfController.generatePDF)

export default pdfRouter