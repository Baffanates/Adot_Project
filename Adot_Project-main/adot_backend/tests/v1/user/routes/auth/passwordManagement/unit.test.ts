import request from 'supertest'
import app from '../../../../../setup'
import { generateOTP, sendSMS,sendEmail } from '../../../../../../src/helpers/otp'
import otpRepo from '../../../../../../src/v1/user/repository/otpRepo'
import userRepo from '../../../../../../src/v1/user/repository/userRepo'

jest.mock('../../../../../../src/helpers/otp', () => ({
  generateOTP: jest.fn(),
  sendSMS: jest.fn(),
  sendEmail: jest.fn(),
}))


jest.mock('../../../../../../src/v1/user/repository/userRepo', () => ({
    findByPhone: jest.fn(),
    findByEmail: jest.fn(),
    updateInfo: jest.fn(),
    findPrivateProfileById: jest.fn()
  }))
  
  jest.mock('bcrypt', () => ({
    hash: jest.fn(),
    compare: jest.fn(),
  }))

describe('Send OTP Route', () => {
  beforeEach(() => {
    jest.clearAllMocks()
  })

  it('should send OTP via SMS when phoneNumber is provided', async () => {
    const phoneNumber = '+25111111111'
    const OTPGenerated = '123456';
    (generateOTP as jest.Mock).mockResolvedValueOnce(OTPGenerated);
    (otpRepo.findByPhone as jest.Mock).mockResolvedValueOnce({})

    const response = await request(app)
      .post('/api/v1/sendOtp')
      .send({ phoneNumber })
    expect(response.status).toBe(200)
    expect(sendSMS).toHaveBeenCalledWith(phoneNumber, OTPGenerated)
    expect(otpRepo.update).toHaveBeenCalledWith({ otpCode: OTPGenerated })
    expect(response.body).toEqual({ message: 'Otp sent', statusCode: "200", })
  })

  it('should send OTP via Email when email is provided', async () => {
    const email = 'test@example.com'
    const OTPGenerated = '123456';
    (generateOTP as jest.Mock).mockResolvedValueOnce(OTPGenerated);
    (otpRepo.findByEmail as jest.Mock).mockResolvedValueOnce({email})

    const response = await request(app)
      .post('/api/v1/sendOtp')
      .send({ email })
    expect(response.status).toBe(200)
    expect(sendEmail).toHaveBeenCalledWith(email, OTPGenerated)
    expect(response.body).toEqual({ message: 'Otp sent', statusCode: "200" })
  })

  it('should throw BadRequestError when neither phoneNumber nor email is provided', async () => {
    const response = await request(app)
      .post('/api/v1/sendOtp')
      .send({})

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('Please use your email or phone number with country code of +251')
  })

  it('should throw BadRequestError when the provided phone number is not registered', async () => {
    const phoneNumber = '+251111111119';
    (otpRepo.findByPhone as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .post('/api/v1/sendOtp')
      .send({ phoneNumber })

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('User not registered')
  })

  it('should reset password successfully via phoneNumber', async () => {
    const newPassword = 'newpassword'
    const phoneNumber = '+251111111118'
    const user = { password: 'oldhashedpassword' };

    (userRepo.findByPhone as jest.Mock).mockResolvedValueOnce(user)
  
    const response = await request(app)
      .post('/api/v1/resetPassword')
      .send({ newPassword, phoneNumber })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({ message: 'Password updated', statusCode: "200", })
  })

  it('should reset password successfully via email', async () => {
    const newPassword = 'newpassword'
    const email = 'test@example.com'
    const user = { password: 'oldhashedpassword' };

    (userRepo.findByEmail as jest.Mock).mockResolvedValueOnce(user)
    

    const response = await request(app)
      .post('/api/v1/resetPassword')
      .send({ newPassword, email })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({ message: 'Password updated' , statusCode: "200",})
  })

  it('should throw BadRequestError if user is not found', async () => {
    const newPassword = 'newpassword'
    const email = 'test@example.com';

    (userRepo.findByEmail as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .post('/api/v1/resetPassword')
      .send({ newPassword, email })

    expect(response.status).toBe(400)
    expect(userRepo.updateInfo).not.toHaveBeenCalled()
    expect(response.body).toEqual({ message: 'User not found', statusCode: "400" })
  })

  

it('should throw BadRequestError if no phoneNumber or email is provided', async () => {
    const response = await request(app)
      .post('/api/v1/resetPassword')
      .send({ newPassword: 'newpassword' })

    expect(response.status).toBe(400)
    expect(userRepo.findByEmail).not.toHaveBeenCalled()
    expect(userRepo.findByPhone).not.toHaveBeenCalled()
    expect(userRepo.updateInfo).not.toHaveBeenCalled()
    expect(response.body).toEqual({ message: 'Please provide either phone number or email', statusCode:'400' })
  })
  it('should throw BadRequestError if phoneNumber format is incorrect', async () => {
    const response = await request(app)
      .post('/api/v1/resetPassword')
      .send({ newPassword: 'newpassword', phoneNumber: '25111111111' })

    expect(response.status).toBe(400)
    expect(userRepo.findByEmail).not.toHaveBeenCalled()
    expect(userRepo.findByPhone).not.toHaveBeenCalled()
    expect(userRepo.updateInfo).not.toHaveBeenCalled()
    expect(response.body).toEqual({ message: 'phoneNumber with value 25111111111 fails to match the required pattern: /^\\+\\d{12}$/', statusCode: "400" })
  })
  it('should throw BadRequestError if email format is incorrect', async () => {
    const response = await request(app)
      .post('/api/v1/resetPassword')
      .send({ newPassword: 'newpassword', email: 'invalidemail' })

    expect(response.status).toBe(400)
    expect(userRepo.findByEmail).not.toHaveBeenCalled()
    expect(userRepo.findByPhone).not.toHaveBeenCalled()
    expect(userRepo.updateInfo).not.toHaveBeenCalled()
    expect(response.body).toEqual({ message: 'Please use valid email like adot@a2sv.org', statusCode:'400'  })
  })
  it('should throw BadRequestError if user is not found via phoneNumber', async () => {
    const phoneNumber = '+251111111111';

    (userRepo.findByPhone as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .post('/api/v1/resetPassword')
      .send({ newPassword: 'newpassword', phoneNumber })

    expect(response.status).toBe(400)
    expect(userRepo.findByPhone).toHaveBeenCalledWith(phoneNumber)
    expect(userRepo.findByEmail).not.toHaveBeenCalled()
    expect(userRepo.updateInfo).not.toHaveBeenCalled()
    expect(response.body).toEqual({ message: 'User not found', statusCode: "400" })
  })
  it('should throw BadRequestError if no otpCode is provided', async () => {
    const phoneNumber = '+251111111110'

    const response = await request(app)
      .post('/api/v1/resetOtpVerify')
      .send({ phoneNumber })

    expect(response.status).toBe(400)
    expect(response.body).toEqual({ message: 'Please provide otp code', statusCode: "400" })
  })

  
  it('should return SuccessResponse if otpCode matches', async () => {
    const phoneNumber = '+251111111110'
    const otpCode = '123456'
    const otp = { otpCode };

    (otpRepo.findByPhone as jest.Mock).mockResolvedValueOnce(otp)

    const response = await request(app)
      .post('/api/v1/resetOtpVerify')
      .send({ phoneNumber, otpCode })

    expect(response.status).toBe(200)
    expect(otpRepo.findByPhone).toHaveBeenCalledWith(phoneNumber)
    expect(response.body).toEqual({ message: 'Correct Verification code',statusCode: "200" })
  })
  it('should throw BadRequestError if otpCode is incorrect', async () => {
    const phoneNumber = '+251111111110'
    const otpCode = '123456';

    (otpRepo.findByPhone as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .post('/api/v1/resetOtpVerify')
      .send({ phoneNumber, otpCode })

    expect(response.status).toBe(400)
    expect(otpRepo.findByPhone).toHaveBeenCalledWith(phoneNumber)
    expect(response.body).toEqual({ message: 'Otp not send to this phone number',statusCode: "400" })
  })
  it('should throw BadRequestError if otpCode does not match', async () => {
    const phoneNumber = '+251111111110'
    const otpCode = '123456'
    const otp = { otpCode: '654321' };

    (otpRepo.findByPhone as jest.Mock).mockResolvedValueOnce(otp)

    const response = await request(app)
      .post('/api/v1/resetOtpVerify')
      .send({ phoneNumber, otpCode })

    expect(response.status).toBe(400)
    expect(otpRepo.findByPhone).toHaveBeenCalledWith(phoneNumber)
    expect(response.body).toEqual({ message: 'Wrong verification code', statusCode: "400" })
  })
  it('should return SuccessResponse if otpCode matches', async () => {
    const phoneNumber = '+251111111110'
    const otpCode = '123456'
    const otp = { otpCode };

    (otpRepo.findByPhone as jest.Mock).mockResolvedValueOnce(otp)

    const response = await request(app)
      .post('/api/v1/resetOtpVerify')
      .send({ phoneNumber, otpCode })

    expect(response.status).toBe(200)
    expect(otpRepo.findByPhone).toHaveBeenCalledWith(phoneNumber)
    expect(response.body).toEqual({ message: 'Correct Verification code',statusCode: "200" })
  })


})
