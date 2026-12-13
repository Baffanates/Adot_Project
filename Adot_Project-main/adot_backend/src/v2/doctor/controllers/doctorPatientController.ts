import { ProtectedRequest } from 'app-request'
import mongoose, { Types } from 'mongoose'
import { BadRequestResponse, NotFoundResponse, SuccessResponse } from '../../../core/ApiResponse'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import doctorPatients from '../models/doctorPatientModel'
import doctorAuthRepo from '../repositories/doctorAuthRepo'
import doctorPatientRepo from '../repositories/doctorPatientRepo'
import { BadRequestError, ConflictError, InternalError, NotFoundError } from '../../../core/ApiError'
import userRepo from '../../../v1/user/repository/userRepo'
import crypto from 'crypto'
import bcrypt from 'bcrypt'
import User from '../../../v1/user/model/userModel'
import keystoreRepo from '../../../v1/user/repository/keystoreRepo'
import { generateOTP, generatePassword, sendPassword } from '../../../helpers/otp'
import otpRepo from '../repositories/otpRepo'
import { sendSMS } from '../../../helpers/otp'
import { createTokens } from '../../../auth/authUtils'
import { getUserData } from '../../../v1/user/controllers/utils'
import conversationRepo from '../../chat/repository/conversationRepository'

export const getAllMyPatients = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        
        const statusFilter: string | undefined = req.query.status as string | undefined
        const statusFilterArray: string[] | undefined = statusFilter
        ? statusFilter.split(',').map(status => status.trim())
        : undefined
        
        const trimesterFilter: string | undefined = req.query.trimester as string | undefined
        const trimesterFilterArray: string[] | undefined = trimesterFilter
          ? trimesterFilter.split(',').map(trimester => trimester.trim())
          : undefined

        const keyword = req.query.keyword as string
        const docId = new mongoose.Types.ObjectId(req.user._id)
        const doctor = await doctorAuthRepo.findById(docId)
        if (!doctor) {
            new NotFoundResponse('Doctor Not Found').send(res)
        }
        if (!doctor?.isActive) {
            new BadRequestResponse('Doctor no longer active').send(res)
        }
        if (!doctor?.isVerified) {
            new BadRequestResponse('Doctor is not verified yet').send(res)
        }
        const limit = parseInt(req.query.limit as string)
        const pageNumber = parseInt (req.query.pageNumber as string)
        const filterOptions = {
            sortBy: req.query.sortBy as | 'dueDate',
            sortOrder: req.query.sortOrder as 'asc' | 'desc',
            status: statusFilterArray as string [] | undefined,
            trimester: trimesterFilterArray as string[] | undefined,
            searchQuery: keyword as string | "",
            limit :limit as number,
            pageNumber :pageNumber as number
          }
        const patients = await doctorPatientRepo.findAllPatients(docId, filterOptions)

        new SuccessResponse('Patients Found', patients).send(res)
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }
})

export const addPatient = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const docId = req.user._id
        const doctor = await doctorAuthRepo.findById(docId)
        if (!doctor) {
            new NotFoundResponse('Doctor Not Found').send(res)
        }
        if (!doctor?.isActive) {
            new BadRequestResponse('Doctor no longer active')
        }
        if (!doctor?.isVerified) {
            new BadRequestResponse('Doctor is not verified yet')
        }
        const { patient, HIV, VDRL, HBSAG, Pelvimetry, abortion,numberOfAbortion,SVD,CS } = req.body
        const exist = await doctorPatientRepo.findPatientAndDoctor(docId,patient)
        if(exist) throw new BadRequestError('This user is already your patient')
        const newPatientData: doctorPatients = {
            doctor: docId,
            patient: patient,
            HIV: HIV ? HIV : null,
            VDRL: VDRL ? VDRL : null,
            HBSAG: HBSAG ? HBSAG : null,
            SVD:SVD? SVD:null,
            abortion:abortion? abortion: null,
            numberOfAbortion: numberOfAbortion? numberOfAbortion:null,
            CS: CS? CS: null,
            Pelvimetry: Pelvimetry ? Pelvimetry : null,
            requestStatus: false,
        }
        const user = await userRepo.findById(patient)
        if(!user) throw new BadRequestError('User could not be found')
        user.addedBy = req.user._id
        await userRepo.updateInfo(user)
        const addeddoctorPatient = await doctorPatientRepo.create(newPatientData)
        new SuccessResponse("Doctor Patient instance added", addeddoctorPatient).send(res)
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }
})

export const getPatientInfo = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const docId =req.user._id
        const doctor = await doctorAuthRepo.findById(docId)
        if (!doctor) {
            new NotFoundResponse('Doctor Not Found').send(res)
        }
        if (doctor?.isActive) {
            new BadRequestResponse('Doctor no longer active')
        }
        if (doctor?.isVerified) {
            new BadRequestResponse('Doctor is not verified yet')
        }
        const {id} = req.params
        const patientId = new Types.ObjectId(id)
        const patientInfo = await doctorPatientRepo.getPatientInfo(patientId)
        const doctorPatientInfo = await doctorPatientRepo.getdoctorPatientInfo(patientId, docId)
        if (!doctorPatientInfo){
            new NotFoundResponse('Patient is not listed for current doctor').send(res)
        }
        const combinedInfo = {
            ...patientInfo,
            ...doctorPatientInfo
        }
        
        new SuccessResponse("Patient info found", combinedInfo).send(res)
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }

})


export const updatePatientInfo = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const userId = req.query.userId as string
        const doctorId = req.user._id
        if (userId == undefined) throw new BadRequestError('User Id is required')
        const userObjectId = new Types.ObjectId(userId)
        const document = await doctorPatientRepo.getdoctorPatientInfo(userObjectId, doctorId)
        if (!document) throw new BadRequestError('You are not allowed to update this user data')
        if (!document) throw new NotFoundError('The data could not be found')
        if (typeof req.body.HIV !== 'undefined')  document.HIV = req.body.HIV
        if (typeof req.body.HBSAG !== 'undefined') document.HBSAG = req.body.HBSAG 
        if (typeof req.body.Pelvimetry !== 'undefined') document.Pelvimetry = req.body.Pelvimetry
        if (typeof req.body.VDRL !== 'undefined') document.VDRL = req.body.VDRL 
        if (typeof req.body.abortion !== 'undefined') document.abortion = req.body.abortion
        if (typeof req.body.numberOfAbortion !== 'undefined') document.numberOfAbortion = req.body.numberOfAbortion
        if (typeof req.body.CS !== 'undefined') document.CS = req.body.CS
        if (typeof req.body.SVD !== 'undefined') document.SVD = req.body.SVD 
        if(document) {
          const updatedInfo = await doctorPatientRepo.updatePatientInfo(document, document?._id)
          new SuccessResponse('Patient data updated successfully', { updatedInfo }).send(res)
        }
          
    }
    catch (error: any) {
        handleErrorResponse(error, res)
    }

})

export const findUserByPhoneNumber = asyncHandler(async (req:ProtectedRequest, res) => {
    try{
    const phoneNumber = req.body.phoneNumber as string

    const user = await userRepo.findByPhone(phoneNumber)
    if(!user) throw new BadRequestError('User could not be found')
    new SuccessResponse('User found', user).send(res)
    }
    catch(error){
        handleErrorResponse(error, res)
    }

})


export const addNewPatient = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const docId = new mongoose.Types.ObjectId(req.user._id)
        const doctor = await doctorAuthRepo.findById(docId)
        if (!doctor) {
            new NotFoundResponse('Doctor Not Found').send(res)
        }
        if (!doctor?.isActive) {
            new BadRequestResponse('Doctor no longer active')
        }
        if (!doctor?.isVerified) {
            new BadRequestResponse('Doctor is not verified yet')
        }

      const saltRounds = 10
      let user = null
      if (req.body.phoneNumber )
      {
        if (req.body.phoneNumber.startsWith('+251'))
      {
      user = await userRepo.findByPhone(req.body.phoneNumber)
      if (user) {
        if (!user.isVerified)
          throw new BadRequestError('User not verified, please check your SMS for password to login')
        throw new ConflictError("User already registered, go to login to access your profile.")
  
      }}
      else if (req.body.email) {
        user = await userRepo.findByEmail(req.body.email)
        if (user) {
          if (!user.isVerified)
            throw new BadRequestError('User not verified, please check your email for password to login')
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
  
      const password = generatePassword(4)
  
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
        addedBy:req.user._id
  
      } as unknown as User,
      )
      const keystore = await keystoreRepo.create(createdUser, accessTokenKey, refreshTokenKey)
      const OTPGenerated = generateOTP(6)
      
      if (req.body.phoneNumber && req.body.phoneNumber.startsWith('+251')){
        const testPhoneNumber = process.env.TEST_PHONE_NUMBER || ""
        if (req.body.phoneNumber == testPhoneNumber) {
          await otpRepo.create({
            phoneNumber: req.body.phoneNumber,
            otpCode: '000000',
          })
        }
     
        else{
          await sendSMS(req.body.phoneNumber,'Hello ' + createdUser.firstName + ' your doctor invited you to use Adot. Please use this password to login ' + password +'.\nIf you do not have the app downloaded you can access it using this link https://play.google.com/store/apps/details?id=org.a2sv.adot_mobile')
          await otpRepo.create({
            phoneNumber: req.body.phoneNumber,
            otpCode: OTPGenerated,
          })
        }
        
      }
      else if (req.body.email){
        await sendPassword(req.body.email, password, createdUser.firstName)
            await otpRepo.create({
              email: req.body.email,
              otpCode: OTPGenerated,
            })
      }
      else {
        throw new BadRequestError('We only support Ethiopian country code for phone verification. Please use your email')
      } 
      if(!createdUser) throw new InternalError('User could not be created')
      const tokens = await createTokens(
        createdUser,
        keystore.primaryKey,
        keystore.secondaryKey,
      )
      const userData = await getUserData(createdUser)
      
      const { HIV, VDRL, HBSAG, Pelvimetry, abortion,numberOfAbortion,SVD,CS } = req.body

        const newPatientData: doctorPatients = {
            doctor: docId,
            patient: createdUser._id,
            HIV: HIV ? HIV : null,
            VDRL: VDRL ? VDRL : null,
            HBSAG: HBSAG ? HBSAG : null,
            SVD:SVD? SVD:null,
            abortion:abortion? abortion: null,
            numberOfAbortion: numberOfAbortion? numberOfAbortion:null,
            CS: CS? CS: null,
            Pelvimetry: Pelvimetry ? Pelvimetry : null,
            requestStatus: false,
        }
      const addeddoctorPatient = await doctorPatientRepo.create(newPatientData)
      new SuccessResponse('User created successfully', {
        doctorPatient:addeddoctorPatient,
        user: userData,
        tokens: tokens,
      }).send(res)
  
    } catch (error) {
      handleErrorResponse(error, res)
    }
  })
  export const getPatientsNext30Days = asyncHandler(async (req: ProtectedRequest, res) => {
    try {
        const docId = req.user._id
        const patients = await doctorPatientRepo.findPatientsNext30Days(docId)

        new SuccessResponse('Patients with due date in the next 30 days', patients).send(res)
    } catch (error: any) {
        handleErrorResponse(error, res)
    }
})
  

export const updateConnection = asyncHandler(async(req:ProtectedRequest, res) => {
  try{
    const id = new Types.ObjectId(req.params.id)
    const currentUserId = new Types.ObjectId(req.user._id)
    const currentUserType = await conversationRepo.identifyUserType(currentUserId)
    let doctorPatient = null
    if(currentUserType == 'Doctors')
      {
      doctorPatient = await doctorPatientRepo.getdoctorPatientInfo(id, currentUserId)
      }
    if (currentUserType == 'User') {
      doctorPatient = await doctorPatientRepo.getdoctorPatientInfo(currentUserId, id)

    }
    if (!doctorPatient) {
      throw new NotFoundError('Doctor-Patient connection could not be found')
    }
    doctorPatient.isConnected = !doctorPatient.isConnected
    const updateConnection = await doctorPatientRepo.updatePatientInfo(doctorPatient, doctorPatient._id)
    if (updateConnection){
      let msg = ''
      if (doctorPatient.isConnected){
        msg = 'Connection opened again'
      }
      else{
        msg = 'Connection closed'
      }
      new SuccessResponse(msg, updateConnection).send(res)
    }
    else{
      throw new InternalError('Connection could not be updated')
    }
  }
  catch(error){
    handleErrorResponse(error, res)
  }
})
  