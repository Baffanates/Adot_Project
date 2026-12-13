import { Types } from "mongoose"
import doctorPatients, { DoctorPatientModel } from "../../doctor/models/doctorPatientModel"

async function updateRequestStatus(user: doctorPatients, docId: Types.ObjectId): Promise<any> {
  user.updatedAt = new Date()
  await DoctorPatientModel.updateOne({ _id: docId }, { $set: { ...user } }).lean().exec()
  return user
}

async function findMyDoctors(id: Types.ObjectId): Promise<doctorPatients[]> {
  return DoctorPatientModel.find({ patient: id }).populate('doctor')
    .sort({ requestStatus: 1, createdAt: -1 })
    .lean()
    .exec()
}

async function findMyDoctorById(patientId: Types.ObjectId, doctorId: Types.ObjectId): Promise<doctorPatients | null> {
  return DoctorPatientModel.findOne({ patient: patientId, doctor: doctorId }).populate('doctor')
    .lean()
    .exec()
}
async function findById(id: Types.ObjectId): Promise<doctorPatients | null> {
  return DoctorPatientModel.findOne({ _id: id }).lean().exec()
}
export default {
  updateRequestStatus,
  findMyDoctors,
  findById,
  findMyDoctorById
}