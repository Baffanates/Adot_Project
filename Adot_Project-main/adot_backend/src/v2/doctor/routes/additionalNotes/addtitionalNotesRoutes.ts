//define route for addtional note similar to how other routes where defined
import express from 'express'
import { createAdditionalNote, getAllAdditionalNotes, getAdditionalNoteById, updateAdditionalNote, deleteAdditionalNote } from '../../controllers/additionalNoteController'
import validator from "../../../../helpers/validator"
import { isAuthorizedDoctor } from "../../../../middlewares/doctor/authorization"
import schema from './schema'


const addtionalNotesrouter = express.Router()

addtionalNotesrouter.post('/v2/notes/:id', isAuthorizedDoctor,validator(schema.add),createAdditionalNote)
addtionalNotesrouter.get('/v2/notes/:id',isAuthorizedDoctor,getAllAdditionalNotes)
addtionalNotesrouter.get('/v2/singleNote/:id',isAuthorizedDoctor, getAdditionalNoteById)
addtionalNotesrouter.put('/v2/notes/:id', isAuthorizedDoctor, validator(schema.update), updateAdditionalNote)
addtionalNotesrouter.delete('/v2/notes/:id', isAuthorizedDoctor,deleteAdditionalNote)

export default addtionalNotesrouter
