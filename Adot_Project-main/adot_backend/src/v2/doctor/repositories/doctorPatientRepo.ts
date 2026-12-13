import { Types } from 'mongoose'
import { UserModel } from '../../../v1/user/model/userModel'
import doctorPatients, { DoctorPatientModel } from '../models/doctorPatientModel'
import userRepo from '../../../v1/user/repository/userRepo'

async function create(doctorPatient: doctorPatients): Promise<doctorPatients> {
    const doctorPatientInstance = await DoctorPatientModel.create(doctorPatient)
    return doctorPatientInstance
}

interface FilterOptions {
    sortBy?: 'dueDate' |'name';
    sortOrder?: 'asc' | 'desc';
    status?: 'Pending' | 'Active' | string[];
    trimester?: 'first' | 'second' | 'third' | 'post' | string[];
    searchQuery?: string;
    limit: number
    pageNumber:number
}
interface Patient {
    _id: Types.ObjectId,
    firstName: string,
    lastName: string,
    profileImage:string
}

interface doctorPatient {
    doctor: Types.ObjectId,
    patient: Patient,
    HIV: boolean,
    VDRL: boolean,
    HBSAG: boolean,
    Pelvimetry: boolean,
    abortion: boolean,
    numberOfAbortion: number,
    SVD: number,
    CS: number,
    additionalNote: string,
    sharedData?: {
        kickCount: boolean,
        contractionTimer: boolean,
        bloodPressure: boolean,
        weight: boolean,
        sugarLevel: boolean,
        medication: boolean
    },
    requestStatus: boolean,
    updatedAt?: Date
    createdAt?: Date
}


async function findAllPatients(id: Types.ObjectId, options: FilterOptions) {
    let query = DoctorPatientModel.find({ doctor: id })
    const { sortBy, sortOrder, status, trimester, searchQuery, limit, pageNumber } = options

    if (status && Array.isArray(status) && status.length > 0) {
        const statusFilters = status.map((s) => {
            switch (s) {
                case 'Pending':
                    return { requestStatus: false }
                case 'Active':
                    return { requestStatus: true }
                default:
                    return { requestStatus: true }
            }
        })
        query = query.or(statusFilters)
    }

  

    const patientsData = await query.populate('patient', '_id firstName lastName profileImage').lean().exec()

    let patients: doctorPatient[] = patientsData
    .filter((data: any) => {
        if (searchQuery) {
            const regex = new RegExp(searchQuery.trim(), 'i')
            return regex.test(data.patient.firstName) || regex.test(data.patient.lastName)
        }
        return true 
    })
    .map((data: any) => ({
        doctor: data.doctor,
        patient: {
            _id: data.patient._id,
            firstName: data.patient.firstName,
            lastName: data.patient.lastName,
            profileImage: data.patient.profileImage
        },
        HIV: data.HIV,
        VDRL: data.VDRL,
        HBSAG: data.HBSAG,
        Pelvimetry: data.Pelvimetry,
        abortion: data.abortion,
        numberOfAbortion: data.numberOfAbortion,
        SVD: data.SVD,
        CS: data.CS,
        additionalNote: data.additionalNote,
        sharedData: data.sharedData,
        requestStatus: data.requestStatus,
        updatedAt: data.updatedAt,
        createdAt: data.createdAt
    }))


    if (trimester && Array.isArray(trimester) && trimester.length > 0) {
        const filteredPatients = await Promise.all(patients.map(async (patient) => {
            const { trimester: calculatedTrimester } = await userRepo.calculateGestationInfo(patient.patient._id)
            const filterTrimesters = trimester.filter(tri => {
                switch (tri) {
                    case 'first':
                        return calculatedTrimester === 1
                    case 'second':
                        return calculatedTrimester === 2
                    case 'third':
                        return calculatedTrimester === 3
                    case 'post':
                        return calculatedTrimester > 3
                    default:
                        return false
                }
            })

            if (filterTrimesters.length > 0) {
                return patient
            } else {
                return null
            }
        }))

        patients = filteredPatients.filter(patient => patient !== null) as doctorPatient[]
    }

    if (sortBy === 'dueDate') {
        const dueDates = await Promise.all(patients.map(async (patient) => ({
            patient: patient,
            dueDate: await calculateDueDate(patient.patient._id)
        })))

        dueDates.sort((a, b) => {
            if (sortOrder === 'asc') {
                return a.dueDate - b.dueDate
            } else {
                return b.dueDate - a.dueDate
            }
        })

        patients = dueDates.map((item) => item.patient).filter((patient) => patient !== null) as doctorPatient[]
    } else if (sortBy === 'name') {
        patients.sort((a, b) => {
            const nameA = (a.patient.firstName + ' ' + a.patient.lastName).toLowerCase()
            const nameB = (b.patient.firstName + ' ' + b.patient.lastName).toLowerCase()
            if (sortOrder === 'asc') {
                return nameA.localeCompare(nameB)
            } else {
                return nameB.localeCompare(nameA)
            }
        })
    }
    patients = await Promise.all(patients.map(async (patient) => {
        const { trimester: calculatedTrimester, weekOfPregnancy } = await userRepo.calculateGestationInfo(patient.patient._id)
        return {
            ...patient,
            patient: {
                ...patient.patient,
                trimester: calculatedTrimester,
                weekOfPregnancy: weekOfPregnancy
            }
        }
    }))

    const result =  patients.filter(patient => patient !== null)
    const skipValue = Math.max(0, limit * (pageNumber - 1))

    return  {patient:result.slice(skipValue, skipValue + limit), count: result.length}
}


async function calculateDueDate(patientId: Types.ObjectId):Promise<number> {
    const { months, remainingDays } = await userRepo.calculateGestationInfo(patientId)
    return remainingDays + months * 30
}


async function getPatientInfo(id: Types.ObjectId): Promise<any | null> {
    const fieldsToAdd = [
        'firstName',
        'lastName',
        'phoneNumber',
        'email',
        'bloodType',
        'lastManstrialCycle',
        'dateOfBirth',
        'numofchildren',
        'firstUltrasoundDate',
        'profileImage'
    ]

    const patientDetail = await UserModel.findOne({ _id: id }).select({
        firstName: 1,
        lastName: 1,
        phoneNumber: 1,
        email: 1,
        bloodType: 1,
        lastManstrialCycle: 1,
        dateOfBirth: 1,
        numofchildren: 1,
        firstUltrasoundDate: 1,
        profileImage: 1,
        isDiabetic: 1,
        isHypotensive: 1,
        isHypertensive: 1,
         
    }).lean().exec()
    if (!patientDetail) {
        return null
    }
    fieldsToAdd.forEach(field => {
        if (!(field in patientDetail)) {
            (patientDetail as any)[field] = null
        }
    })

    const { weekOfPregnancy, trimester, months, remainingDays } = await userRepo.calculateGestationInfo(id)

    const updatedPatientDetail = {
        ...patientDetail,
        weekOfPregnancy,
        trimester,
        months,
        remainingDays
    }

    return updatedPatientDetail
}


async function getdoctorPatientInfo(id: Types.ObjectId, docId: Types.ObjectId): Promise<any>{
    const doctorPatientInfo = DoctorPatientModel.findOne({ patient: id, doctor: docId }).select({
        doctor:0,
        patient:0
    }).lean().exec()
    return doctorPatientInfo
}
async function updatePatientInfo(user:doctorPatients,docId:Types.ObjectId): Promise<any> {
    user.updatedAt = new Date()
    await DoctorPatientModel.updateOne({ _id: docId }, { $set: { ...user } }).lean().exec()
    return user
  }
async function isAllowed(doctorId: Types.ObjectId, userId:Types.ObjectId): Promise<boolean> {
    const doctorPatient: doctorPatients | null = await DoctorPatientModel.findOne({ doctor: doctorId, patient: userId })
      
    if (!doctorPatient) return false
    if (doctorPatient.requestStatus && doctorPatient.isConnected == false) return false
    return true
  }
async function findById(id: Types.ObjectId): Promise<doctorPatients | null> {
    return DoctorPatientModel.findOne({ _id: id }).lean().exec()
  }
async function findPatientAndDoctor(doctorId: Types.ObjectId, patientId: Types.ObjectId): Promise<doctorPatients | null> {
return DoctorPatientModel.findOne({ doctor: doctorId, patient: patientId })
    .lean()
    .exec()
}


interface DoctorPatient {
    doctor: Types.ObjectId;
    patient: {
        _id: Types.ObjectId;
        firstName: string;
        lastName: string;
        profileImage: string;
    };
    HIV: boolean;
    VDRL: boolean;
    HBSAG: boolean;
    Pelvimetry: boolean;
    abortion: boolean;
    numberOfAbortion: number;
    SVD: number;
    CS: number;
    additionalNote: string;
    sharedData?: {
        kickCount: boolean;
        contractionTimer: boolean;
        bloodPressure: boolean;
        weight: boolean;
        sugarLevel: boolean;
        medication: boolean;
    };
    requestStatus: boolean;
    updatedAt?: Date;
    createdAt?: Date;
    dueDate: Date;
}

async function findPatientsNext30Days(id: Types.ObjectId) {
    const today = new Date()
        const thirtyDaysFromNow = new Date(today)
        thirtyDaysFromNow.setDate(thirtyDaysFromNow.getDate() + 30)

        const patientsData = await DoctorPatientModel.find({
            doctor: id,
        })
            .populate('patient')
            .lean()
            .exec()

        const patientsWithDueDate = await Promise.all(
            patientsData.map(async (data: any) => {
                const { trimester, weekOfPregnancy } = await userRepo.calculateGestationInfo(data.patient._id)
                const dueDate = await calculateDue(trimester, weekOfPregnancy)

                if (dueDate >= today && dueDate <= thirtyDaysFromNow) {
                    return {
                        doctor: data.doctor,
                        patient: {
                            _id: data.patient._id,
                            firstName: data.patient.firstName,
                            lastName: data.patient.lastName,
                            profileImage: data.patient.profileImage,
                        },
                        HIV: data.HIV,
                        VDRL: data.VDRL,
                        HBSAG: data.HBSAG,
                        Pelvimetry: data.Pelvimetry,
                        abortion: data.abortion,
                        numberOfAbortion: data.numberOfAbortion,
                        SVD: data.SVD,
                        CS: data.CS,
                        additionalNote: data.additionalNote,
                        sharedData: data.sharedData,
                        requestStatus: data.requestStatus,
                        updatedAt: data.updatedAt,
                        createdAt: data.createdAt,
                        dueDate: dueDate,
                    } as DoctorPatient
                }
                return null 
            })
        )

        const filteredPatients = patientsWithDueDate.filter((patient) => patient !== null) as DoctorPatient[]

        filteredPatients.sort((a, b) => {
            if (a.dueDate && b.dueDate) {
                return a.dueDate.getTime() - b.dueDate.getTime()
            }
            return 0 
        })

        return filteredPatients
    } 
    async function calculateDue(trimester: number, weekOfPregnancy: number): Promise<Date> {
        const today = new Date()
        const daysToAdd =  280 - weekOfPregnancy * 7
        const dueDate = new Date(today.setDate(today.getDate() + daysToAdd))
        return dueDate
    }
export default {
    create,
    findAllPatients,
    getPatientInfo,
    getdoctorPatientInfo,
    updatePatientInfo,
    isAllowed,
    findById,
    findPatientAndDoctor,
    findPatientsNext30Days
}

