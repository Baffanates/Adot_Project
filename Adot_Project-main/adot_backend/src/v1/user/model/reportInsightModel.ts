import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'Report'
export const COLLECTION_NAME = 'reports'

enum ReportStatus {
    Pending = 'pending',
    Addressed = 'addressed',
  }

  export default interface Report {
  _id: Types.ObjectId;
  insightId: Types.ObjectId;
  userId: Types.ObjectId;
  reason: string;
  isAnonymous: boolean;
  status: ReportStatus;
  createdAt: Date;
}

const schema = new Schema<Report>(
  {
    insightId: {
      type: Schema.Types.ObjectId,
      ref: 'Insight',
      required: true,
    },
    userId: {
      type: Schema.Types.ObjectId,
      ref: 'User',
    },
    reason: {
      type: Schema.Types.String,
      required: true,
    },
    isAnonymous: {
      type: Schema.Types.Boolean,
      required: false,
      default: false
    },
    status: {
        type: String,  
        enum: Object.values(ReportStatus),  
        required: false,
        default: ReportStatus.Pending,
      },
    createdAt: {
      type: Schema.Types.Date,
      required: true,
      default: Date.now(),
    },
  },
  {
    versionKey: false,
  }
)

export const ReportModel = model<Report>(DOCUMENT_NAME, schema, COLLECTION_NAME)
