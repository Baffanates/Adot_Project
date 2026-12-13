import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'User'
export const COLLECTION_NAME = 'users'

export default interface User {
  _id: Types.ObjectId;
  firstName: string;
  lastName: string;
  phoneNumber?: string;
  email: string;
  password: string;
  role: string;
  profileImage: string;
  bloodType: string;
  lastManstrialCycle: Date;
  gestationalAge: number;
  dueDate: Date;
  trimester: number;
  savedInsights: Types.ObjectId[];
  dateOfBirth: Date;
  numofchildren: number;
  weightData: {
    trimester1: number;
    trimester2: number;
    trimester3: number;
  };
  isDiabetic:boolean,
  isHypotensive:boolean,
  isHypertensive:boolean,
  isVerified: boolean;
  isActive: boolean;
  deviceToken: string;
  createdAt?: Date;
  updatedAt?: Date;
  coin:number,
  firstUltrasoundDate:Date,
  addedBy?:Types.ObjectId,
  isDelivered:boolean,
  deliveryDate:Date,
  deliveryLocation:string,
  deliveryType:string,
  deliveryComplications:string,
  condition:string [],
}

const schema = new Schema<User>(
  {
    firstName: {
      type: Schema.Types.String,
      maxlength: 50,
      required: true,
    },
    lastName: {
      type: Schema.Types.String,
      maxlength: 50,
      required: true,
    },
    phoneNumber: {
      type: Schema.Types.String,
      maxlength: 14,
      required: false,
      unique: true,
      sparse:true
    },
    email: {
      type: Schema.Types.String,
      maxlength: 100,
      unique: true,
      required: false,
      sparse: true
    },
    deviceToken: {
      type: Schema.Types.String,
      required: false,
      default: '',
    },
    password: {
      type: Schema.Types.String,
      required: true,
    },
    role: {
      type: Schema.Types.String,
      enum: ['Mother', 'Admin'],
      required: false,
      default: 'Mother',
    },
    profileImage: {
      type: Schema.Types.String,
      required: false,
      default: '',
    },
    weightData: {
      trimester1: {
        type: Schema.Types.Number,
        default: 0,
      },
      trimester2: {
        type: Schema.Types.Number,
        default: 0,
      },
      trimester3: {
        type: Schema.Types.Number,
        default: 0,
      },
    },
    dateOfBirth: {
      type: Schema.Types.Date,
      required: false
    },
    numofchildren: {
      type: Schema.Types.Number,
      default: 0,
      required: false
    },
    bloodType: {
      type: Schema.Types.String,
      enum: ["A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"],
      required: false,
    },
    lastManstrialCycle: {
      type: Schema.Types.Date,
      required: false,
    },
    gestationalAge: {
      type: Schema.Types.Number,
      enum: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19,
        20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35,
        36, 37, 38, 39, 40],
      required: false
    },
    dueDate: {
      type: Schema.Types.Date,
      required: false
    },
    trimester: {
      type: Schema.Types.Number,
      enum: [
        1, 2, 3
      ],
      required: false,
      default: 1,
    },
    savedInsights: {
      type: [Schema.Types.ObjectId],
      required: false,
    },
    isDiabetic:{
      type: Schema.Types.Boolean,
      required:false,
      default:false
    },
    isHypertensive:{
      type: Schema.Types.Boolean,
      required:false,
      default:false
    },
    isHypotensive:{
      type: Schema.Types.Boolean,
      required:false,
      default:false
    },
    isVerified: {
      type: Schema.Types.Boolean,
      default: false,
    },
    isActive:{
      type: Schema.Types.Boolean,
      required:false,
      default:true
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
    coin:{
      type:Schema.Types.Number,
      required:true,
      default:0
    },
    firstUltrasoundDate:{
      type: Schema.Types.Date,
      required:false
    },
    addedBy:{
      type:Schema.Types.ObjectId,
      required:false,
      default:null
    },
    isDelivered:{
      type: Schema.Types.Boolean,
      required:false,
      default:false
    },
    deliveryDate:{
      type:Schema.Types.Date,
      required:false
    },
    deliveryComplications:{
      type:Schema.Types.String,
      required:false
    },
    deliveryLocation:{
      type: Schema.Types.String,
      enum:["Hospital"," Birth Center", "Home"],
      required:false
    },
    deliveryType:{
      type:Schema.Types.String,
      enum:["Vaginal", "Cesarean", "Assisted"],
      required:false
    },
    condition:{
      type: [Schema.Types.String],
      enum:["Preeclamsia", "Hypertension","GDM", "Type II diabetes", "Eclampsia", "Epilepsy"],
      required:false
    }
  },
  {
    versionKey: false,
  },
)

schema.index({ _id: 1, status: 1 })
schema.index({ status: 1 })

export const UserModel = model<User>(DOCUMENT_NAME, schema, COLLECTION_NAME)