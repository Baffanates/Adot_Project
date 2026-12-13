import { Types } from 'mongoose'
import FCMToken, { FCMTokenModel } from '../model/fcmTokenModel'

async function saveFCMToken(userId: Types.ObjectId, token: string): Promise<FCMToken> {
  const fcmToken = await FCMTokenModel.create({ userId, token })
  return fcmToken.toObject()
}

async function getFCMTokensByUserId(userId: Types.ObjectId): Promise<FCMToken[]> {
  return FCMTokenModel.find({ userId }).lean().exec()
}

export default {
  saveFCMToken,
  getFCMTokensByUserId,
}
