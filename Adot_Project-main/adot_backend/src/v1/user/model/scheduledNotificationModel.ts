import { Schema, Types, model } from 'mongoose'
export const DOCUMENT_NAME = 'ScheduledNotification'
export const COLLECTION_NAME = 'scheduledNotifications'

export default interface ScheduledNotification {
  _id: Types.ObjectId;
  userId: string;
  deviceToken: string;
  title: string;
  type: string;
  description: string;
  scheduledTime: Date;
  appointmentType: string;
  appointmentLocation: string;
  sent: boolean;
  createdAt: Date;
  updatedAt: Date;
}

const schema = new Schema<ScheduledNotification>(
  {
    userId: {
      type: Schema.Types.String,
      required: true,
    },
    deviceToken:{
      type: Schema.Types.String,
      required: true
    },
    title:{
      type: Schema.Types.String,
      required: false
      },
    type:{
      type: Schema.Types.String,
      required: false
    },
    description:{
      type: Schema.Types.String,
      required: false
    },
    appointmentType:{
      type: Schema.Types.String,
      required: false
    },
    appointmentLocation:{
      type: Schema.Types.String,
      required: false
    },
    scheduledTime:{
      type: Schema.Types.Date,
      required: false
    },
    sent:{
      type: Schema.Types.Boolean,
      required: true
    },
    createdAt:{
        type: Schema.Types.Date,
        required:false,
        default:Date.now()
    },
    updatedAt:{
        type:Schema.Types.Date,
        required: false,
        default:Date.now()
    }
  },
    {
      versionKey: false,
    },
    )

 
    schema.index({ userId: 1 })
    
export const ScheduledNotificationModel = model<ScheduledNotification>(DOCUMENT_NAME, schema, COLLECTION_NAME)

 


