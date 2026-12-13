import { Types } from 'mongoose'
import { CtModel, CT } from '../../../v1/user/model/contractionTimerModel'
import doctorPatients, { DoctorPatientModel } from '../models/doctorPatientModel'



async function findById(id: Types.ObjectId): Promise<CT | null> {
    return CtModel.findOne({ _id: id }).lean().exec()
}

async function findAllByUser(doctorId: Types.ObjectId, userId:Types.ObjectId): Promise<CT[] | null> {
    const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })
    
    if (!doctorPatient) return null
    if (doctorPatient.requestStatus == false) return null
    if(!doctorPatient.sharedData) return null
    if(!doctorPatient.sharedData.contractionTimer) return null
    if (!doctorPatient.isConnected) return null
    
    return CtModel.find({ userId: userId }).lean().exec()
}


export default {
    findById,
    findAllByUser
}