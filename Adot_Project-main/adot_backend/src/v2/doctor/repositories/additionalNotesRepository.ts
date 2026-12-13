//import the additionalNOtes inteface and that will define the type for each model
import { Types } from 'mongoose'
import { IAdditionalNotes, AdditionalNotesModel } from '../models/additionalNotesModel'

async function create(additionalNotes: IAdditionalNotes): Promise<IAdditionalNotes> {
    const createdAdditionalNotes = await AdditionalNotesModel.create(additionalNotes)
    return createdAdditionalNotes.toObject()
}

async function findAll(doctorId: Types.ObjectId, userId: Types.ObjectId): Promise<IAdditionalNotes[]> {
    return AdditionalNotesModel.find({ doctor: doctorId, patient: userId }).lean().exec()
}

async function findById(id: Types.ObjectId): Promise<IAdditionalNotes | null> {
    return AdditionalNotesModel.findOne({ _id: id }).lean().exec()
}

async function update(id: Types.ObjectId, additionalNotes: IAdditionalNotes): Promise<any | null> {
    const updatedAdditionalNotes = await AdditionalNotesModel.updateOne({ _id: id }, { $set: { ...additionalNotes } }).lean().exec()
    if (!updatedAdditionalNotes) {
        return null
    }
    return updatedAdditionalNotes
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
    const result = await AdditionalNotesModel.deleteOne({ _id: id })
    return result.deletedCount === 1
}

export default {
    create,
    findAll,
    findById,
    update,
    deleteById
}
