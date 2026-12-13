import { ProtectedRequest, PublicRequest } from 'app-request'
import bcrypt from 'bcrypt'
import crypto from 'crypto'
import { google } from 'googleapis'
import _ from 'lodash'
import mongoose from 'mongoose'
import { createDoctorTokens } from '../../../auth/authUtils'
import cloudinary from '../../../config/cloudinary'
import { AuthFailureError, BadRequestError } from '../../../core/ApiError'
import { SuccessMsgResponse, SuccessResponse } from '../../../core/ApiResponse'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { generateOTP, sendEmail } from '../../../helpers/otp'
import { getDoctorUserData } from '../../../v1/user/controllers/utils'
import keystoreRepo from '../../../v1/user/repository/keystoreRepo'
import otpRepo from '../../doctor/repositories/otpRepo'
import Doctors from '../models/doctorModel'
import doctorAuthRepo from '../repositories/doctorAuthRepo'



export const changePassword = asyncHandler(async (req: ProtectedRequest, res) => {
  try {

    const user = await doctorAuthRepo.findByEmail(req.user.email)

    if (!user) {
      throw new BadRequestError("User not found")
    }
    const saltRounds = 10
    const passwordHash = await bcrypt.hash(req.body.newPassword, saltRounds)

    user.password = passwordHash
    user.isVerified = true
    await doctorAuthRepo.updateInfo(user)
    return new SuccessMsgResponse('Password updated').send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

async function sendEmailWithPassword(email: string, password: string): Promise<void> {
  const OAuth2 = google.auth.OAuth2

  const oauth2Client = new OAuth2(
    process.env.CLIENT_ID,
    process.env.CLIENT_SECRET,
    'https://developers.google.com/oauthplayground'
  )


  // Set the credentials obtained by running the OAuth2 flow
  const refreshToken = process.env.REFRESH_TOKEN

  oauth2Client.setCredentials({
    refresh_token: refreshToken
  })

  const gmail = google.gmail({
    version: 'v1',
    auth: oauth2Client
  })

  try {
    const body =
      `
      <html>
        <body style="font-family: Arial, sans-serif;">

        <p>Hi there,</p>
        
          <p>
          "Congratulations! Your registration with Adot as a doctor has been successfully completed. Please utilize the provided password to access your account. Upon logging in, we strongly recommend changing your password to enhance the security of your account."

          </p>

          <p>
            <strong> Your password is:</strong> <a href="${password}" style="color: #007bff;">${password}</a>
          </p>

          <p>
            Thank you for using our services.
          </p>

          <p>
            Best regards,<br/>
            Adot Team
          </p>

        </body>
      </html>`

    await gmail.users.messages.send({
      userId: 'me',
      requestBody: {
        raw: makeEmail(email, 'OTP Verification', body).toString('base64')
      }
    })
  } catch (error: any) {
    // eslint-disable-next-line no-console
    console.error('Error sending email:', error.message)
  }
}

function makeEmail(to: any, subject: any, body: any) {
  const boundary = 'boundary-string'
  const email = [
    `To: ${to}`,
    `Subject: ${subject}`,
    'MIME-Version: 1.0',
    `Content-Type: multipart/alternative; boundary=${boundary}`,
    '',
    `--${boundary}`,
    'Content-Type: text/plain; charset="UTF-8"',
    'Content-Transfer-Encoding: 7bit',
    '',
    'This is a plain text version.',
    '',
    `--${boundary}`,
    'Content-Type: text/html; charset="UTF-8"',
    'Content-Transfer-Encoding: 7bit',
    '',
    body,
    `--${boundary}--`
  ].join('\n')
  const encodedEmail = Buffer.from(email)
  return encodedEmail
}


function generatePassword(): string {
  const passwordLength = 12
  const characters =
    'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*'

  const getRandomInt = (max: number): number => {
    return Math.floor(Math.random() * Math.floor(max))
  }

  return Array.from({ length: passwordLength }, () => {
    return characters[getRandomInt(characters.length)]
  }).join('')
}

export const signUp = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const saltRounds = 10
    let user = null

    if (req.body.email) {
      user = await doctorAuthRepo.findByEmail(req.body.email)
    }

  if (user) {
    throw new BadRequestError('User already registered')
  }
 
  const accessTokenKey = await crypto.randomBytes(64).toString('hex')
  const refreshTokenKey = await crypto.randomBytes(64).toString('hex')

  const password = await generatePassword()
  const passwordHash = await bcrypt.hash(password, saltRounds)
  
  const { user: createdUser} = await doctorAuthRepo.create({
    firstName: req.body.firstName,
    lastName: req.body.lastName,
    phoneNumber: req.body.phoneNumber,
    email: req.body.email,
    password: passwordHash,
  } as unknown as Doctors)

  const keystore = await keystoreRepo.createDoctor(
    createdUser,
    accessTokenKey,
    refreshTokenKey,
  )
  const email = req.body.email

    const OTPGenerated = await generateOTP(6)
    await otpRepo.create({ email: req.body.email, otpCode: OTPGenerated, })
    await sendEmailWithPassword(email, password).then(() => {
    })
      .catch((error) => {
        handleErrorResponse(error, res)
      })

    const tokens = await createDoctorTokens(
      createdUser,
      keystore.primaryKey,
      keystore.secondaryKey,
    )
    const userData = await getDoctorUserData(createdUser)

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
    const user = await doctorAuthRepo.findByEmail(req.body.email)

    if (!user) throw new BadRequestError('User not registered')
    if (user.isActive == false) throw new BadRequestError('User is no longer active')

    const isPasswordValid = await bcrypt.compare(req.body.password, user.password)

    if (!isPasswordValid) throw new AuthFailureError('Authentication failure')

    const accessTokenKey = crypto.randomBytes(64).toString('hex')
    const refreshTokenKey = crypto.randomBytes(64).toString('hex')

    await keystoreRepo.createDoctor(user, accessTokenKey, refreshTokenKey)
    const tokens = await createDoctorTokens(user, accessTokenKey, refreshTokenKey)
    const userData = await getDoctorUserData(user)
    let isComplete = true
    const requiredProperties = ['hospitalName','yearOfExperince', 'fieldOfSpecialization']
    for (const prop of requiredProperties) {
      if (!(prop in user)) {
        isComplete = false
        break
      }
    }

    if (req.body.deviceToken){
      user.deviceToken = req.body.deviceToken
      await doctorAuthRepo.updateInfo(user)
    }

    new SuccessResponse('Login Success', {
      user: userData,
      tokens: tokens,
      profile: _.pick(user, ['firstName', 'lastName', 'phoneNumber', 'email', 'profileImage','isVerified']),
      profileComplete: isComplete
    }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getDoctorById = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const user = await doctorAuthRepo.findById(objectId)

    if (!user) {
      throw new BadRequestError("User not found")
    }
    new SuccessResponse("User found", user).send(res)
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

export const getMyProfile = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const user = await doctorAuthRepo.findPrivateProfileById(req.user._id)
    if (!user) throw new BadRequestError('User could not be found')

    return new SuccessResponse(
      'success',
      { user }
    ).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const updateProfile = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const user = await doctorAuthRepo.findPrivateProfileById(req.user._id)

    if (!user) throw new BadRequestError('User not registered')
    if (req.body.firstName) user.firstName = req.body.firstName
    if (req.body.lastName) user.lastName = req.body.lastName
    if (req.body.hospitalName) user.hospitalName = req.body.hospitalName
    if (req.body.yearOfExperince) user.yearOfExperince = req.body.yearOfExperince
    if (req.body.fieldOfSpecialization) user.fieldOfSpecialization = req.body.fieldOfSpecialization
    if (req.body.timeAvailablity) user.timeAvailablity = req.body.timeAvailablity
    if (req.body.title) user.title = req.body.title
    if (req.body.bio) user.bio = req.body.bio

    if (req.file) {
      const cloudinaryImage = await cloudinary.uploader.upload(req.file.path, {
        folder: '/Adot/Images',
        use_filename: true,
      }); user.profileImage = cloudinaryImage?.secure_url
    }
    await doctorAuthRepo.updateInfo(user)


    return new SuccessResponse('Profile updated', user).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const deleteAccount = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const user = await doctorAuthRepo.findById(objectId)
    if (!user) {
      throw new BadRequestError('User not found')
    }
    else {
      user.isActive = false
      await doctorAuthRepo.updateInfo(user)
      return new SuccessResponse('user deleted successfuly', {}).send(res)
    }
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const sendOtp = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const OTPGenerated = await generateOTP(6)
    const { email } = req.body
    if (!email) throw new BadRequestError('Email is required')
    const user = await otpRepo.findByEmail(email)
    if (!user)
      throw new BadRequestError('User not registered')
    else {
      await sendEmail(email, OTPGenerated)
      user.otpCode = OTPGenerated
      await otpRepo.update(user)
    }
    new SuccessMsgResponse('Otp sent').send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})


export const verifyOtpReset = asyncHandler(async (req: PublicRequest, res) => {
  try {
    const { email, otpCode } = req.body
    const checkOtp = await otpRepo.findByEmail(email)
    if (!email || !otpCode) throw new BadRequestError('Please provide both otp code and email')
    if (!checkOtp) {
      throw new BadRequestError('Otp not send to this email')
    }
    else if (checkOtp.otpCode === otpCode)
      new SuccessMsgResponse('Correct Verification code').send(res)

    else {
      throw new BadRequestError('Wrong verification code')
    }
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const resetPassword = asyncHandler(async (req: PublicRequest, res) => {
  try {
    const { newPassword, email } = req.body
    if (!email) throw new BadRequestError('Email is required')
    const user = await doctorAuthRepo.findByEmail(email)
    if (user) {
      const saltRounds = 10
      const passwordHash = await bcrypt.hash(newPassword, saltRounds)
      const isSame = await bcrypt.compare(newPassword, user.password)
      if (isSame) throw new BadRequestError('You used this password before, please update it')
      user.password = passwordHash
      await doctorAuthRepo.updateInfo(user)
      return new SuccessMsgResponse('Password updated').send(res)
    }
    else {
      throw new BadRequestError('User not found')
    }
  } catch (error) {
    handleErrorResponse(error, res)
  }
}
)