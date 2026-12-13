import request from 'supertest'
import app from '../../../../../setup'
import userRepo from '../../../../../../src/v1/user/repository/userRepo'
import OtpRepo from '../../../../../../src/v1/user/repository/otpRepo'
import { generateOTP } from '../../../../../../src/helpers/otp'
import { createTokens } from '../../../../../../src/auth/authUtils'
import crypto from 'crypto'
import keystoreRepo from '../../../../../../src/v1/user/repository/keystoreRepo'

jest.mock('../../../../../../src/helpers/otp', () => ({
  generateOTP: jest.fn(),
}))

jest.mock('../../../../../../src/v1/user/repository/userRepo', () => ({
  findByEmail: jest.fn(),
  findByPhone: jest.fn(),
  create: jest.fn(),
}))

jest.mock('../../../../../../src/v1/user/repository/otpRepo', () => ({
  create: jest.fn(),
}))

jest.mock('../../../../../../src/auth/authUtils', () => ({
  createTokens: jest.fn(),
}))

const mockUser = {
  firstName: 'John',
  lastName: 'Doe',
  phoneNumber: '+251123456789',
  email: 'john@example.com',
  password: 'password',
}

const accessTokenKey = crypto.randomBytes(64).toString('hex')
const refreshTokenKey = crypto.randomBytes(64).toString('hex')

describe('Signup Route', () => {
  beforeEach(() => {
    jest.clearAllMocks()
  })

  it('should signup successfully', async () => {
    (userRepo.create as jest.Mock).mockResolvedValueOnce({ user: mockUser });

    (keystoreRepo.create as jest.Mock).mockResolvedValueOnce({
      user: mockUser,
      primaryKey: accessTokenKey,
      secondaryKey: refreshTokenKey,
    });

    (generateOTP as jest.Mock).mockReturnValueOnce('123456');

    (createTokens as jest.Mock).mockResolvedValueOnce({
      accessToken: 'mockAccessToken',
      refreshToken: 'mockRefreshToken',
    })

    const response = await request(app)
      .post('/api/v1/signup')
      .send(mockUser)
    
    expect(response.status).toBe(200)
    expect(response.body).toHaveProperty('message', 'Signup Successful')
    expect(response.body).toHaveProperty('data.user')
    expect(response.body).toHaveProperty('data.tokens.accessToken')
    expect(response.body).toHaveProperty('data.tokens.refreshToken')
    expect(OtpRepo.create).toHaveBeenCalledWith({
      phoneNumber: mockUser.phoneNumber, 
      otpCode: '123456',
    })
  },30000)

  it('should return 400 for invalid email', async () => {
    const invalidUser = { ...mockUser, email: 'invalid_email' }

    const response = await request(app)
      .post('/api/v1/signup')
      .send(invalidUser)

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'Valid format required (e.g., adot@a2sv.org or adot@gmail.com).')
  })
  it('should return 400 for missing required fields', async () => {
    const incompleteUser = { firstName: 'John' }

    const response = await request(app)
      .post('/api/v1/signup')
      .send(incompleteUser)

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'lastName is required')
  })
  it('should return 400 for invalid phone number format', async () => {
    const invalidPhoneNumberUser = { ...mockUser, phoneNumber: '123456789' }

    const response = await request(app)
      .post('/api/v1/signup')
      .send(invalidPhoneNumberUser)

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'Valid format required (e.g., +251912121212).')
  })

  it('should return 400 for invalid email and phone number missing', async () => {
    const incompleteUser = { firstName: 'John',
                            lastName:'Abebe',
                            password:'1223'
     }

    const response = await request(app)
      .post('/api/v1/signup')
      .send(incompleteUser)
    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'Email or phone number is required')
  })
})
