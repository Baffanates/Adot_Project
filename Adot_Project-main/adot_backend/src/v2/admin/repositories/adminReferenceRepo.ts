import { Types } from "mongoose"
import { IReferences, ReferenceModel } from "../models/referenceModel"

async function addReference(reference: IReferences): Promise<IReferences>{
    const createdReference= await ReferenceModel.create(reference)
    return createdReference
}

async function getAllReferences(): Promise<IReferences[]>{
    const references= await ReferenceModel.find()
    return references
}

async function getReferencesById(id:Types.ObjectId): Promise<IReferences | null>{
    const reference= await ReferenceModel.findOne({_id: id})
    return reference
}

async function updateInfo(id: Types.ObjectId,reference: IReferences): Promise<any> {
    return await ReferenceModel.updateOne({ _id: id }, { $set: { ...reference } })
      .lean()
      .exec()
  }
async function deleteReference(id: Types.ObjectId): Promise<any> {
    return await ReferenceModel.deleteOne({ _id: id })
      .lean()
      .exec()
  }
export default {
    addReference,
    getAllReferences,
    getReferencesById,
    updateInfo,
    deleteReference
}