import express from 'express'
import { createJournal, getJournalById, updateJournal, deleteJournal, getAllJournals, deleteImageFromJournal, fuzzySearchJournal } from "../../controllers/journalController"
import uploader from '../../../../middlewares/uploader'
import expressupload from "express-fileupload"
import { isAuthorized } from '../../../../middlewares/user/authorization'
import { loggerMiddleware } from '../../../../middlewares/loggingMiddleware/logMiddleware'
import schema from './schema'
import validator from '../../../../helpers/validator'

const journalRouter = express.Router()

journalRouter.use(expressupload())
journalRouter.post('/v1/journal/create', isAuthorized,loggerMiddleware('Journal', false), validator(schema.journal), uploader ,createJournal)
journalRouter.get('/v1/journal/:id',  isAuthorized, loggerMiddleware('Journal', false),getJournalById)
journalRouter.put('/v1/journal/:id', isAuthorized, loggerMiddleware('Journal', false), uploader, updateJournal)
journalRouter.delete('/v1/journal/:id', isAuthorized, loggerMiddleware('Journal', false), deleteJournal)
journalRouter.post('/v1/journal/search', isAuthorized,loggerMiddleware('Journal', true), fuzzySearchJournal)
journalRouter.get('/v1/journal', isAuthorized, loggerMiddleware('Journal', false),  getAllJournals)
journalRouter.post('/v1/journal/image', isAuthorized,loggerMiddleware('Journal', false), deleteImageFromJournal)

export default journalRouter
