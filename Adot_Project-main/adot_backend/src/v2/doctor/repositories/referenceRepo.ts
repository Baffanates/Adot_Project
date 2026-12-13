import { Types } from "mongoose"
import { IReferences, ReferenceModel } from "../../admin/models/referenceModel"


async function getAllReferences(): Promise<IReferences[]>{
    const references= await ReferenceModel.find()
    return references
}

async function getReferencesById(id:Types.ObjectId): Promise<IReferences | null>{
    const reference= await ReferenceModel.findOne({_id: id})
    return reference
}

export default {
    getAllReferences,
    getReferencesById,
    
}