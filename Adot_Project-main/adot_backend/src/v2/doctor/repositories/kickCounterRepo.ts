import { Types } from 'mongoose'
import Kickcount, { KickCountModel} from '../../../v1/user/model/kickCounterModel'
import doctorPatients, { DoctorPatientModel } from '../models/doctorPatientModel'


async function findById(id: Types.ObjectId): Promise<Kickcount | null> {
  return KickCountModel.findOne({ _id: id }).lean().exec()
}

async function findPrivateKickById(
  id: Types.ObjectId,
): Promise<Kickcount | null> {
  return KickCountModel.findOne({ _id: id })
    .lean<Kickcount>()
    .exec()
}



async function findAllByUser(doctorId: Types.ObjectId, userId:Types.ObjectId): Promise<Kickcount[] |null> {
    const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })
    
    if (!doctorPatient) return null
    if (doctorPatient.requestStatus == false) return null
    if(!doctorPatient.sharedData) return null
    if(!doctorPatient.sharedData.kickCount) return null
    if(!doctorPatient.isConnected) return null
    return findDetailedKick({userId:userId})
  }

async function findDetailedKick(query: Record<string, unknown>): Promise<Kickcount[]> {
    const kicks: Kickcount[] = await KickCountModel.find(query).lean().exec()

    const kicksWithFlags: Kickcount[] = kicks.map(kick => {
        const flag = kick.count < 10 ? 'Low' : 'Normal'
        
        return {
            ...kick,
            flag: flag
        }
    })

    return kicksWithFlags
}


async function findKickByDateAndUserId(date: Date, userId: string): Promise<Kickcount | null> {
  return KickCountModel.findOne({ date, userId }).lean<Kickcount>().exec()
}
export default {
  findById,
  findPrivateKickById,
  findAllByUser,
  findKickByDateAndUserId
}
