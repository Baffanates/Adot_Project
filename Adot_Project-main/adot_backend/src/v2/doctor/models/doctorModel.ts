import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Doctors'
export const COLLECTION_NAME = 'doctors'


export default interface Doctors {
  _id: Types.ObjectId;
  firstName: string;
  lastName: string;
  phoneNumber?: string;
  email: string;
  password: string;
  isActive: boolean;
  isVerified: boolean;
  title?: string;
  bio?: string;
  profileImage?: string;
  hospitalName: Types.ObjectId
  yearOfExperince: number
  fieldOfSpecialization: string
  timeAvailablity: {
    [day: string]: Array<Array<string>>;
  };
  deviceToken: string;
  createdAt: Date;
  updatedAt: Date;
}

const schema = new Schema<Doctors>(
  {
    firstName: {
      type: Schema.Types.String,
      required: true,
    },
    lastName: {
      type: Schema.Types.String,
      required: true,
    },
    phoneNumber: {
      type: Schema.Types.String,
      required: false,
    },
    email: {
      type: Schema.Types.String,
      required: true,
      unique: true,
    },
    password: {
      type: Schema.Types.String,
      required: true,
    },
    isActive: {
      type: Schema.Types.Boolean,
      required: false,
      default: true,
    },
    isVerified: {
      type: Schema.Types.Boolean,
      required: false,
      default: false,
    },
    title: {
      type: Schema.Types.String,
      required: false,
    },
    bio: {
      type: Schema.Types.String,
      required: false,
    },
    profileImage: {
      type: Schema.Types.String,
      required: false,
    },
    hospitalName:{
        type: Schema.Types.ObjectId,
        required: false
    },
    timeAvailablity: {
        type: Schema.Types.Mixed, 
        required: false,
        default:"No availablity time"
      },
    yearOfExperince:{
        type: Schema.Types.Number,
        required:false
    },
    fieldOfSpecialization:{
        type: Schema.Types.String,
        required:false
    },
    deviceToken: {
      type: Schema.Types.String,
      required: false,
      default: '',
    },
    createdAt: {
      type: Schema.Types.Date,
      required: true,
      default: Date.now(),
    },
    updatedAt: {
      type: Schema.Types.Date,
      required: true,
      default: Date.now(),
    },
  },
  {
    versionKey: false,
  },
)
schema.index({ email: 1 })
schema.index({ _id: 1, isActive: 1 })
schema.index({ isActive: 1 })
schema.index({firstName:1})
schema.index({lastName:1})
schema.index({status:1})
schema.index({ firstName: 'text', lastName: 'text', title: 'text', bio: 'text', profileImage: 'text' })

export const DoctorModel = model<Doctors>(DOCUMENT_NAME, schema, COLLECTION_NAME)
