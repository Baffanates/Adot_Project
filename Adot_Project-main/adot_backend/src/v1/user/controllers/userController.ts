import { ProtectedRequest, PublicRequest, RoleRequest } from 'app-request'
import bcrypt from 'bcrypt'
import crypto from 'crypto'
import _ from 'lodash'
import { createTokens } from '../../../auth/authUtils'
import {BadRequestError, ConflictError } from '../../../core/ApiError'
import { SuccessMsgResponse, SuccessResponse } from '../../../core/ApiResponse'
import User from '../model/userModel'
import keystoreRepo from '../repository/keystoreRepo'
import OtpRepo from '../repository/otpRepo'
import userRepo from '../repository/userRepo'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { generateOTP, sendEmail, sendSMS } from '../../../helpers/otp'
import { getUserData } from './utils'

const validateUserByPhone = async (phoneNumber: string, otpCode: string) => {
  try {
    const user = await userRepo.findByPhone(phoneNumber)
    if (!user) {
      return false
    }
    const userOtp = await OtpRepo.findByPhone(phoneNumber)
    if (userOtp && (userOtp.otpCode !== otpCode)) {
      return false
    }
    user.isVerified = true
    const updatedUser = await userRepo.updateInfo(user)
    return updatedUser
  } catch (error) {
    return false
  }
}
const validateUserByEmail = async (email: string, otpCode: string) => {
  try {
    const user = await userRepo.findByEmail(email)
    if (!user) {
      return false
    }
    const userOtp = await OtpRepo.findByEmail(email)
    if (userOtp && (userOtp.otpCode !== otpCode)) {
      return false
    }
    user.isVerified = true
    const updatedUser = await userRepo.updateInfo(user)
    return updatedUser
  } catch (error) {
    return false
  }
}


export const signUp = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const saltRounds = 10
    let user = null
    if (req.body.phoneNumber )
    {
      if (req.body.phoneNumber.startsWith('+251'))
    {
    user = await userRepo.findByPhone(req.body.phoneNumber)
    if (user) {
      if (!user.isVerified)
        throw new BadRequestError('User not verified, please check your SMS for OTP code')
      throw new ConflictError("User already registered, go to login to access your profile.")

    }}
    else if (req.body.email) {
      user = await userRepo.findByEmail(req.body.email)
      if (user) {
        if (!user.isVerified)
          throw new BadRequestError('User not verified, please check your email for OTP code')
        throw new ConflictError("User already registered, go to login to access your profile.")
      }
    }
  }
    else if (req.body.email) {
      user = await userRepo.findByEmail(req.body.email)
      if (user) {
        if (!user.isVerified)
          throw new BadRequestError('User not verified, please check your email for OTP code')
        throw new ConflictError("User already registered, go to login to access your profile.")
      }
    }
    else { throw new BadRequestError('Email or phone number is required')
    }
    const accessTokenKey = crypto.randomBytes(64).toString('hex')
    const refreshTokenKey = crypto.randomBytes(64).toString('hex')

    const password = req.body.password

    const passwordHash = await bcrypt.hash(password, saltRounds)

    const { user: createdUser } = await userRepo.create({
      firstName: req.body.firstName,
      lastName: req.body.lastName,
      phoneNumber: req.body.phoneNumber,
      email: req.body.email,
      password: passwordHash,
      role: req.body.role,
      dateOfBirth: req.body.dateOfBirth,
      numofchildren: req.body.numofchildren,
      profileImage: req.body.profileImage,
      bloodType: req.body.bloodType,
      lastManstrialCycle: req.body.lastManstrialCycle,
      gestationalAge: req.body.gestationalAge,
      dueDate: req.body.dueDate,
      trimester: req.body.trimester,
      weight: req.body.weight,
      isVerified: req.body.isVerified,
      firstUltrasoundDate: req.body.firstUltrasoundDate,
      isDelivered:req.body.isDelivered,
      deliveryDate:req.body.deliveryDate,
      deliveryLocation:req.body.deliveryLocation,
      deliveryType:req.body.deliveryType,
      deliveryComplications:req.body.deliveryComplications,
      condition:req.body.condition,

    } as unknown as User,
    )
    const keystore = await keystoreRepo.create(createdUser, accessTokenKey, refreshTokenKey)
    const OTPGenerated = generateOTP(6)
    if (req.body.phoneNumber && req.body.phoneNumber.startsWith('+251')){
      const testPhoneNumber = process.env.TEST_PHONE_NUMBER || ""
      if (req.body.phoneNumber == testPhoneNumber) {
        await OtpRepo.create({
          phoneNumber: req.body.phoneNumber,
          otpCode: '000000',
        })
      }

      else{
        await sendSMS(req.body.phoneNumber, OTPGenerated)
        const code = await OtpRepo.findByPhone(req.body.phoneNumber)

        if (code) {
          code.otpCode = OTPGenerated
          await OtpRepo.update(code)
        }
        else{
        await OtpRepo.create({
          phoneNumber: req.body.phoneNumber,
          otpCode: OTPGenerated,
        })
      }
      }
      
    }
    else if (req.body.email){
      await sendEmail(req.body.email, OTPGenerated)
      const code = await OtpRepo.findByEmail(req.body.email)
      if (code) {
        code.otpCode = OTPGenerated
        await OtpRepo.update(code)
      }
     else{
          await OtpRepo.create({
            email: req.body.email,
            otpCode: OTPGenerated,
          })
        }
    }
    else {
      throw new BadRequestError('We only support Ethiopian country code for phone verification. Please use your email')
    } 
  
    const tokens = await createTokens(
      createdUser,
      keystore.primaryKey,
      keystore.secondaryKey,
    )
    const userData = await getUserData(createdUser)

    new SuccessResponse('Signup Successful', {
      user: userData,
      tokens: tokens,
    }).send(res)

  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const login = asyncHandler(async (req: PublicRequest, res) => {
  try {
    let user = null
    if (req.body.phoneNumber && req.body.phoneNumber.startsWith('+251')) {
      user = await userRepo.findByPhone(req.body.phoneNumber)
    } else {
      user = await userRepo.findByEmail(req.body.email)
    }

    if (!user) {
      throw new BadRequestError('User not registered')
    }

    if (!user.isActive) {
      throw new BadRequestError('User is no longer active')
    }

    if (!user.isVerified) {
      if(user.addedBy != null) user.isVerified = true
      else throw new BadRequestError('User not verified')
    }

    const isPasswordValid = await bcrypt.compare(req.body.password, user.password)
    if (!isPasswordValid) {
      throw new BadRequestError('Authentication failure')
    }

    const deviceToken = req.body.deviceToken

    // Update the user's device token in the database
    user.deviceToken = deviceToken
    await userRepo.updateInfo(user)

    const accessTokenKey = crypto.randomBytes(64).toString('hex')
    const refreshTokenKey = crypto.randomBytes(64).toString('hex')

    await keystoreRepo.create(user, accessTokenKey, refreshTokenKey)
    const tokens = await createTokens(user, accessTokenKey, refreshTokenKey)
    const userData = await getUserData(user)

    new SuccessResponse('Login Success', {
      user: userData,
      tokens: tokens,
      profile: _.pick(user, ['firstName', 'lastName', 'phoneNumber', 'email', 'profileImage', 'role', 'savedInsights'])
    }).send(res)

  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const verifyOtp = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { phoneNumber, otpCode, email } = req.body
    let checkUser = null

    if (phoneNumber){
      if (phoneNumber.startsWith('+251'))
      {
         checkUser = await userRepo.findByPhone(phoneNumber)
       if (!checkUser) {
        throw new BadRequestError('Wrong verification code')
      }
      if (checkUser.isVerified) {
        throw new BadRequestError('User already verified')
      }
      const user = await validateUserByPhone(phoneNumber, otpCode)
      if (!user) {
        throw new BadRequestError('Wrong verification code')
      }

      }
    else{
        throw new BadRequestError('Our system can not send otp to this country code.Please use your email.')
    }
  }
    else {
      checkUser = await userRepo.findByEmail(email)
       if (!checkUser) {
        throw new BadRequestError('Wrong verification code')
      }
      if (checkUser.isVerified) {
        throw new BadRequestError('User already verified')
      }
      const user = await validateUserByEmail(email, otpCode)
      if (!user) {
        throw new BadRequestError('Wrong verification code')
      }
    }

    const accessTokenKey = crypto.randomBytes(64).toString('hex')
    const refreshTokenKey = crypto.randomBytes(64).toString('hex')

    await keystoreRepo.create(checkUser, accessTokenKey, refreshTokenKey)
    const tokens = await createTokens(checkUser, accessTokenKey, refreshTokenKey)
    const userData = await getUserData(checkUser)

    new SuccessResponse('Account successfully verified', { token: tokens, user: userData }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const resendOtp = asyncHandler(async (req: RoleRequest, res) => {
  try {
    const { phoneNumber, email } = req.body
    let existingOTP = null
    if (phoneNumber && phoneNumber.startsWith('+251'))
     existingOTP = await OtpRepo.findByPhone(phoneNumber)
    else existingOTP = await OtpRepo.findByEmail(email)
    if (!existingOTP) {
      throw new BadRequestError('User not registered')
    }
    const newOtp = generateOTP(6)
    const testPhoneNumber = process.env.TEST_PHONE_NUMBER || ""
    if (phoneNumber && phoneNumber.startsWith('+251')){
      if (phoneNumber == testPhoneNumber) {
        existingOTP.otpCode = '000000'
        await OtpRepo.update(existingOTP)
      }
      else{
        existingOTP.otpCode = newOtp
        await OtpRepo.update(existingOTP)
        await sendSMS(phoneNumber, newOtp)
      }
    }
    else await sendEmail(email, newOtp)    
    new SuccessResponse('Code resent successfully', {}).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const logout = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    await keystoreRepo.remove(req.keystore._id)
    new SuccessMsgResponse('Logout success').send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getTimeBoundRegisteredUsers = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { startDate, endDate } = req.query
    if(!startDate || !endDate){
      throw new BadRequestError('Start date and end date are required')
    }
    const startDateTime = new Date(startDate as string)
    const endDateTime = new Date(endDate as string)
    const timeBoundUsers = await userRepo.findAllTimeBoundRegisteredUsers(startDateTime, endDateTime)
    new SuccessResponse('Active registered in Time Frame', { count: timeBoundUsers }).send(res)
  } catch (error: any) {
    handleErrorResponse(error, res)
  }
})