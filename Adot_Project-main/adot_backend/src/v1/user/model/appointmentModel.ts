import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Appointment'
export const COLLECTION_NAME = 'appointments'

export interface RecurringEventDetails {
  userId: Types.ObjectId
  title: string
  description: string
  date: Date
  time: Date
  endTime?: Date
  frequency: string
  reminder: string
  appointmentType: string
  appointmentLocation: string
  checklist: ChecklistItem[]
  notificationScheduled: boolean
  headEvent: Types.ObjectId
  createdBy?: Types.ObjectId
}
export interface ChecklistItem {
  _id: Types.ObjectId;
  description: string;
  completed: boolean;
}

export interface Appointment {
  existingAppointment: RecurringEventDetails[]
  _id: Types.ObjectId;
  userId: Types.ObjectId;
  title: string;
  description: string
  date: Date
  time: Date
  endTime?: Date
  frequency: string
  reminder: string
  appointmentType: string
  appointmentLocation: string
  checklist: ChecklistItem[]
  notificationScheduled: boolean
  recurrings: RecurringEventDetails[],
  createdBy?:Types.ObjectId
  createdAt: Date
  updatedAt: Date
}




const checklistItemSchema = new Schema<ChecklistItem>(
  {
    _id: {
      type: Schema.Types.ObjectId,
      required: true,
    },
    description: {
      type: Schema.Types.String,
      required: true,
    },
    completed: {
      type: Schema.Types.Boolean,
      default: false,
    },
  },
  {
    _id: false,
  }
)

const recurringEventSchema = new Schema<RecurringEventDetails>(
  {
    userId: {
      type: Schema.Types.ObjectId,
      maxlength: 15,
      ref: 'User',
      required: true,
    },
    title: {
      type: Schema.Types.String,
      required: true,
      default: '',
    },
    description: {
      type: Schema.Types.String,
      required: false,
    },
    appointmentType: {
      type: Schema.Types.String,
      required: false,
    },
    appointmentLocation: {
      type: Schema.Types.String,
      required: false,
    },
    date: {
      type: Schema.Types.Date,
      required: true,
    },
    time: {
      type: Schema.Types.Date,
      required: false,
    },
    endTime: {
      type: Schema.Types.Date,
      required: false,
    },
    reminder: {
      type: Schema.Types.String,
      enum: ['10 mins before', '30 mins before', '1 hour before', '1 day before'],
      required: false,
    },
    frequency: {
      type: Schema.Types.String,
      enum: ['Every day', 'Every 2 days', 'Every week', 'Every 2 weeks', 'Every month', 'Every 3 months', 'Every 6 months', 'Every year', 'None'],
      required: false,
    },
    notificationScheduled: {
      type: Schema.Types.Boolean,
      default: false,
    },
    checklist: {
      type: [checklistItemSchema],
      default: [],
    },
    headEvent: {
      type: Schema.Types.ObjectId,
      required: true,
      ref: 'Appointment'
    },
    createdBy: {
      type: Schema.Types.ObjectId,
      required: false,
      ref: 'Doctors',
    }
  },
  {
    versionKey: false,
  },
)


const schema = new Schema<Appointment>(
  {
    userId: {
      type: Schema.Types.ObjectId,
      maxlength: 15,
      ref: 'User',
      required: true,
    },
    title: {
      type: Schema.Types.String,
      required: true,
      default: '',
    },
    description: {
      type: Schema.Types.String,
      required: false,
    },
    appointmentType: {
      type: Schema.Types.String,
      required: false,
    },
    appointmentLocation: {
      type: Schema.Types.String,
      required: false,
    },
    date: {
      type: Schema.Types.Date,
      required: true,
    },
    endTime: {
      type: Schema.Types.Date,
      required: false,
    },
    time: {
      type: Schema.Types.Date,
      required: false,
    },
    reminder: {
      type: Schema.Types.String,
      enum: ['10 mins before', '30 mins before', '1 hour before', '1 day before'],
      required: false,
    },
    frequency: {
      type: Schema.Types.String,
      enum: ['Every day', 'Every 2 days', 'Every week', 'Every 2 weeks', 'Every month', 'Every 3 months', 'Every 6 months', 'Every year', 'None'],
      required: false,
    },
    notificationScheduled: {
      type: Schema.Types.Boolean,
      default: false,
    },
    checklist: {
      type: [checklistItemSchema],
      default: [],
    },
    recurrings: {
      type: [recurringEventSchema],
      default: [],
    },
    createdBy: {
      type: Schema.Types.ObjectId,
      required: false,
      ref: 'Doctors',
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

schema.index({ _id: 1, status: 1 })
schema.index({ status: 1 })

export const AppointmentModel = model<Appointment>(DOCUMENT_NAME, schema, COLLECTION_NAME)
