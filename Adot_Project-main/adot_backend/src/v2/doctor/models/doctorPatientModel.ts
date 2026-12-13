import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'DoctorPatient'
export const COLLECTION_NAME = 'doctorPatients'

export default interface doctorPatients {
    _id?: Types.ObjectId,
    doctor: Types.ObjectId,
    patient: Types.ObjectId,
    HIV: boolean,
    VDRL: boolean,
    HBSAG: boolean
    Pelvimetry: boolean,
    abortion:boolean,
    numberOfAbortion: number,
    SVD :number,
    CS:number,
    sharedData?: {
        kickCount: boolean,
        contractionTimer: boolean,
        bloodPressure: boolean,
        weight: boolean,
        sugarLevel:boolean,
        medication:boolean
    },
    requestStatus: boolean,
    isConnected?: boolean,
    updatedAt?: Date
    createdAt?: Date
}

const doctorPatientSchema = new Schema<doctorPatients>({
    doctor: {
        type: Schema.Types.ObjectId,
        ref: 'Doctors',
        required: true
    },
    patient: {
        type: Schema.Types.ObjectId,
        ref: 'User',
        required: true
    },
    HIV: {
        type: Boolean,
        default: null,
        required: false
    },
    VDRL: {
        type: Boolean,
        default: null,
        required: false
    },
    HBSAG: {
        type: Boolean,
        default: null,
        required: false
    },
    Pelvimetry: {
        type: Boolean,
        default: null,
        required: false
    },
    abortion: {
        type: Boolean,
        default: null,
        required: false
    },
    numberOfAbortion: {
        type:Number,
        default: null,
        required: false
    },
    SVD: {
        type:Number,
        default: null,
        required: false
    },
    CS: {
        type:Number,
        default: null,
        required: false
    },
    sharedData: {
        kickCount: {
            type: Boolean,
            default: true
        },
        contractionTimer: {
            type: Boolean,
            default: true
        },
        bloodPressure: {
            type: Boolean,
            default: true
        },
        weight: {
            type: Boolean,
            default: true
        },
        sugarLevel: {
            type: Boolean,
            default: true
        },
        medication:{
            type: Boolean,
            default:true
        }
    },
    requestStatus: {
        type: Boolean,
        default: false
    },
    isConnected: {
        type: Boolean,
        default: true
    }
},
    {
        timestamps: {
            createdAt: 'createdAt',
            updatedAt: 'updatedAt'
        }

    })

export const DoctorPatientModel = model<doctorPatients>(DOCUMENT_NAME, doctorPatientSchema, COLLECTION_NAME)