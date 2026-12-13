import request from 'supertest'
import app from '../../..//../../setup'
import { createDoctorTokens } from '../../../../../../src/auth/authUtils'
import crypto from 'crypto'
// import keystoreRepo from '../../../../../../src/v1/user/repository/keystoreRepo'
import doctorAuthRepo from '../../../../../../src/v2/doctor/repositories/doctorAuthRepo'
import { Types } from 'mongoose'
import {isAuthorizedDoctor}  from '../../../../../../src/middlewares/doctor/authorization'

jest.mock('../../../../../../src/v2/doctor/repositories/doctorAuthRepo', () => ({
  findByEmail: jest.fn(),
  findByPhone: jest.fn(),
//   findById:jest.fn(),
//   findPrivateProfileById: jest.fn()
}))

const mockUser = {
  firstName: 'John',
  lastName: 'Doe',
  phoneNumber: '+25111111111',
  email: 'th@gmail.com',
  password: '$2b$10$h7s8p3qmqiPwkEGbTXPbJerLI.g/9kOgSG2068o4FvyIOM7DH8o6u',
  unHashedPassword:'1234',
  isActive:true,
  isVerified:true
}

const accessTokenKey = crypto.randomBytes(64).toString('hex')
const refreshTokenKey = crypto.randomBytes(64).toString('hex')

describe('Login Route', () => {
  const keystoreId = new Types.ObjectId()
  beforeEach(() => {
    (isAuthorizedDoctor as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { ...mockUser, _id: new Types.ObjectId} 
      req.keystore = { _id: keystoreId }
      next()
    })
  })
  it('should login successfully with correct email and password', async () => {
    (doctorAuthRepo.findByEmail as jest.Mock).mockResolvedValueOnce(mockUser)
    const tokens = { accessTokenKey, refreshTokenKey };
    (createDoctorTokens as jest.Mock).mockResolvedValueOnce(tokens)
  
    const response = await request(app)
      .post('/api/v2/doctor/login')
      .send({ email: mockUser.email, password: mockUser.unHashedPassword })
    expect(response.status).toBe(200)
    expect(response.body).toHaveProperty('message', 'Login Success')
    expect(response.body).toHaveProperty('data.user')
    expect(response.body).toHaveProperty('data.tokens')
  })
  
  it('should return authentication failure with incorrect email or password', async () => {
    (doctorAuthRepo.findByEmail as jest.Mock).mockResolvedValueOnce(null) 
    const response = await request(app)
      .post('/api/v2/doctor/login')
      .send({ email: 'invalid@example.com', password: 'incorrectpassword' })
  
    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User not registered')
  })

  it('should return authentication failure with incorrect password', async () => {
    (doctorAuthRepo.findByEmail as jest.Mock).mockResolvedValueOnce(mockUser)
    const response = await request(app)
      .post('/api/v2/doctor/login')
      .send({ email: mockUser.email, password: 'incorrectpassword' })

    expect(response.status).toBe(401)
    expect(response.body).toHaveProperty('message', 'Authentication failure')
})

it('should return bad request when email is missing', async () => {
    const response = await request(app)
      .post('/api/v2/doctor/login')
      .send({ password: mockUser.unHashedPassword })

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User not registered')
})
it('should update user profile with valid data', async () => {
    const updatedUser = { ...mockUser, firstName: 'NewFirstName', lastName: 'NewLastName' };
    (doctorAuthRepo.findPrivateProfileById as jest.Mock).mockResolvedValueOnce(updatedUser)
    const response = await request(app)
      .put('/api/v2/doctor/profile/update')
      .send({ firstName: 'NewFirstName', lastName: 'NewLastName' })
    expect(response.status).toBe(200)
    expect(response.body).toHaveProperty('message', 'Profile updated')
    expect(response.body.data).toMatchObject(updatedUser)
})
it('should return bad request when invalid data format is provided', async () => {
    const response = await request(app)
      .put('/api/v2/doctor/profile/update')
      .send({ invalidField: 'InvalidData' })

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User not registered')
})

it('should return user not active when user is not active', async () => {
    const inactiveUser = { ...mockUser, isActive: false };
    (doctorAuthRepo.findByEmail as jest.Mock).mockResolvedValueOnce(inactiveUser)
    const response = await request(app)
      .post('/api/v1/login')
      .send({ email: inactiveUser.email, password: inactiveUser.unHashedPassword })

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User not registered')
})
})
