import { Types } from "mongoose"
import { Medication, MedicationModel } from "../../../v1/user/model/medicationModel"
import doctorPatients, { DoctorPatientModel } from "../models/doctorPatientModel"

interface FilterOptions {
  sortBy?: 'frequency';
  sortOrder?: 'asc' | 'desc';
  status?: 'Finished' | 'Active' | string[];
  taken?: 'After' | 'Before' | string[];
  searchQuery: string;
}

async function findAll(doctorId: Types.ObjectId, userId: Types.ObjectId, filterOptions: FilterOptions): Promise<Medication[] | null> {
  const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })

  if (!doctorPatient) return null
  if (doctorPatient.requestStatus == false) return null
  if (!doctorPatient.sharedData) return null
  if (!doctorPatient.sharedData.medication) return null
  
  const status = filterOptions.status
  const taken = filterOptions.taken
  const searchQuery = filterOptions.searchQuery
  let medications = await findDetailedMedication({ userId: userId }, searchQuery)

  if (status) {
    medications = medications.filter(medication => {
      if (status.includes('Finished') && status.includes('Active')) {
        return true 
      } else if (status.includes('Finished')) {
        return medication.endDate && new Date(medication.endDate) <= new Date()
      } else if (status.includes('Active')) {
        return !medication.endDate || new Date(medication.endDate) > new Date()
      }
      return true
    })
  }
  

  if (taken) {
    const takenArray = Array.isArray(taken) ? taken : [taken]
    const mappedTaken = takenArray.map(item => {
      if (item === 'After') return 'After Meal'
      if (item === 'Before') return 'Before Meal'
      return item
    })
    medications = medications.filter(medication => {
      return mappedTaken.includes(medication.mealTime)
    })
  }
  
  
  return medications
}
async function findDetailedMedication(
  query: Record<string, unknown>,
  keyword: string
): Promise<Medication[]> {
  const result = MedicationModel.find(query)
  if (keyword) {
    const regex = new RegExp(keyword, 'i')
    result.find({ name: { $regex: regex } })
  }
  return result.lean().exec()

}
async function create(medication: Medication): Promise<Medication> {
  const createdTopic = await MedicationModel.create(medication)
  return createdTopic.toObject()
}

async function isAllowed(doctorId: Types.ObjectId, userId:Types.ObjectId): Promise<boolean> {
  const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })
    
  if (!doctorPatient) return false
  if (doctorPatient.requestStatus == false) return false
  return true
}
async function findById(id: Types.ObjectId): Promise<Medication | null> {
  return MedicationModel.findOne({ _id: id }).lean().exec()
}
async function update(id: Types.ObjectId, updatedMedication: Medication): Promise<Medication | null> {
  const updated = await MedicationModel.findByIdAndUpdate(id, updatedMedication, { new: true })
  return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await MedicationModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}
  export default{
    findAll,
    create,
    isAllowed,
    findById,
    update,
    deleteById
  }