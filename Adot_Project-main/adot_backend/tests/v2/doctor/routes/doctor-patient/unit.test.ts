import request from 'supertest'
import app from '../../../../setup'
import crypto from 'crypto'
import { generatePassword, generateOTP } from '../../../../../src/helpers/otp'
import keystoreRepo from '../../../../../src/v1/user/repository/keystoreRepo'
import doctorAuthRepo from '../../../../../src/v2/doctor/repositories/doctorAuthRepo'
import doctorPatientRepo from '../../../../../src/v2/doctor/repositories/doctorPatientRepo'
import userRepo from '../../../../../src/v1/user/repository/userRepo'
import { isAuthorizedDoctor } from '../../../../../src/middlewares/doctor/authorization'
import { Types } from 'mongoose'
import User from '../../../../../src/v1/user/model/userModel'



jest.mock('../../../../../src/v2/doctor/repositories/doctorAuthRepo', () => ({
  findById: jest.fn(),
}))
jest.mock('../../../../../src/v2/doctor/repositories/doctorPatientRepo', () => ({
  findPatientAndDoctor: jest.fn(),
  create: jest.fn(),
}))
jest.mock('../../../../../src/v1/user/repository/userRepo', () => ({
  findById: jest.fn(),
}))
jest.mock('../../../../../src/middlewares/doctor/authorization', () => ({
  isAuthorizedDoctor: jest.fn(),
}))
jest.mock('../../../../../src/v1/user/repository/userRepo', () => ({
    findByPhone: jest.fn(),
  }))

const doctorId = new Types.ObjectId()
const patientId = new Types.ObjectId()


describe('Doctor Patient Routes', () => {
  beforeEach(() => {
    jest.clearAllMocks()
    ;(isAuthorizedDoctor as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { _id: doctorId }
      next()
    })
  })

  it('should successfully add a patient', async () => {
    const doctor = { _id: doctorId, isActive: true, isVerified: true }
    const patient = { _id: patientId, addedBy: null }

    ;(doctorAuthRepo.findById as jest.Mock).mockResolvedValueOnce(doctor)
    ;(doctorPatientRepo.findPatientAndDoctor as jest.Mock).mockResolvedValueOnce(null)
    ;(userRepo.findById as jest.Mock).mockResolvedValueOnce(patient)
    ;(doctorPatientRepo.create as jest.Mock).mockResolvedValueOnce({
      doctor: doctorId,
      patient: patientId,
      HIV: null,
      VDRL: null,
      HBSAG: null,
      Pelvimetry: null,
      abortion: null,
      numberOfAbortion: null,
      SVD: null,
      CS: null,
      requestStatus: false,
    })

    const response = await request(app)
      .post('/api/v2/doctor/addDoctorPatient')
      .send({ patient: patientId })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Doctor Patient instance added',
      data: {
        doctor: doctorId.toHexString(),
        patient: patientId.toHexString(),
        HIV: null,
        VDRL: null,
        HBSAG: null,
        Pelvimetry: null,
        abortion: null,
        numberOfAbortion: null,
        SVD: null,
        CS: null,
        requestStatus: false,
      },
    })
  })

  it('should return 404 if doctor is not found', async () => {
    (doctorAuthRepo.findById as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .post('/api/v2/doctor/addDoctorPatient')
      .send({ patient: patientId })

    expect(response.status).toBe(404)
    expect(response.body).toEqual({ statusCode: '404', message: 'Doctor Not Found' })
  })


  it('should return 400 if patient is already added', async () => {
    const doctor = { _id: doctorId, isActive: true, isVerified: true }
    const existingPatient = { doctor: doctorId, patient: patientId }

    ;(doctorAuthRepo.findById as jest.Mock).mockResolvedValueOnce(doctor)
    ;(doctorPatientRepo.findPatientAndDoctor as jest.Mock).mockResolvedValueOnce(existingPatient)

    const response = await request(app)
      .post('/api/v2/doctor/addDoctorPatient')
      .send({ patient: patientId })

    expect(response.status).toBe(400)
    expect(response.body).toEqual({ statusCode: '400', message: 'This user is already your patient' })
  })

  it('should return 400 if user could not be found', async () => {
    const doctor = { _id: doctorId, isActive: true, isVerified: true }

    ;(doctorAuthRepo.findById as jest.Mock).mockResolvedValueOnce(doctor)
    ;(doctorPatientRepo.findPatientAndDoctor as jest.Mock).mockResolvedValueOnce(null)
    ;(userRepo.findById as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .post('/api/v2/doctor/addDoctorPatient')
      .send({ patient: patientId })

    expect(response.status).toBe(400)
    expect(response.body).toEqual({ statusCode: '400', message: 'User could not be found' })
  })

  it('should return 500 when an error occurs during the operation', async () => {
    const errorMessage = 'Internal Server Error'
    ;(doctorAuthRepo.findById as jest.Mock).mockRejectedValueOnce(new Error(errorMessage))

    const response = await request(app)
      .post('/api/v2/doctor/addDoctorPatient')
      .send({ patient: patientId })

    expect(response.status).toBe(500)
    expect(response.body).toEqual({ message: errorMessage, statusCode: '500' })
  })

  const mockFindByPhone = userRepo.findByPhone as jest.MockedFunction<typeof userRepo.findByPhone>

  it('should successfully find a user by phone number', async () => {
    const mockUser: User = {
      _id: new Types.ObjectId(), 
      firstName: 'John',
      lastName: 'Doe',
      phoneNumber: '+251912345678',
      email: 'john.doe@example.com',
      password: 'password123',
      role: 'Mother',
      profileImage: '',
      bloodType: 'A+',
      lastManstrialCycle: new Date(),
      gestationalAge: 12,
      dueDate: new Date(),
      trimester: 1,
      savedInsights: [],
      dateOfBirth: new Date(),
      numofchildren: 0,
      weightData: {
        trimester1: 0,
        trimester2: 0,
        trimester3: 0,
      },
      isDiabetic: false,
      isHypotensive: false,
      isHypertensive: false,
      isVerified: true,
      isActive: true,
      deviceToken: '',
      createdAt: new Date(),
      updatedAt: new Date(),
      coin: 0,
      firstUltrasoundDate: new Date(),
      isDelivered: true,
      deliveryDate:new Date(),
      deliveryLocation:"Home",
      deliveryType: "Vaginal",
      deliveryComplications:"nothing",
      condition:["Preclamsia"],    
    }
  
    mockFindByPhone.mockResolvedValueOnce(mockUser)
  
    const phoneNumber = '+251912345678'
  
    const response = await request(app)
      .post('/api/v2/doctor/search/user')
      .send({ phoneNumber })
  
    const expectedUser = {
      ...mockUser,
      _id: mockUser._id.toString(),
      lastManstrialCycle: mockUser.lastManstrialCycle.toISOString(),
      gestationalAge: mockUser.gestationalAge,
      dueDate: mockUser.dueDate.toISOString(),
      dateOfBirth: mockUser.dateOfBirth.toISOString(),
      firstUltrasoundDate: mockUser.firstUltrasoundDate.toISOString(),
      createdAt: mockUser.createdAt?.toISOString(),
      updatedAt: mockUser.updatedAt?.toISOString(),
      deliveryDate:mockUser.deliveryDate?.toISOString()
    }
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'User found',
      data: expectedUser,
    })
  })
  it('should return 400 if the user is not found', async () => {
    mockFindByPhone.mockResolvedValueOnce(null)

    const phoneNumber = '+251912345678'

    const response = await request(app)
      .post('/api/v2/doctor/search/user')
      .send({ phoneNumber })

    expect(response.status).toBe(400)
    expect(response.body).toEqual({
      statusCode: '400',
      message: 'User could not be found',
    })
  })

  it('should return 400 for an invalid phone number format', async () => {
    const phoneNumber = 'invalid-phone-number'

    const response = await request(app)
      .post('/api/v2/doctor/search/user')
      .send({ phoneNumber })

    expect(response.status).toBe(400)
    expect(response.body).toEqual({
      statusCode: '400',
      message: 'User could not be found',
    })
  })
  it('should return 500 for a server error', async () => {
    mockFindByPhone.mockRejectedValueOnce(new Error('Internal server error'))

    const phoneNumber = '+251912345678'

    const response = await request(app)
      .post('/api/v2/doctor/search/user')
      .send({ phoneNumber })

    expect(response.status).toBe(500)
    expect(response.body).toEqual({
      statusCode: '500',
      message: 'Internal server error',
    })
  })

  const mockDoctorId = new Types.ObjectId()
  const mockPatientId = new Types.ObjectId()
  
  const mockDoctor = {
    _id: mockDoctorId,
    isActive: true,
    isVerified: true,
    email: 'doctor@example.com',
  }
  
  const mockUser = {
    _id: mockPatientId,
    firstName: 'Jane',
    lastName: 'Doe',
    phoneNumber: '+251912345678',
    email: 'jane@example.com',
    isVerified: true,
  }
  
  const accessTokenKey = crypto.randomBytes(64).toString('hex')
  const refreshTokenKey = crypto.randomBytes(64).toString('hex')

  const mockAddPatientRequest = {
    firstName: 'Jane',
    lastName: 'Doe',
    phoneNumber: '+251912345678',
    email: 'jane@example.com',
    password: '123456',
    dateOfBirth: '1990-01-01',
    role: 'patient',
    profileImage: 'profile.png',
    bloodType: 'O+',
    lastManstrialCycle: '2022-01-01',
    gestationalAge: 10,
    dueDate: '2023-10-01',
    trimester: 'first',
    weight: 70,
    isVerified: false,
    firstUltrasoundDate: '2022-02-01',
    numofchildren: 0,
}
it('should add a new patient successfully', async () => {
  (doctorAuthRepo.findById as jest.Mock).mockResolvedValue(mockDoctor);
  (userRepo.findByPhone as jest.Mock).mockResolvedValue(null);
  (userRepo.findByEmail as jest.Mock).mockResolvedValue(null);
  (userRepo.create as jest.Mock).mockResolvedValue({ user: mockUser });
  (keystoreRepo.create as jest.Mock).mockResolvedValue({
      user: mockUser,
      primaryKey: accessTokenKey,
      secondaryKey: refreshTokenKey,
  });
  (generatePassword as jest.Mock).mockReturnValue('1234');
  (generateOTP as jest.Mock).mockReturnValue('123456')

  const response = await request(app)
      .post('/api/v2/doctor/add/user')
      .send(mockAddPatientRequest)


  expect(response.status).toBe(200)
  expect(response.body).toHaveProperty('message', 'User created successfully')
  expect(response.body.data).toHaveProperty('user')
})

it('should return 404 if doctor is not found', async () => {
    (doctorAuthRepo.findById as jest.Mock).mockResolvedValue(null)

    const response = await request(app)
        .post('/api/v2/doctor/add/user')
        .set('Authorization', `Bearer mockToken`)
        .send(mockAddPatientRequest)

    expect(response.status).toBe(404)
    expect(response.body).toHaveProperty('message', 'Doctor Not Found')
})
it('should return 409 if user with phone number is already registered', async () => {
  (doctorAuthRepo.findById as jest.Mock).mockResolvedValue(mockDoctor);
  (userRepo.findByPhone as jest.Mock).mockResolvedValue(mockUser)

  const response = await request(app)
      .post('/api/v2/doctor/add/user')
      .send(mockAddPatientRequest)

  expect(response.status).toBe(409)
  expect(response.body).toHaveProperty('message', 'User already registered, go to login to access your profile.')
})
it('should return 409 if user with email is already registered', async () => {
  (doctorAuthRepo.findById as jest.Mock).mockResolvedValue(mockDoctor);
  (userRepo.findByEmail as jest.Mock).mockResolvedValue(mockUser)

  const response = await request(app)
      .post('/api/v2/doctor/add/user')
      .send(mockAddPatientRequest)

  expect(response.status).toBe(409)
  expect(response.body).toHaveProperty('message', 'User already registered, go to login to access your profile.')
})

it('should return 400 for missing email or phone number', async () => {
  const requestWithoutContact = { ...mockAddPatientRequest, phoneNumber: '', email: '' }

  const response = await request(app)
      .post('/api/v2/doctor/add/user')
      .send(requestWithoutContact)

  expect(response.status).toBe(400)
  expect(response.body).toHaveProperty('message', 'Email or phone number is required')
})


const mockPatients = [
  {
      doctor: 'doctorId123',
      patient: {
          _id: 'patientId1',
          firstName: 'Jane',
          lastName: 'Doe',
          profileImage: 'image1.jpg',
          trimester: 'first',
          weekOfPregnancy: 12
      },
      HIV: false,
      VDRL: false,
      HBSAG: false,
      Pelvimetry: false,
      abortion: false,
      numberOfAbortion: 0,
      SVD: 1,
      CS: 0,
      additionalNote: 'Sample note',
      requestStatus: true,
      updatedAt: new Date(),
      createdAt: new Date()
  },
]

it('should return a list of patients for the authenticated doctor', async () => {
  (doctorAuthRepo.findById as jest.Mock).mockResolvedValue(mockDoctor);
  (doctorPatientRepo.findAllPatients as jest.Mock).mockResolvedValue({ patient: mockPatients, count: mockPatients.length })

  const response = await request(app)
      .get('/api/v2/doctor/getMyPatients')
      .query({
          sortBy: 'dueDate',
          sortOrder: 'asc',
          status: 'Active',
          trimester: 'first',
          keyword: 'Jane',
          limit: 10,
          pageNumber: 1
      })

  expect(response.status).toBe(200)
  expect(response.body).toHaveProperty('message', 'Patients Found')
  expect(response.body.data).toHaveProperty('patient')  
  expect(response.body.data.patient).toHaveLength(mockPatients.length)  
})
it('should return an error if the doctor is not active', async () => {
  (doctorAuthRepo.findById as jest.Mock).mockResolvedValue({
      ...mockDoctor,
      isActive: false
  })

  const response = await request(app)
      .get('/api/v2/doctor/getMyPatients')

  expect(response.status).toBe(400)
  expect(response.body).toHaveProperty('message', 'Doctor no longer active')
})
it('should return an error if the doctor is not verified', async () => {
  (doctorAuthRepo.findById as jest.Mock).mockResolvedValue({
      ...mockDoctor,
      isVerified: false
  })

  const response = await request(app)
      .get('/api/v2/doctor/getMyPatients')

  expect(response.status).toBe(400)
  expect(response.body).toHaveProperty('message', 'Doctor is not verified yet')
})
const mockPatientInfo = {
  _id: 'patientId123',
  firstName: 'Jane',
  lastName: 'Doe',
  profileImage: 'image.jpg',
  trimester: 'first',
  weekOfPregnancy: 12,
}

const mockDoctorPatientInfo = {
  additionalNote: 'Sample note',
  HIV: false,
  VDRL: false,
  HBSAG: false,
  Pelvimetry: false,
  abortion: false,
  numberOfAbortion: 0,
  SVD: 1,
  CS: 0,
  requestStatus: true,
  createdAt: new Date(),
  updatedAt: new Date(),
}
it('should return patient info for the authenticated doctor', async () => {
  (doctorAuthRepo.findById as jest.Mock).mockResolvedValue(mockDoctor);
  (doctorPatientRepo.getPatientInfo as jest.Mock).mockResolvedValue(mockPatientInfo)
  ;(doctorPatientRepo.getdoctorPatientInfo as jest.Mock).mockResolvedValue(mockDoctorPatientInfo)
  const response = await request(app)
      .get(`/api/v2/doctor/getPatientInfo/${mockPatientId}`)
  expect(response.status).toBe(200)
  expect(response.body).toHaveProperty('message', 'Patient info found')
  expect(response.body.data).toHaveProperty('firstName', mockPatientInfo.firstName)
  expect(response.body.data).toHaveProperty('additionalNote', mockDoctorPatientInfo.additionalNote)
})
it('should return an error if the doctor is not found', async () => {
  (doctorAuthRepo.findById as jest.Mock).mockResolvedValue(null)

  const response = await request(app)
      .get('/api/v2/doctor/getPatientInfo/patientId123')

  expect(response.status).toBe(404)
  expect(response.body).toHaveProperty('message', 'Doctor Not Found')
})

it('should return an error if the patient is not listed for the current doctor', async () => {
  (doctorAuthRepo.findById as jest.Mock).mockResolvedValue(mockDoctor)
  ;(doctorPatientRepo.getPatientInfo as jest.Mock).mockResolvedValue(mockPatientInfo)
  ;(doctorPatientRepo.getdoctorPatientInfo as jest.Mock).mockResolvedValue(null)

  const response = await request(app)
      .get(`/api/v2/doctor/getPatientInfo/${mockPatientId}`)

  expect(response.status).toBe(404)
  expect(response.body).toHaveProperty('message', 'Patient is not listed for current doctor')
})


it('should update patient info for the authenticated doctor', async () => {
  (doctorPatientRepo.getdoctorPatientInfo as jest.Mock).mockResolvedValue(mockDoctorPatientInfo)
  ;(doctorPatientRepo.updatePatientInfo as jest.Mock).mockResolvedValue({
      ...mockDoctorPatientInfo,
      HIV: true,
  })
  const response = await request(app)
      .put(`/api/v2/doctor/updatepatientInfo?userId=${mockPatientId}`)
      .send({ HIV: true })
  expect(response.status).toBe(200)
  expect(response.body).toHaveProperty('message', 'Patient data updated successfully')
  expect(response.body.data.updatedInfo).toHaveProperty('HIV', true)
})
it('should return an error if the doctor is not allowed to update this user data', async () => {
  (doctorPatientRepo.getdoctorPatientInfo as jest.Mock).mockResolvedValue(null)

  const response = await request(app)
      .put(`/api/v2/doctor/updatepatientInfo?userId=${mockPatientId}`)
      .send({ HIV: true })

  expect(response.status).toBe(400)
  expect(response.body).toHaveProperty('message', 'You are not allowed to update this user data')
})
it('should return an error if the required parameters are missing', async () => {
  const response = await request(app)
      .put('/api/v2/doctor/updatepatientInfo')

  expect(response.status).toBe(400)
  expect(response.body).toHaveProperty('message', 'User Id is required')
})
it('should return an error if no data is found for the given user ID', async () => {
  (doctorPatientRepo.getdoctorPatientInfo as jest.Mock).mockResolvedValue(null)

  const response = await request(app)
      .put(`/api/v2/doctor/updatepatientInfo?userId=${mockDoctorId}`)
      .send({ HIV: true })

  expect(response.status).toBe(400)
  expect(response.body).toHaveProperty('message', 'You are not allowed to update this user data')
})

const mockPatientss = [
    {
      doctor: mockDoctorId,
      patient: {
        _id: new Types.ObjectId(),
        firstName: 'John',
        lastName: 'Doe',
        profileImage: 'image.jpg',
      },
      HIV: false,
      VDRL: false,
      HBSAG: false,
      Pelvimetry: false,
      abortion: false,
      numberOfAbortion: 0,
      SVD: 1,
      CS: 0,
      additionalNote: 'Sample note',
      requestStatus: true,
      updatedAt: new Date(),
      createdAt: new Date(),
      dueDate: new Date('2023-10-01'), 
    },
  ]

  it('should return patients due in the next 30 days', async () => {
    (doctorAuthRepo.findById as jest.Mock).mockResolvedValueOnce({ _id: doctorId });
    (doctorPatientRepo.findPatientsNext30Days as jest.Mock).mockResolvedValueOnce(mockPatientss)
  
    const response = await request(app)
      .get('/api/v2/doctor/due-30-days')
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Patients with due date in the next 30 days',
      data: expect.arrayContaining([
        expect.objectContaining({
          doctor: expect.any(String), 
          patient: {
            _id: expect.any(String),
            firstName: 'John',
            lastName: 'Doe',
            profileImage: 'image.jpg',
          },
          HIV: false,
          VDRL: false,
          HBSAG: false,
          Pelvimetry: false,
          abortion: false,
          numberOfAbortion: 0,
          SVD: 1,
          CS: 0,
          additionalNote: 'Sample note',
          requestStatus: true,
          updatedAt: expect.any(String),
          createdAt: expect.any(String),
          dueDate: '2023-10-01T00:00:00.000Z',
        }),
      ]),
    })
  })

  it('should return an empty array when no patients are due in the next 30 days', async () => {
    (doctorAuthRepo.findById as jest.Mock).mockResolvedValueOnce({ _id: doctorId });
    (doctorPatientRepo.findPatientsNext30Days as jest.Mock).mockResolvedValueOnce([])
  
    const response = await request(app)
      .get('/api/v2/doctor/due-30-days')
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Patients with due date in the next 30 days',
      data: [],
    })
  })
})
