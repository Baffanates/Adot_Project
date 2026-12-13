import { Types } from "mongoose"
import { BpModel } from "../../../v1/user/model/bloodPressureModel"
import { SugarModel } from "../../../v1/user/model/sugarModel"
import { WeightModel } from "../../../v1/user/model/weightModel"
import doctorPatients, { DoctorPatientModel } from "../models/doctorPatientModel"

async function findLatestVitals(doctorId: Types.ObjectId, userId: Types.ObjectId) {
    let latestWeight = null
    let latestBp = null
    let latestBs = null

    const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })
    
    if (!doctorPatient) return []
    if (doctorPatient.requestStatus == false) return []
    if(!doctorPatient.sharedData) return []
    if (!doctorPatient.isConnected) return []
   
    if (doctorPatient.sharedData.weight) {
        latestWeight = await WeightModel.findOne({ userId: userId }).sort({ createdAt: -1 }).exec()
    }
    if (doctorPatient.sharedData.sugarLevel) {
        latestBs = await SugarModel.findOne({ userId: userId }).sort({ createdAt: -1 }).exec()
    }
    if (doctorPatient.sharedData.bloodPressure) {
        latestBp = await BpModel.findOne({ userId: userId }).sort({ createdAt: -1 }).exec()
    }
    return { latestWeight:latestWeight, latestBp:latestBp, latestBs:latestBs }
}

async function findWeight(doctorId: Types.ObjectId, userId: Types.ObjectId) {
    let weight = null

    const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })
    
    if (!doctorPatient) return []
    if (doctorPatient.requestStatus == false) return []
    if(!doctorPatient.sharedData) return []
    if (!doctorPatient.isConnected) return []
   
    if (doctorPatient.sharedData.weight) {
        weight = await WeightModel.find({ userId: userId }).sort({ createdAt: -1 }).exec()
    }
    return weight
}
async function findBp(doctorId: Types.ObjectId, userId: Types.ObjectId) {
    let bp = null

    const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })
    
    if (!doctorPatient) return []
    if (doctorPatient.requestStatus == false) return []
    if(!doctorPatient.sharedData) return []
    if (!doctorPatient.isConnected) return []
   
    if (doctorPatient.sharedData.bloodPressure) {
        bp = await BpModel.find({ userId: userId }).sort({ createdAt: -1 }).exec()
    }
    return bp
}
async function findBs(doctorId: Types.ObjectId, userId: Types.ObjectId) {
    let bs = null

    const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })
    
    if (!doctorPatient) return []
    if (doctorPatient.requestStatus == false) return []
    if(!doctorPatient.sharedData) return []
    if (!doctorPatient.isConnected) return []
    
   
    if (doctorPatient.sharedData.sugarLevel) {
        bs = await SugarModel.find({ userId: userId }).sort({ createdAt: -1 }).exec()
    }
    return bs
}
async function computeAggregateWeight(pipeline: any[], doctorId: Types.ObjectId, userId:Types.ObjectId) {
    const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })
    
    if (!doctorPatient) return []
    if (doctorPatient.requestStatus == false) return []
    if(!doctorPatient.sharedData) return []
    if(!doctorPatient.sharedData.weight) return []
    if (!doctorPatient.isConnected) return []
    return WeightModel.aggregate(pipeline)
  }
async function computeAggregateBp(pipeline: any[], doctorId: Types.ObjectId, userId:Types.ObjectId) {
    const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })
    
    if (!doctorPatient) return []
    if (doctorPatient.requestStatus == false) return []
    if(!doctorPatient.sharedData) return []
    if(!doctorPatient.sharedData.bloodPressure) return []
    if (!doctorPatient.isConnected) return []
    return BpModel.aggregate(pipeline)
}
async function computeAggregateBs(pipeline: any[], doctorId: Types.ObjectId, userId:Types.ObjectId) {
    const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })
    
    if (!doctorPatient) return null
    if (doctorPatient.requestStatus == false) return []
    if(!doctorPatient.sharedData) return []
    if(!doctorPatient.sharedData.sugarLevel) return []
    if (!doctorPatient.isConnected) return []
    return SugarModel.aggregate(pipeline)
}

export default {
    findLatestVitals,
    findWeight,
    findBp,
    findBs,
    computeAggregateWeight,
    computeAggregateBp,
    computeAggregateBs

}
