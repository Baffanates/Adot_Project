import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Medication'
export const COLLECTION_NAME = 'medications'

export interface RecurringEventDetails {
  userId: Types.ObjectId
  name: string
  type: string
  dosage: string
  time: Date
  mealTime: string
  frequency: string
  reminder: string
  startDate: Date
  notificationScheduled: boolean
  headEvent: Types.ObjectId
  endDate?:Date
  createdAt: Date
  updatedAt: Date
}
export interface Medication {
  _id: Types.ObjectId;
  userId: Types.ObjectId
  name:string;  
  type:string;
  dosage:string;
  time:Date;
  mealTime: string;
  frequency:string;
  reminder:string;
  startDate: Date
  notificationScheduled: boolean;
  createdAt: Date;
  updatedAt: Date;
  recurrings: RecurringEventDetails[]
  endDate?:Date
  createdBy?:Types.ObjectId
  
}
const recurringEventSchema = new Schema<RecurringEventDetails>(
  {
    userId: {
      type: Schema.Types.ObjectId,
      maxlength: 15,
      ref: 'User',
      required: true,
    },
    name: {
      type: Schema.Types.String,
      required: true,
      default: '',
    },

    type: {
      type: Schema.Types.String,
      enum: ['Pills', 'Injection', 'Drops', 'Suppositories', 'Inhalers', 'Syrup'],
      required: true,
    },
    dosage: {
      type: Schema.Types.String,
      required: false,
    },
    time: {
      type: Schema.Types.Date,
      required: true
    },
    mealTime: {
      type: Schema.Types.String,
      enum: ['Before Meal', 'After Meal'],
      required: true,
    },
    reminder: {
      type: Schema.Types.String,
      enum: ['10 mins before', '30 mins before', '1 hour before', '1 day before'],
      required: false
    },
    frequency: {
      type: Schema.Types.String,
      enum: ['Every 4 hours', 'Every 6 hours', 'Every 8 hours', 'Every 12 hours', 'None', 'Every day', 'Every 2 days', 'Every week'],
      required: false
    },
    startDate: {
      type: Schema.Types.Date,
      required: false,
      default: Date.now()
    },
    notificationScheduled: {
      type: Schema.Types.Boolean,
      default: false,
    },
    headEvent: {
      type: Schema.Types.ObjectId,
      required: true,
      ref: 'Medication'
    },
    endDate:{
      type: Schema.Types.Date,
      required:false
    }

  },
  {
    versionKey: false,
  },
)

const schema = new Schema<Medication>(
  {
    userId: {
        type: Schema.Types.ObjectId,
        maxlength: 15,
        ref:'User',
        required: true,
      },
    name: {
      type: Schema.Types.String,
      required: true,
      default: '',
    },

    type:{
        type: Schema.Types.String,
        enum:['Pills', 'Injection','Drops','Suppositories', 'Inhalers', 'Syrup'],
        required: true,
    },
    dosage: {
        type: Schema.Types.String,
        required: false,
      },
    time:{
        type:Schema.Types.Date,
        required:true
    },
    mealTime:{
        type: Schema.Types.String,
        enum:['Before Meal','After Meal'],
        required: true,
    },
    reminder:{
        type: Schema.Types.String,
        enum:['10 mins before','30 mins before', '1 hour before','1 day before'],
        required: false
    },
    frequency:{
        type: Schema.Types.String,
        enum:['Every 4 hours','Every 6 hours','Every 8 hours','Every 12 hours','None', 'Every day', 'Every 2 days', 'Every week'],
        required: false
    },
    startDate:{
      type: Schema.Types.Date,
      required:false,
      default:Date.now()
    },
    notificationScheduled: {
      type: Schema.Types.Boolean,
      default: false,
    },
    recurrings: {
      type: [recurringEventSchema],
      default: [],
    },
    createdAt:{
        type: Schema.Types.Date,
        required:true,
        default:Date.now()
    },
    updatedAt:{
        type:Schema.Types.Date,
        required: true,
        default:Date.now()
    },
    createdBy:{
      type: Schema.Types.ObjectId,
      required: false,
      default: null
    }

  },
  {
    versionKey: false,
  },
)

schema.index({ _id: 1, status: 1 })
schema.index({ status: 1 })

export const MedicationModel = model<Medication>(DOCUMENT_NAME, schema, COLLECTION_NAME)