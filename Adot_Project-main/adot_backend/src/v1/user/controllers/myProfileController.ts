import { ProtectedRequest, PublicRequest } from "app-request"
import { SuccessMsgResponse, SuccessResponse } from "../../../core/ApiResponse"
import asyncHandler from "../../../helpers/asyncHandler"
import userRepo from "../repository/userRepo"
import { AuthFailureError, BadRequestError } from "../../../core/ApiError"
import bcrypt from 'bcrypt'
import { sendSMS, generateOTP, sendEmail } from '../../../helpers/otp'
import otpRepo from '../repository/otpRepo'
import cloudinary from "../../../config/cloudinary"
import mongoose from "mongoose"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import { createContentAction } from "../../../helpers/createContentAction"
import TelegramActiveUserRepo  from "../../admin/repository/adminTelegramActiveUsersRepo"
import adminActiveUsersRepo from "../../admin/repository/adminActiveUsersRepo"


export const getMyProfile = asyncHandler(async (req: ProtectedRequest, res) => {
  try{
  const user = await userRepo.findPrivateProfileById(req.user._id)
  if (!user) throw new BadRequestError('User could not be found')
  if (!req.query.requestFrom) {
    let activeUser = await TelegramActiveUserRepo.findByDate()
  
    if (!activeUser) {
      activeUser = await TelegramActiveUserRepo.create({userId:req.user._id,requestFrom:'telegram',createdAt:new Date(), updatedAt: new Date()})
    } else {
      if (!activeUser.userId.includes(req.user._id)) {
        activeUser.userId.push(req.user._id)
      }
    }
  }

  return new SuccessResponse(
    'success',
    {user}
  ).send(res)
}catch(error){
  handleErrorResponse(error, res)
}})
export const updateProfile = asyncHandler(async (req: ProtectedRequest, res) => {
  try{
  const user = await userRepo.findPrivateProfileById(req.user._id)
  if (!user) throw new BadRequestError('User not registered')

  if (req.body.firstName) user.firstName = req.body.firstName
  if (req.body.lastName) user.lastName = req.body.lastName
  if (req.body.profileImage) user.profileImage = req.body.profileImage
  if (req.body.email) user.email = req.body.email
  if (req.body.bloodType) user.bloodType = req.body.bloodType
  if (req.body.lastManstrialCycle) {
    user.lastManstrialCycle = req.body.lastManstrialCycle
    const currentDate = new Date()
    const lastManstrialCycle = new Date(req.body.lastManstrialCycle)
    const timeDiff = currentDate.getTime() - lastManstrialCycle.getTime() 
    const daysPassed = Math.floor(timeDiff / (1000 * 60 * 60 * 24))
    const weekOfPregnancy = Math.ceil(daysPassed / 7)
    const trimester = Math.ceil(weekOfPregnancy / 13)
    if (trimester) user.trimester = trimester
    if (weekOfPregnancy) user.gestationalAge = weekOfPregnancy
  }
  if (req.body.gestationalAge) user.gestationalAge = req.body.gestationalAge
  if (req.body.dueDate) user.dueDate = req.body.dueDate
  if (req.body.isDiabetic) user.isDiabetic = req.body.isDiabetic
  if (req.body.isHypertensive) user.isHypertensive = req.body.isHypertensive
  if (req.body.isHypotensive) user.isHypotensive = req.body.isHypotensive
  if (req.body.trimester) user.trimester = req.body.trimester
  if (req.body.firstName) user.firstName = req.body.firstName
  if (req.body.lastName) user.lastName = req.body.lastName
  if (req.body.lastManstrialCycle) user.lastManstrialCycle = req.body.lastManstrialCycle
  if (req.body.bloodType) user.lastManstrialCycle = req.body.lastManstrialCycle
  if (req.body.deviceToken) user.deviceToken = req.body.deviceToken
  if (req.body.numofchildren) user.numofchildren = req.body.numofchildren
  if (req.body.dateOfBirth) user.dateOfBirth = req.body.dateOfBirth
  if (req.body.firstUltrasoundDate) user.firstUltrasoundDate = req.body.firstUltrasoundDate 
  if (req.body.deviceToken !== undefined) user.deviceToken = req.body.deviceToken
  if(req.body.isDelivered) user.isDelivered = req.body.isDelivered
  if(req.body.deliveryDate) user.deliveryDate = req.body.deliveryDate
  if(req.body.deliveryLocation) user.deliveryLocation = req.body.deliveryLocation
  if(req.body.deliveryType) user.deliveryType = req.body.deliveryType
  if(req.body.deliveryComplications) user.deliveryComplications = req.body.deliveryComplications
  if(req.body.condition) user.condition = req.body.condition
  
  if (req.body.lastManstrialCycle >= req.body.dueDate) {
    throw new BadRequestError('Last menstrual cycle date must be before the due date.')
  } 

  if (req.body.dateOfBirth >= req.body.lastManstrialCycle) {
      throw new BadRequestError('Date of birth must be before the last menstrual cycle.')
  }

  if (req.body.firstUltrasoundDate <= req.body.lastManstrialCycle) {
      throw new BadRequestError('First ultrasound date must be after the last menstrual cycle.')
  }

  if (req.body.savedInsightId) {
  
    const index = user.savedInsights.findIndex((objectId) => objectId.equals(new mongoose.Types.ObjectId(req.body.savedInsightId)))
    if (index !== -1) {
        const lastItem = user.savedInsights[user.savedInsights.length - 1]
        user.savedInsights[index] = lastItem
        user.savedInsights.pop() 
        createContentAction(req.user._id, req.body.savedInsightId, 'insight','unsave','Insight unsaved successfuly',true)
    } else {
        user.savedInsights.push(req.body.savedInsightId) 
        createContentAction(req.user._id, req.body.savedInsightId, 'insight','save','Insight saved successfuly',true) 
    }
  }
  if (req.file){
     const cloudinaryImage = await cloudinary.uploader.upload(req.file.path, {
      folder: '/Adot/Images',
      use_filename: true,
    }); user.profileImage = cloudinaryImage?.secure_url
  }
  let score = 0
  if (req.body.userScore) {

    if (req.body.userScore === 0) {
      score = 2
    }
    else score = (req.body.userScore * 5)
  } 
  if (user.coin)
    user.coin += score
  else user.coin = score
    
  await userRepo.updateInfo(user)

  return new SuccessResponse('Profile updated', user).send(res)
}catch(error){
  handleErrorResponse(error, res)
}})

export const updatePassword = asyncHandler(async (req: ProtectedRequest, res) => {
  try{
  const user = await userRepo.findById(req.user._id)
  const { oldPassword, newPassword } = req.body
  if (!user) throw new BadRequestError('User not registered')
  const isPasswordValid = await bcrypt.compare(oldPassword, user.password)
  const isSame = await bcrypt.compare(newPassword,user.password )
  
  if(isSame) throw new BadRequestError("Your new password is the same as your old password please update it")

  if (!isPasswordValid) throw new AuthFailureError('The old password is not correct')
  const saltRounds = 10
  const passwordHash = await bcrypt.hash(newPassword, saltRounds)
  user.password = passwordHash
  await userRepo.updateInfo(user)
  return new SuccessResponse('Password updated', {}).send(res)

}catch(error){
  handleErrorResponse(error, res)
}})

export const sendOtp = asyncHandler(async (req: ProtectedRequest, res) => {
  try{
  const OTPGenerated = await generateOTP(6)
  const {phoneNumber, email} = req.body
  let user = null
  if (phoneNumber && phoneNumber.startsWith("+251" )){
      user = await otpRepo.findByPhone(phoneNumber)
      if (!user) {
        throw new BadRequestError('User not registered')
      }
      else {
        const testPhoneNumber = process.env.TEST_PHONE_NUMBER || ""
        if(phoneNumber == testPhoneNumber){
          user.otpCode = '000000'
          await otpRepo.update(user)
        }
        else{
          await sendSMS(phoneNumber, OTPGenerated)
          user.otpCode = OTPGenerated
          await otpRepo.update(user)
        }

      }
  }
  else if (email) {
    user = await otpRepo.findByEmail(email)
    if (!user) 
      throw new BadRequestError('User not registered')
    else {
      await sendEmail(email, OTPGenerated)
      user.otpCode = OTPGenerated
      await otpRepo.update(user)
    }
  }
  else  throw new BadRequestError('Please use your email or phone number with country code of +251')

  return new SuccessMsgResponse('Otp sent').send(res)
}catch(error){
  handleErrorResponse(error, res)
}})

export const resetPassword = asyncHandler(async (req: PublicRequest, res) => {
  try{
  const { newPassword, phoneNumber, email } = req.body
  let user = null
  if (phoneNumber)
  {
    if(phoneNumber.startsWith('+251')){
       user = await userRepo.findByPhone(phoneNumber)
    }
    else if (email){
      user = await userRepo.findByEmail(email)
    }
  }
  else if (email){
    user = await userRepo.findByEmail(email)
  }
  else throw new BadRequestError('Please provide either phone number or email')
    if (user) {
      const saltRounds = 10
      const passwordHash = await bcrypt.hash(newPassword, saltRounds)
      const isSame = await bcrypt.compare(newPassword, user.password ) 
      if (isSame) throw new BadRequestError('You used this password before, please update it') 
      user.password = passwordHash
      await userRepo.updateInfo(user)
      return new SuccessMsgResponse('Password updated').send(res)
    }
    else {
      throw new BadRequestError('User not found')
    }
  }catch(error){
    handleErrorResponse(error, res)
  }}
)

export const verifyOtpReset = asyncHandler(async (req: PublicRequest, res) => {
  try {
  const { email, phoneNumber, otpCode } = req.body
  if (!phoneNumber && ! email) throw new BadRequestError('Either phone number or email is required')
  let checkOtp = null
  if(phoneNumber) checkOtp = await otpRepo.findByPhone(phoneNumber)
  else if (email) checkOtp = await otpRepo.findByEmail(email)
  if (!otpCode) throw new BadRequestError('Please provide otp code')
  if (!checkOtp) {
    throw new BadRequestError('Otp not send to this phone number')
  }
  else if (checkOtp.otpCode === otpCode)
    new SuccessMsgResponse('Correct Verification code').send(res)

  else {
    throw new BadRequestError('Wrong verification code')
  }
}catch(error){
  handleErrorResponse(error, res)
}})

export const gestationalInfo = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
  const { weekOfPregnancy, trimester, months, remainingDays } = await userRepo.calculateGestationInfo(req.user._id) 
    const gestationalInfo = {weekOfPregnancy: 0,trimester: 1,months: 0, remainingDays: 0, progressPercent:0, small:'', large:''}
    
    const remainingPercent = ((months * 30) + remainingDays)/280
    const progressPercent = (1 - remainingPercent) * 100
    let small = ''
    let large = ''
    if (weekOfPregnancy >= 0 && weekOfPregnancy < 4) {
      small = 'https://res.cloudinary.com/eskalate/image/upload/v1697637500/Adot/Images/week0_small.png'
      large = 'https://res.cloudinary.com/eskalate/image/upload/v1697637493/Adot/Images/week0_large.png'
    }
    else if (weekOfPregnancy >= 4 && weekOfPregnancy < 8) {
      small = 'https://res.cloudinary.com/eskalate/image/upload/v1697636052/Adot/Images/week4_small.png'
      large = 'https://res.cloudinary.com/eskalate/image/upload/v1697636107/Adot/Images/week4_large.png'
    }
    else if (weekOfPregnancy >= 8 && weekOfPregnancy < 12) {
      small = 'https://res.cloudinary.com/eskalate/image/upload/v1697636055/Adot/Images/week8_small.png'
      large = 'https://res.cloudinary.com/eskalate/image/upload/v1697636054/Adot/Images/week8_large.png'
    }
    else if(weekOfPregnancy >= 12 && weekOfPregnancy < 16){
      small = 'https://res.cloudinary.com/eskalate/image/upload/v1697636058/Adot/Images/week12_small.png'
      large = 'https://res.cloudinary.com/eskalate/image/upload/v1697636054/Adot/Images/week12_large.png'
    }
    else if(weekOfPregnancy >= 16 && weekOfPregnancy < 20) {
      small ='https://res.cloudinary.com/eskalate/image/upload/v1697636055/Adot/Images/week16_small.png'
      large = 'https://res.cloudinary.com/eskalate/image/upload/v1697636054/Adot/Images/week16_large.png'
    }
    else if (weekOfPregnancy >= 20 && weekOfPregnancy < 25){
      small = 'https://res.cloudinary.com/eskalate/image/upload/v1697636057/Adot/Images/week20_small.png'
      large = 'https://res.cloudinary.com/eskalate/image/upload/v1697636055/Adot/Images/week20_large.png'
    }
    else if (weekOfPregnancy >= 25 && weekOfPregnancy< 28){
      small = 'https://res.cloudinary.com/eskalate/image/upload/v1697636057/Adot/Images/week25_small.png'
      large = 'https://res.cloudinary.com/eskalate/image/upload/v1697636067/Adot/Images/week25_large.png'
    }
    else if (weekOfPregnancy >= 28 && weekOfPregnancy< 32){
      small = 'https://res.cloudinary.com/eskalate/image/upload/v1697636059/Adot/Images/week28_small.png'
      large = 'https://res.cloudinary.com/eskalate/image/upload/v1697636062/Adot/Images/week28_large.png'
    }
    else if (weekOfPregnancy >= 32 && weekOfPregnancy< 36){
      small = 'https://res.cloudinary.com/eskalate/image/upload/v1697636061/Adot/Images/week32_small.png'
      large = 'https://res.cloudinary.com/eskalate/image/upload/v1697636070/Adot/Images/week32_large.png'
    }
    else if (weekOfPregnancy >= 36 && weekOfPregnancy< 40){
      small = 'https://res.cloudinary.com/eskalate/image/upload/v1697636063/Adot/Images/week36_small.png'
      large = 'https://res.cloudinary.com/eskalate/image/upload/v1697636066/Adot/Images/week36_large.png'
    }
    else if (weekOfPregnancy >= 40){
      small = 'https://res.cloudinary.com/eskalate/image/upload/v1697636065/Adot/Images/week40_small.png'
      large = 'https://res.cloudinary.com/eskalate/image/upload/v1697636098/Adot/Images/week40_large.png'
    }
    if (weekOfPregnancy) gestationalInfo.weekOfPregnancy = weekOfPregnancy
    if (trimester) gestationalInfo.trimester = trimester
    if (months) gestationalInfo.months = months
    if (remainingDays) gestationalInfo.remainingDays = remainingDays
    gestationalInfo.progressPercent = progressPercent
    gestationalInfo.large = large
    gestationalInfo.small = small

    let activeUser = await adminActiveUsersRepo.findByDate()
  
    if (!activeUser) {
      activeUser = await adminActiveUsersRepo.create({ userId: [req.user._id], createdAt: new Date(), updatedAt: new Date() })
    } else {
      if (!activeUser.userId.includes(req.user._id)) {
        activeUser.userId.push(req.user._id)
      }
    }
    return new SuccessResponse('Gestation Information', gestationalInfo).send(res)
  }catch(error){
    handleErrorResponse(error, res)
  }}
)

export const deleteAccount = asyncHandler(async(req:ProtectedRequest, res) =>{
  try{
    const userId = req.user._id
    const user = userRepo.findById(userId)
    if (!user){
      throw new BadRequestError('User not found')
    }
    else{
      req.user.isActive = false
      await userRepo.updateInfo(req.user)
      return new SuccessResponse('user deleted successfuly', {}).send(res)
    }
  }catch(error){
    handleErrorResponse(error, res)
  }
})


