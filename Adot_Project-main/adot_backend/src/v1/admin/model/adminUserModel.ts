import { model, Schema, Types } from 'mongoose'

export const DOCUMENT_NAME = 'AdminUser'
export const COLLECTION_NAME = 'adminusers'

export enum UserRole {
  Admin = 'Admin',
  SuperAdmin = 'Super Admin',
  ContentManager = 'Content Manager',
}

export default interface AdminUser {
  _id: Types.ObjectId;
  firstName: string;
  lastName: string;
  phoneNumber?: string;
  email: string;
  password: string;
  isActive: boolean;
  isVerified: boolean;
  role: UserRole;
  title?: string;
  bio?: string;
  profileImage?: string;
  createdAt: Date;
  updatedAt: Date;
}

const schema = new Schema<AdminUser>(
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
    role: {
      type: Schema.Types.String,
      enum: [UserRole.Admin, UserRole.SuperAdmin, UserRole.ContentManager],
      default: UserRole.ContentManager,
      required: false,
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

export const AdminUserModel = model<AdminUser>(DOCUMENT_NAME, schema, COLLECTION_NAME)
