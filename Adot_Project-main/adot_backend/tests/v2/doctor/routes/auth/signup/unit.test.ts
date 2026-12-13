import request from 'supertest'
import app from '../../..//../../setup'
import { generateOTP } from '../../../../../../src/helpers/otp'
import { createDoctorTokens } from '../../../../../../src/auth/authUtils'
import crypto from 'crypto'
import keystoreRepo from '../../../../../../src/v1/user/repository/keystoreRepo'
import doctorAuthRepo from '../../../../../../src/v2/doctor/repositories/doctorAuthRepo'

jest.mock('../../../../../../src/v2/doctor/controllers/doctorAuthController', () => ({
    sendEmailWithPassword: jest.fn().mockResolvedValueOnce(undefined),
}))

jest.mock('../../../../../../src/helpers/otp', () => ({
    generateOTP: jest.fn(),
}))

jest.mock('../../../../../../src/v2/doctor/repositories/doctorAuthRepo', () => ({
    findByEmail: jest.fn(),
    create: jest.fn(),
}))

jest.mock('../../../../../../src/v1/user/repository/otpRepo', () => ({
    create: jest.fn(),
    update:jest.fn(),
  findByOtp: jest.fn(),
  deleteOtp: jest.fn(),
  findByEmail:jest.fn()
}))

jest.mock('../../../../../../src/auth/authUtils', () => ({
    createDoctorTokens: jest.fn(),
}))

const mockUser = {
    firstName: 'John',
    lastName: 'Doe',
    phoneNumber: '+251123456789',
    email: 'john@example.com',
}

const accessTokenKey = crypto.randomBytes(64).toString('hex')
const refreshTokenKey = crypto.randomBytes(64).toString('hex')

describe('Signup Routes', () => {
    beforeEach(() => {
        jest.clearAllMocks()
    })

    it('should signup successfully', async () => {
        (doctorAuthRepo.create as jest.Mock).mockResolvedValueOnce({ user: mockUser });

        (keystoreRepo.createDoctor as jest.Mock).mockResolvedValueOnce({
            user: mockUser,
            primaryKey: accessTokenKey,
            secondaryKey: refreshTokenKey,
        });

        (generateOTP as jest.Mock).mockReturnValueOnce('123456');

        (createDoctorTokens as jest.Mock).mockResolvedValueOnce({
            accessToken: 'mockAccessToken',
            refreshToken: 'mockRefreshToken',
        })

        const response = await request(app)
            .post('/api/v2/doctor/signup')
            .send(mockUser)
        expect(response.status).toBe(200)
        expect(response.body).toHaveProperty('message', 'Signup Successful')
        expect(response.body).toHaveProperty('data.user')
        expect(response.body).toHaveProperty('data.tokens.accessToken')
        expect(response.body).toHaveProperty('data.tokens.refreshToken')
    })
    
  it('should return 400 for invalid email', async () => {
    const invalidUser = { ...mockUser, email: 'invalid_email' }

    const response = await request(app)
      .post('/api/v2/doctor/signup')
      .send(invalidUser)

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'Valid format required (e.g., adot@a2sv.org).')
  })
  it('should return 400 for missing required fields', async () => {
    const incompleteUser = { firstName: 'John' }

    const response = await request(app)
      .post('/api/v2/doctor/signup')
      .send(incompleteUser)

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'lastName is required')
  })
  it('should return 400 for invalid phone number format', async () => {
    const invalidPhoneNumberUser = { ...mockUser, phoneNumber: '123456789' }

    const response = await request(app)
      .post('/api/v2/doctor/signup')
      .send(invalidPhoneNumberUser)

    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'Valid format required (e.g., +251912121212)')
  })

  it('should return 400 for invalid email and phone number missing', async () => {
    const incompleteUser = { firstName: 'John',
                            lastName:'Abebe',
                            password:'1223'
     }

    const response = await request(app)
      .post('/api/v2/doctor/signup')
      .send(incompleteUser)
    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'email is required')
  })
})
