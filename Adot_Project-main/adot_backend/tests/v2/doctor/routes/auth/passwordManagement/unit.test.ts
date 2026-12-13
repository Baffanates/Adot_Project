import request from 'supertest'
import app from '../../../../../setup'
import { generateOTP, sendEmail } from '../../../../../../src/helpers/otp'
import otpRepo from '../../../../../../src/v2/doctor/repositories/otpRepo'
import doctorAuthRepo from '../../../../../../src/v2/doctor/repositories/doctorAuthRepo'
import { isAuthorizedDoctor } from '../../../../../../src/middlewares/doctor/authorization'
import { Types } from 'mongoose'

jest.mock('../../../../../../src/helpers/otp', () => ({
  generateOTP: jest.fn(),
  sendEmail: jest.fn(),
}))

jest.mock('../../../../../../src/v2/doctor/repositories/otpRepo', () => ({
  findByEmail: jest.fn(),
  update: jest.fn(),
}))

jest.mock('../../../../../../src/v2/doctor/repositories/doctorAuthRepo', () => ({
  findByEmail: jest.fn(),
  updateInfo: jest.fn(),
}))

jest.mock('bcrypt', () => ({
  hash: jest.fn(),
}))

const doctorId = new Types.ObjectId()

const mockUser = {
  email: 'test@example.com',
  password: 'oldPasswordHash',
  isVerified: false,
}

describe('DoctorRouter POST /v2/doctor/send-otp', () => {
  beforeEach(() => {
    (isAuthorizedDoctor as jest.Mock).mockImplementation((req, res, next) => {
        req.user = { _id: doctorId }
        next()
    })
})


  it('should send OTP via Email when email is provided', async () => {
    const email = 'test@example.com'
    const OTPGenerated = '123456'
    const user = { email, otpCode: '123456' }

    ;(generateOTP as jest.Mock).mockResolvedValueOnce(OTPGenerated)
    ;(otpRepo.findByEmail as jest.Mock).mockResolvedValueOnce(user)
    ;(otpRepo.update as jest.Mock).mockResolvedValueOnce({ ...user, otpCode: OTPGenerated })
    ;(sendEmail as jest.Mock).mockResolvedValueOnce({ email })

    const response = await request(app)
      .post('/api/v2/doctor/send-otp')
      .send({ email })
    expect(response.status).toBe(200) 
    expect(generateOTP).toHaveBeenCalledWith(6)
    expect(sendEmail).toHaveBeenCalledWith(email, OTPGenerated)
    expect(otpRepo.update).toHaveBeenCalledWith({ ...user, otpCode: OTPGenerated })
    expect(response.body).toEqual({ message: 'Otp sent', statusCode:"200" })
  })

  it('should throw BadRequestError when email is not provided', async () => {
    const response = await request(app)
      .post('/api/v2/doctor/send-otp')
      .send({})

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('Email is required')
  })

  it('should throw BadRequestError when the provided email is not registered', async () => {
    const email = 'unregistered@example.com';

    (otpRepo.findByEmail as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .post('/api/v2/doctor/send-otp')
      .send({ email })

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('User not registered')
  })
  it('should verify OTP successfully when correct email and otpCode are provided', async () => {
    const email = 'test@example.com'
    const otpCode = '123456'
    const otpData = { email, otpCode };

    (otpRepo.findByEmail as jest.Mock).mockResolvedValueOnce(otpData)

    const response = await request(app)
      .post('/api/v2/doctor/verify-otp')
      .send({ email, otpCode })

    expect(response.status).toBe(200) 
    expect(response.body.message).toBe('Correct Verification code')
  })
  it('should throw BadRequestError when email or otpCode is not provided', async () => {
    const response = await request(app)
      .post('/api/v2/doctor/verify-otp')
      .send({ email: 'test@example.com' }) 

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('Please provide both otp code and email')
  })
  it('should throw BadRequestError when OTP is not sent to the email', async () => {
    const email = 'unregistered@example.com'
    const otpCode = '123456';

    (otpRepo.findByEmail as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .post('/api/v2/doctor/verify-otp')
      .send({ email, otpCode })

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('Otp not send to this email')
  })
  
  it('should throw BadRequestError when the provided otpCode is incorrect', async () => {
    const email = 'test@example.com'
    const otpCode = 'wrongCode'
    const otpData = { email, otpCode: '123456' };

    (otpRepo.findByEmail as jest.Mock).mockResolvedValueOnce(otpData)

    const response = await request(app)
      .post('/api/v2/doctor/verify-otp')
      .send({ email, otpCode })

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('Wrong verification code')
  })
  it('should reset password successfully when correct email and new password are provided', async () => {
    const email = 'test@example.com'
    const newPassword = 'newPassword123'
    const user = { email, password: 'oldPasswordHash' };

    (doctorAuthRepo.findByEmail as jest.Mock).mockResolvedValueOnce(user);
    
    (doctorAuthRepo.updateInfo as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .post('/api/v2/doctor/reset-password-from-phone')
      .send({ email, newPassword })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Password updated')
    expect(doctorAuthRepo.updateInfo).toHaveBeenCalledWith({
      ...user,
    })
  })
  it('should throw BadRequestError when email is not provided', async () => {
    const response = await request(app)
      .post('/api/v2/doctor/reset-password-from-phone')
      .send({ newPassword: 'newPassword123' })

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('Email is required')
  })
  it('should throw BadRequestError when user is not found', async () => {
    const email = 'unregistered@example.com'
    const newPassword = 'newPassword123';

    (doctorAuthRepo.findByEmail as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .post('/api/v2/doctor/reset-password-from-phone')
      .send({ email, newPassword })

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('User not found')
  })
  it('should change password successfully when correct email and new password are provided', async () => {
    const newPassword = 'newPassword123';

    (doctorAuthRepo.findByEmail as jest.Mock).mockResolvedValueOnce(mockUser);
    (doctorAuthRepo.updateInfo as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .put('/api/v2/doctor/change-password')
      .send({ newPassword })

    expect(response.status).toBe(200)
  
    expect(doctorAuthRepo.updateInfo).toHaveBeenCalledWith({
      ...mockUser,
      isVerified: true,
    })
  })
  it('should throw BadRequestError when user is not found', async () => {
    const newPassword = 'newPassword123';

    (doctorAuthRepo.findByEmail as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .put('/api/v2/doctor/change-password')
      .set('Authorization', `Bearer valid-token`) 
      .send({ newPassword })

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('User not found')
  })
})
