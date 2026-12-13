import { Types } from 'mongoose'
import {Medication, MedicationModel } from '../model/medicationModel'

async function create(medication: Medication): Promise<Medication> {
  const createdTopic = await MedicationModel.create(medication)
  return createdTopic.toObject()
}

async function findById(id: Types.ObjectId): Promise<Medication | null> {
  return MedicationModel.findOne({ _id: id }).lean().exec()
}
async function findAll(id: Types.ObjectId): Promise<Medication[]> {
  return findDetailedMedication({ userId: id })
}

async function findDetailedMedication(
  query: Record<string, unknown>,
): Promise<Medication[]> {
  return MedicationModel.find(query)
    .lean()
    .exec()
}

async function update(id: Types.ObjectId, updatedMedication: Medication): Promise<Medication | null> {
  const updated = await MedicationModel.findByIdAndUpdate(id, updatedMedication, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await MedicationModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}



export default {
  create,
  findById,
  findAll,
  update,
  deleteById,
}
