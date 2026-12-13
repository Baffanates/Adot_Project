/* eslint-disable @typescript-eslint/no-var-requires */
import { SuccessResponse } from '../../../core/ApiResponse'
import { ProtectedRequest, PublicRequest } from 'app-request'
import crypto from 'crypto'
import userAdminRepo from '../../user/repository/userAdminRepo'
import {  AuthFailureError, BadRequestError, InternalError, ConflictError} from '../../../core/ApiError'
import { createAdminTokens } from '../../../auth/authUtils'
import asyncHandler from '../../../helpers/asyncHandler'
import { getAdminUserData } from '../../user/controllers/utils'
import resetRepo from '../../user/repository/resetRepo'
import bcrypt from 'bcrypt'
import _ from 'lodash'
import AdminUser from '../model/adminUserModel'
import mongoose from 'mongoose'
import keystoreRepo from '../../user/repository/keystoreRepo'
import cloudinary from '../../../config/cloudinary'
import { google } from 'googleapis'
import { handleErrorResponse } from '../../../helpers/errorHandle'

export const generateResetToken = async (email: string): Promise<any> => {
  const resetToken = crypto.randomBytes(32).toString('hex')
  const expirationTime = new Date(Date.now() + 7 * 24 * 60 * 60 * 1000) 

  const user = await resetRepo.findByEmail(email)

  if (user) {
    throw new ConflictError("token already exists!")
  }
  
  await resetRepo.create(email, resetToken, expirationTime)
  return resetToken
}

const sendPasswordResetEmail = async (email: string, resetToken: string): Promise<void> => {
  const resetLink = `https://adot-backend-ij7jnmwh2q-zf.a.run.app/api/v1/admin/reset-password?token=${resetToken}`
  await sendEmailWithResetLink(email, resetLink)
}

export const checkValidToken = asyncHandler(async (req: PublicRequest, res) => {
  try {
  const token = req.query.token

  if (typeof token == "string") {
    const isValid = await resetRepo.checkTokenValidity(token)
    if (isValid) {
      return res.redirect(`https://admin.adot.life/login/reset-password?token=${token}`)
    }
  }

  return res.redirect('https://admin.adot.life/error')
} catch(error){
  handleErrorResponse(error, res)
}})

export const changePassword = asyncHandler(async (req: PublicRequest, res) => {
  try{
  const token = await resetRepo.checkTokenValidity(req.body.resetToken)
  
  if (!token) {
    throw new BadRequestError("url has expired")
  }

  const user = await userAdminRepo.findByEmail(token.email)
  
  if (!user) {
    throw new BadRequestError("User not found")
  }
  const saltRounds = 10
  const passwordHash = await bcrypt.hash(req.body.newPassword, saltRounds)
  
  user.password = passwordHash
  user.isVerified = true
  await userAdminRepo.updateInfo(user)
  resetRepo.deleteByToken(token.resetToken)
  return new SuccessResponse('Password updated', {}).send(res)
}catch(error){
  handleErrorResponse(error, res)
}})

async function sendEmailWithResetLink(email: string, resetLink: string): Promise<void> {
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
            We received a request to reset the password associated with your account. If you initiated this request, please follow the link below to reset your password.
            If you did not request a password reset, you can ignore this email, and your account will remain secure.
          </p>

          <p>
            <strong>Reset Password Link:</strong> <a href="${resetLink}" style="color: #007bff;">${resetLink}</a>
          </p>

          <p>
            For security reasons, this link will expire in 7 days.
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

export const forgotPassword = asyncHandler(async (req: PublicRequest, res) => {
  const user = await userAdminRepo.findByEmail(req.body.email)

  if (!user) {
    throw new BadRequestError("User not found")
  }

  try {
    const resetToken = await generateResetToken(req.body.email)
    await sendPasswordResetEmail(req.body.email, resetToken)
  
    return new SuccessResponse('Password updated', {}).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const signUp = asyncHandler(async (req: ProtectedRequest, res) => {
  const saltRounds = 10
  let user = null

  if (req.body.email) {
    user = await userAdminRepo.findByEmail(req.body.email)
  }

  if (user) {
    throw new BadRequestError('User already registered')
  }


  const accessTokenKey = crypto.randomBytes(64).toString('hex')
  const refreshTokenKey = crypto.randomBytes(64).toString('hex')

  const password = generatePassword()
  const passwordHash = await bcrypt.hash(password, saltRounds)

  const { user: createdUser, keystore } = await userAdminRepo.create({
    firstName: req.body.firstName,
    lastName: req.body.lastName,
    phoneNumber: req.body.phoneNumber,
    email: req.body.email,
    password: passwordHash,
    role: req.body.role,
    profileImage: req.body.profileImage,
  } as unknown as AdminUser,
    accessTokenKey,
    refreshTokenKey,
  )

  const email = req.body.email
  const resetToken = await generateResetToken(email)
  await sendPasswordResetEmail(email, resetToken).then(() => {
  })
  .catch((error) => {
    handleErrorResponse(error, res)
  })
  
  const tokens = await createAdminTokens(
    createdUser,
    keystore.primaryKey,
    keystore.secondaryKey,
  )
  const userData = await getAdminUserData(createdUser)
  
  new SuccessResponse('Signup Successful', {
    user: userData,
    tokens: tokens,
  }).send(res)
})

export const getAdminUsersController = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { verified, notVerified } = await userAdminRepo.getAdminUsers()

    new SuccessResponse('Admin users fetched successfully', {
      verified,
      notVerified,
    }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const login = asyncHandler(async (req: PublicRequest, res) => {
  try{
    const adminUser = await userAdminRepo.findByEmail(req.body.email)

    if (!adminUser) throw new BadRequestError('User not registered')
    if (adminUser.isActive == false) throw new BadRequestError('User is no longer active')
    if (adminUser.isVerified == false) throw new BadRequestError('User not verified')

    const isPasswordValid = await bcrypt.compare(req.body.password, adminUser.password)
    if (!isPasswordValid) throw new AuthFailureError('Authentication failure')

    const accessTokenKey = crypto.randomBytes(64).toString('hex')
    const refreshTokenKey = crypto.randomBytes(64).toString('hex')

    await keystoreRepo.createAdmin(adminUser, accessTokenKey, refreshTokenKey)
    const tokens = await createAdminTokens(adminUser, accessTokenKey, refreshTokenKey)
    const userData = await getAdminUserData(adminUser)

    new SuccessResponse('Login Success', {
      user: userData,
      tokens: tokens,
      profile: _.pick(adminUser, ['firstName', 'lastName', 'phoneNumber', 'email', 'profileImage', 'role'])
    }).send(res)
  }
  catch(error){
    handleErrorResponse(error, res)
  }


})

export const getAdminUserById = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { id } = req.params
    const objectId = new mongoose.Types.ObjectId(id)
    const user = await userAdminRepo.findById(objectId)
    
    if (!user) {
      throw new BadRequestError("User not found")
    }
    new SuccessResponse("User found", user).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const getAllAdminUser = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const users = await userAdminRepo.findAll()
    new SuccessResponse("User found", users).send(res)
  } catch(error) {
    handleErrorResponse(error, res)
  }})

  export const getAllAdminUsersByRole = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
  
      const users = await userAdminRepo.findByRole(req.query.role as string)
      new SuccessResponse("User found", users).send(res)
    } catch {
      throw new InternalError("Could not get Users with this role")
    }})

    export const searchUser = asyncHandler(async (req: ProtectedRequest, res) => {

      const query = req.query.query as string
      if (!query || query === '') {
        return new BadRequestError('No parameter passed')
      }
      try {
        const users = await userAdminRepo.search(query)
        new SuccessResponse('Users found', users).send(res)
      } catch (error) {
        handleErrorResponse(error, res)
      }
    })
    
  export const getMyProfile = asyncHandler(async (req: ProtectedRequest, res) => {
    try{
    const user = await userAdminRepo.findPrivateProfileById(req.user._id)
    if (!user) throw new BadRequestError('User could not be found')
  
    return new SuccessResponse(
      'success',
      {user}
    ).send(res)
  }catch(error){
    handleErrorResponse(error, res)
  }})
  
  export const updateProfile = asyncHandler(async (req: ProtectedRequest, res) => {
    try{
    const user = await userAdminRepo.findPrivateProfileById(req.user._id)
  
    if (!user) throw new BadRequestError('User not registered')
    if (req.body.firstName) user.firstName = req.body.firstName
    if (req.body.lastName) user.lastName = req.body.lastName
  
    if (req.file){
       const cloudinaryImage = await cloudinary.uploader.upload(req.file.path, {
        folder: '/Adot/Images',
        use_filename: true,
      }); user.profileImage = cloudinaryImage?.secure_url
    }
    await userAdminRepo.updateInfo(user)
  
  
    return new SuccessResponse('Profile updated', user).send(res)
  }catch(error){
    handleErrorResponse(error, res)
  }})

  export const updateRole = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
      const user = await userAdminRepo.findById(req.body._id)
      if (!user) {
        throw new BadRequestError("User not found")
      }
      
      user.role = req.body.newRole
      await userAdminRepo.updateInfo(user)
      return new SuccessResponse('Role updated', {}).send(res)
    } catch (error){
      handleErrorResponse(error, res)
    }
  })

   
    export const getFilteredUsersByStatusAndRole = asyncHandler(async (req: ProtectedRequest, res) => {
      try {
        const filterOptions = {
          status: req.query.status as 'Pending' | 'Archived' | 'Active',
          roleFilter: req.query.roleFilter as 'All' | 'Admin' | 'Super Admin' | 'Content Manager',
        }
    
        const filteredUsers = await userAdminRepo.findFilteredByStatusAndRole(filterOptions)
    
        return new SuccessResponse('Users found', { filteredUsers }).send(res)
      } catch (error) {
        handleErrorResponse(error, res)
      }
    })
    
    export const deleteAccount = asyncHandler(async(req:ProtectedRequest, res) =>{
      try{
        const {id} = req.params
        const objectId = new mongoose.Types.ObjectId(id)
        const user = await userAdminRepo.findById(objectId)
        if (!user){
          throw new BadRequestError('User not found')
        }
        else{
          user.isActive = false
          await userAdminRepo.updateInfo(user)
          return new SuccessResponse('user deleted successfuly', {}).send(res)
        }
      }catch(error){
        handleErrorResponse(error, res)
      }
    })

    export const getFilteredAndSortUsers = asyncHandler(async (req: ProtectedRequest, res) => {
      try {
        const pageNumber = parseInt(req.query.pageNumber as string)
        const limit = parseInt(req.query.limit as string)
        const roleFilter: string | undefined = req.query.role as string | undefined
        const roleFilterArray: string[] | undefined = roleFilter
          ? roleFilter.split(',').map(role => role.trim())
          : undefined

          const statusFilter: string | undefined = req.query.status as string | undefined
          const statusFilterArray: string[] | undefined = statusFilter
            ? statusFilter.split(',').map(status => status.trim())
            : undefined

        const searchQuery = req.query.keyword as string
        const filterOptions = {
          sortBy: req.query.sortBy as 'name' | 'date' | 'role',
          sortOrder: req.query.sortOrder as 'asc' | 'desc',
          status: statusFilterArray as string [] | undefined,
          role: roleFilterArray as string[] | undefined,
          searchQuery: searchQuery as string | ""
        }
    
        const filteredUsers = await userAdminRepo.findFilteredAndSorted(filterOptions, pageNumber, limit)
    
        return new SuccessResponse('Users found', filteredUsers ).send(res)
      } catch (error) {
        handleErrorResponse(error, res)
      }
    })
    
    
    export const fuzzySearchAdmins = asyncHandler(async (req: ProtectedRequest, res) => {
      try {
        const searchQuery = req.query.keyword as string
        if (!searchQuery || searchQuery === '') {
          throw new BadRequestError('No parameter passed')
        }
        const users = await userAdminRepo.fuzzySearchAdmins(searchQuery)
        new SuccessResponse('Admin users  found', users).send(res)
      } catch (error) {
        handleErrorResponse(error, res)
      }
    })

    export const fuzzySearchUsers = asyncHandler(async (req: ProtectedRequest, res) => {
      try {
        const searchQuery = req.query.query as string
        if (!searchQuery || searchQuery === '') {
          throw new BadRequestError('No parameter passed')
        }
        const users = await userAdminRepo.fuzzySearchUsers(searchQuery)
        new SuccessResponse('Users  found', users).send(res)
      } catch (error) {
        handleErrorResponse(error, res)
      }
    })
