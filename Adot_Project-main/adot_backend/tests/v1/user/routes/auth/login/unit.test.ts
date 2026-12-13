import request from 'supertest'
import app from '../../../../../setup'
import userRepo from '../../../../../../src/v1/user/repository/userRepo'
import { createTokens } from '../../../../../../src/auth/authUtils'
import crypto from 'crypto'
import { isAuthorized } from '../../../../../../src/middlewares/user/authorization'
import { Types } from 'mongoose'
import keystoreRepo from '../../../../../../src/v1/user/repository/keystoreRepo'

jest.mock('../../../../../../src/v1/user/repository/userRepo', () => ({
  findByEmail: jest.fn(),
  findByPhone: jest.fn(),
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
    (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { role: 'User' } 
      req.keystore = { _id: keystoreId }
      next()
    })
  })
  it('should login successfully with correct email and password', async () => {
    (userRepo.findByEmail as jest.Mock).mockResolvedValueOnce(mockUser)
    const tokens = { accessTokenKey, refreshTokenKey };
    (createTokens as jest.Mock).mockResolvedValueOnce(tokens)
  
    const response = await request(app)
      .post('/api/v1/login')
      .send({ email: mockUser.email, password: mockUser.unHashedPassword })
    expect(response.status).toBe(200)
    expect(response.body).toHaveProperty('message', 'Login Success')
    expect(response.body).toHaveProperty('data.user')
    expect(response.body).toHaveProperty('data.tokens')
  })
  
  it('should return authentication failure with incorrect email or password', async () => {
    (userRepo.findByEmail as jest.Mock).mockResolvedValueOnce(null) 
    const response = await request(app)
      .post('/api/v1/login')
      .send({ email: 'invalid@example.com', password: 'incorrectpassword' })
  
    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User not registered')
  })
  it('should return user not active when user is not active', async () => {
    const inactiveUser = { ...mockUser, isActive: false };
    (userRepo.findByEmail as jest.Mock).mockResolvedValueOnce(inactiveUser)
    const response = await request(app)
      .post('/api/v1/login')
      .send({ email: inactiveUser.email, password: inactiveUser.unHashedPassword })

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User is no longer active')
})

it('should return user not verified when user is not verified', async () => {
    const unverifiedUser = { ...mockUser, isVerified: false };
    (userRepo.findByEmail as jest.Mock).mockResolvedValueOnce(unverifiedUser)
    const response = await request(app)
      .post('/api/v1/login')
      .send({ email: unverifiedUser.email, password: unverifiedUser.unHashedPassword })

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User not verified')
})
it('should return authentication failure with incorrect password', async () => {
    (userRepo.findByEmail as jest.Mock).mockResolvedValueOnce(mockUser)
    const response = await request(app)
      .post('/api/v1/login')
      .send({ email: mockUser.email, password: 'incorrectpassword' })

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'Authentication failure')
})
it('should return bad request when email is missing', async () => {
    const response = await request(app)
      .post('/api/v1/login')
      .send({ password: mockUser.unHashedPassword })

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User not registered')
})
it('should update user profile with valid data', async () => {
    const updatedUser = { ...mockUser, firstName: 'NewFirstName', lastName: 'NewLastName', deviceToken:'hjj' };
    (userRepo.findPrivateProfileById as jest.Mock).mockResolvedValueOnce(updatedUser)
    const response = await request(app)
      .put('/api/v1/updateProfile')
      .send({ firstName: 'NewFirstName', lastName: 'NewLastName' })
    expect(response.status).toBe(200)
    expect(response.body).toHaveProperty('message', 'Profile updated')
    expect(response.body.data).toMatchObject(updatedUser)
})
it('should return bad request when invalid data format is provided', async () => {
    const response = await request(app)
      .put('/api/v1/updateProfile')
      .send({ invalidField: 'InvalidData' })

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User not registered')
})
it('should return bad request when invalid date relationships are provided', async () => {
    const updatedUser = { ...mockUser, lastManstrialCycle: '2023-01-01', dueDate: '2022-01-01', deviceToken:'hjj' };
    (userRepo.findPrivateProfileById as jest.Mock).mockResolvedValueOnce(updatedUser)
    const response = await request(app)
      .put('/api/v1/updateProfile')
      .send({ lastManstrialCycle: '2023-01-01', dueDate: '2022-01-01' })

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'Last menstrual cycle date must be before the due date.')
})

it('should logout successfully', async () => {
  
  (keystoreRepo.remove as jest.Mock).mockResolvedValueOnce({})

  const response = await request(app)
    .delete('/api/v1/logout')

  expect(response.status).toBe(200) 
  expect(response.body.message).toBe('Logout success') 
})
})
