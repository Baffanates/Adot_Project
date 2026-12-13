// tests/v2/doctor/routes/getMyProfile.test.ts

import request from 'supertest'
import app from '../../../../../setup'
import doctorAuthRepo from '../../../../../../src/v2/doctor/repositories/doctorAuthRepo'
import mongoose, { Types } from 'mongoose'
import { isAuthorizedDoctor } from '../../../../../../src/middlewares/doctor/authorization'
import keystoreRepo from '../../../../../../src/v1/user/repository/keystoreRepo'


export const mockDoctorProfile = {
    _id: new mongoose.Types.ObjectId(),
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phoneNumber: '1234567890',
    hospitalName: 'Good Health Hospital',
    yearOfExperience: 10,
    fieldOfSpecialization: 'Cardiology',
    timeAvailability: '09:00 AM - 05:00 PM',
    title: 'Dr.',
    bio: 'Experienced Cardiologist',
    profileImage: 'http://example.com/profile.jpg',
    isVerified: true,
    isActive: true,
}

const keystoreId = new Types.ObjectId()
describe('Doctor profile management', () => {
    beforeEach(() => {
        jest.clearAllMocks()
        ;(isAuthorizedDoctor as jest.Mock).mockImplementation((req, res, next) => {
          req.user = { _id: mockDoctorProfile._id },
          req.keystore = { _id: keystoreId }
          next()
        })
      })
    

    it('should return the doctor profile for the authenticated doctor', async () => {
        (doctorAuthRepo.findPrivateProfileById as jest.Mock).mockResolvedValue(mockDoctorProfile)

        const response = await request(app)
            .get('/api/v2/doctor/profile')

        expect(response.status).toBe(200)
        expect(response.body).toHaveProperty('message', 'success')
        expect(response.body.data).toHaveProperty('user')
        expect(response.body.data.user).toHaveProperty('_id', mockDoctorProfile._id.toString())
        expect(response.body.data.user).toHaveProperty('firstName', mockDoctorProfile.firstName)
        expect(response.body.data.user).toHaveProperty('lastName', mockDoctorProfile.lastName)
        expect(response.body.data.user).toHaveProperty('email', mockDoctorProfile.email)
    })

    it('should return an error if the user is not found', async () => {
        (doctorAuthRepo.findPrivateProfileById as jest.Mock).mockResolvedValue(null)

        const response = await request(app)
            .get('/api/v2/doctor/profile')

        expect(response.status).toBe(400)
        expect(response.body).toHaveProperty('message', 'User could not be found')
    })

    it('should return an error if authorization header is missing', async () => {
        const response = await request(app)
            .get('/api/v2/doctor/profile')

        expect(response.status).toBe(400)
        expect(response.body).toHaveProperty('message')
    })
    it('should update the doctor profile successfully', async () => {
        const updatedProfile = { ...mockDoctorProfile, firstName: 'UpdatedName' };
        (doctorAuthRepo.findPrivateProfileById as jest.Mock).mockResolvedValue(mockDoctorProfile);
        (doctorAuthRepo.updateInfo as jest.Mock).mockResolvedValue(updatedProfile)

        const response = await request(app)
            .put('/api/v2/doctor/profile/update')
            .send({
                firstName: 'UpdatedName',
                hospitalName: 'Updated Hospital'
            })

        expect(response.status).toBe(200)
        expect(response.body).toHaveProperty('message', 'Profile updated')
        expect(response.body.data).toHaveProperty('firstName', 'UpdatedName')
        expect(response.body.data).toHaveProperty('hospitalName', 'Updated Hospital')
    })
    it('should return an error if the user is not found', async () => {
        (doctorAuthRepo.findPrivateProfileById as jest.Mock).mockResolvedValue(null)

        const response = await request(app)
            .put('/api/v2/doctor/profile/update')
            .send({
                firstName: 'UpdatedName'
            })

        expect(response.status).toBe(400)
        expect(response.body).toHaveProperty('message', 'User not registered')
    })

    it('should return an error if authorization header is missing', async () => {
        const response = await request(app)
            .put('/api/v2/doctor/profile/update')
            .send({
                firstName: 'UpdatedName'
            })
        expect(response.status).toBe(400)
        expect(response.body).toHaveProperty('message')
    })
    it('should archive the user account successfully', async () => {       
        (doctorAuthRepo.findById as jest.Mock).mockResolvedValue(mockDoctorProfile);
        (doctorAuthRepo.updateInfo as jest.Mock).mockResolvedValue({
            ...mockDoctorProfile,
            isActive: false
        })

        const response = await request(app)
            .put(`/api/v2/doctor/archive/user/${mockDoctorProfile._id}`)
        
        expect(response.status).toBe(200)
        expect(response.body).toHaveProperty('message', 'user deleted successfuly')
        expect(doctorAuthRepo.findById).toHaveBeenCalledWith(mockDoctorProfile._id)
        expect(doctorAuthRepo.updateInfo).toHaveBeenCalledWith(expect.objectContaining({ isActive: false }))
    })
    it('should return an error if the user is not found', async () => {
        (doctorAuthRepo.findById as jest.Mock).mockResolvedValue(null)

        const response = await request(app)
            .put(`/api/v2/doctor/archive/user/${mockDoctorProfile._id}`)

        expect(response.status).toBe(400)
        expect(response.body).toHaveProperty('message', 'User not found')
    })
    it('should return an error if the user ID is invalid', async () => {
        const invalidId = 'invalidId'

        const response = await request(app)
            .put(`/api/v2/doctor/archive/user/${invalidId}`)

        expect(response.status).toBe(500)
    })
    it('should log out successfully', async () => {
        (keystoreRepo.remove as jest.Mock).mockResolvedValue({ acknowledged: true, deletedCount: 1 })

        const response = await request(app)
            .delete('/api/v2/doctor/logout')

        expect(response.status).toBe(200)
        expect(response.body).toHaveProperty('message', 'Logout success')
        expect(keystoreRepo.remove).toHaveBeenCalledWith(keystoreId)
    })
})
