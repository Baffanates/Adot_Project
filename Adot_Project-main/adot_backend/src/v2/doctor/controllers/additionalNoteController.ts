import { ProtectedRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { BadRequestError, NotFoundError } from '../../../core/ApiError'
import { SuccessResponse } from '../../../core/ApiResponse'
import additionalNotesRepo from '../repositories/additionalNotesRepository'
import doctorPatientRepo from '../repositories/doctorPatientRepo'
import { Types } from 'mongoose'

export const createAdditionalNote = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const { note, title } = req.body
        const doctor = new Types.ObjectId(req.user._id)
        const patient = new Types.ObjectId(req.params.id)
        const isAllowed = doctorPatientRepo.getdoctorPatientInfo(doctor, patient)
        if (!isAllowed) throw new BadRequestError('You are not allowed to create additional note for this patient, it could be the patient has not accepted your invitation yet')

        const newAdditionalNote = await additionalNotesRepo.create({
            doctor: doctor,
            patient: patient,
            note: note,
            title: title,
        })
        new SuccessResponse('Additional Note created successfully', newAdditionalNote).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})

export const getAllAdditionalNotes = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const patientId  = req.params.id
        const patientObjectId = new Types.ObjectId(patientId)
        const doctorId = new Types.ObjectId(req.user._id)
        const additionalNotes = await additionalNotesRepo.findAll(doctorId, patientObjectId)
        new SuccessResponse('Additional Notes found', additionalNotes).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})

export const getAdditionalNoteById = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const id  = req.params.id
        const additionalNoteId = new Types.ObjectId(id)
        const additionalNote = await additionalNotesRepo.findById(additionalNoteId)
        if (!additionalNote) throw new NotFoundError('Additional Note not found')
        new SuccessResponse('Additional Note found', additionalNote).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})

export const updateAdditionalNote = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const { id } = req.params
        const additionalNoteId = new Types.ObjectId(id)
        const additionalNote = await additionalNotesRepo.findById(additionalNoteId)
        if (!additionalNote) throw new NotFoundError('Additional Note not found')
        if (!additionalNote.doctor.equals(req.user._id)) throw new BadRequestError('You are not authorized to update this additional note')
        additionalNote.note = req.body.note || additionalNote.note
        additionalNote.title = req.body.title || additionalNote.title
        await additionalNotesRepo.update(additionalNoteId, additionalNote)
        new SuccessResponse('Additional Note updated successfully', additionalNote).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})

export const deleteAdditionalNote = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const  id  = req.params.id
        const additionalNoteId = new Types.ObjectId(id)
        const additionalNote = await additionalNotesRepo.findById(additionalNoteId)
        if (!additionalNote) throw new NotFoundError('Additional Note not found')
        if (!additionalNote.doctor.equals(req.user._id)) throw new BadRequestError('You are not authorized to delete this additional note')
        await additionalNotesRepo.deleteById(additionalNoteId)
        new SuccessResponse('Additional Note deleted successfully', additionalNote).send(res)
    } catch (error) {
        handleErrorResponse(error, res)
    }
})
