import request from 'supertest'
import app from '../../../../setup'
import userRepo from '../../../../../src/v1/user/repository/userRepo'
import { isAuthorized } from '../../../../../src/middlewares/user/authorization'
import { Types } from 'mongoose'
import bcrypt from 'bcrypt'

jest.mock('../../../../../src/v1/user/repository/userRepo', () => ({
  findPrivateProfileById: jest.fn(),
}))
jest.mock('../../../../../src/middlewares/loggingMiddleware/logMiddleware', () => ({
  loggerMiddleware: jest.fn(),
}))
jest.mock('bcrypt')

describe('My Profile Route', () => {
    beforeEach(() => {
        (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
          req.user = { role: 'User' } 
          next()
        })
      })
      it('should return user profile successfully', async () => {
        const userId = new Types.ObjectId()
        const mockUser = { userId: userId.toString(), requestFrom: 'telegram' }; // Convert ObjectId to string
      
        (userRepo.findPrivateProfileById as jest.Mock).mockResolvedValueOnce(mockUser)
      
        const response = await request(app).get('/api/v1/profile')
      
        expect(response.status).toBe(200)
        expect(response.body.message).toEqual('success')
        expect(response.body.data).toEqual({ user: mockUser })
      })
      
      it('should return user profile not found', async () => {
        const mockUser = null;
      
        (userRepo.findPrivateProfileById as jest.Mock).mockResolvedValueOnce(mockUser)
      
        const response = await request(app).get('/api/v1/profile')
      
        expect(response.status).toBe(400)
        expect(response.body.message).toEqual('User could not be found')
      })
      it('should return gestation info successfully', async () => {
        const mockGestationInfo = {
          weekOfPregnancy: 10,
          trimester: 2,
          months: 3,
          remainingDays: 5,
          progressPercent:  66.07142857142857, 
          small: 'https://res.cloudinary.com/eskalate/image/upload/v1697636055/Adot/Images/week8_small.png',
          large: 'https://res.cloudinary.com/eskalate/image/upload/v1697636054/Adot/Images/week8_large.png',
        };
    
        (userRepo.calculateGestationInfo as jest.Mock).mockResolvedValueOnce(mockGestationInfo)
    
        const response = await request(app).get('/api/v1/profile/gestationInfo')
    
        expect(response.status).toBe(200)
        expect(response.body.message).toEqual('Gestation Information')
        expect(response.body.data).toEqual(mockGestationInfo)
      })
      it('should return 401 if user is unauthorized', async () => {
        (isAuthorized as jest.Mock).mockImplementation((req, res) => {
          return res.sendStatus(401)
        })
      
        const response = await request(app).get('/api/v1/profile/gestationInfo')
      
        expect(response.status).toBe(401)
      })
      it('should handle gestation info calculation errors', async () => {
        (userRepo.calculateGestationInfo as jest.Mock).mockRejectedValueOnce(new Error('Calculation error'))
      
        const response = await request(app).get('/api/v1/profile/gestationInfo')
      
        expect(response.status).toBe(500)
      })
      
      it('should update password successfully', async () => {
        const mockUser = { _id: new Types.ObjectId(), password: '$2b$10$h7s8p3qmqiPwkEGbTXPbJerLI.g/9kOgSG2068o4FvyIOM7DH8o6u' };
        (bcrypt.compare as jest.Mock).mockResolvedValueOnce(true);

        (userRepo.findById as jest.Mock).mockResolvedValueOnce(mockUser)
        const newPassword = '12345'
        const oldPassword = '1234'
      
        const response = await request(app)
          .put('/api/v1/updatePass')
          .send({ oldPassword, newPassword })
        expect(response.status).toBe(200)
        expect(response.body.message).toEqual('Password updated')
      })

      it('should handle incorrect old password', async () => {
        const mockUser = { _id: 'mockUserId', password: 'mockOldPassword' };
        (userRepo.findById as jest.Mock).mockResolvedValueOnce(mockUser)
        const newPassword = 'newPassword123'
        const oldPassword = 'incorrectOldPassword'
      
        const response = await request(app)
          .put('/api/v1/updatePass')
          .send({ oldPassword, newPassword })

        expect(response.status).toBe(401)
      })
      
      it('should handle same old and new passwords', async () => {
        const mockUser = { _id: 'mockUserId', password: '$2b$10$h7s8p3qmqiPwkEGbTXPbJerLI.g/9kOgSG2068o4FvyIOM7DH8o6u' };
        (userRepo.findById as jest.Mock).mockResolvedValueOnce(mockUser)
        const newPassword = '1234'
        const oldPassword = 'mockOldPassword'
      
        const response = await request(app)
          .put('/api/v1/updatePass')
          .send({ oldPassword, newPassword })
      
        expect(response.status).toBe(400)
      })
      
})
