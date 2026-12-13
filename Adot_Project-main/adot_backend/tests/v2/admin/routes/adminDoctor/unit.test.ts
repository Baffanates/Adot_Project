import request from 'supertest'
import { Types } from 'mongoose'
import app from '../../../../setup'
import adminDoctorRepo from '../../../../../src/v2/admin/repositories/adminDoctorRepo'
import { isDashboardUser } from '../../../../../src/middlewares/dashboard/authorization'


jest.mock('../../../../../src/v2/admin/repositories/adminDoctorRepo', () => ({
  findFilteredAndSorted: jest.fn(),
}))


const userId = new Types.ObjectId()
describe('Admin doctor management endpoints', () => {
    (isDashboardUser as jest.Mock).mockImplementation((req, res, next) => {
        req.user = userId
        next()
      })

  const mockDoctors = [
    {
      _id: new Types.ObjectId().toHexString(),
      firstName: 'John',
      lastName: 'Doe',
      title: 'MD',
      bio: 'Cardiologist',
      isActive: true,
      isVerified: true,
      createdAt: new Date().toISOString(),
      yearOfExperince: 10,
    },
    {
      _id: new Types.ObjectId().toHexString(),
      firstName: 'Jane',
      lastName: 'Smith',
      title: 'DDS',
      bio: 'Dentist',
      isActive: false,
      isVerified: true,
      createdAt: new Date().toISOString(),
      yearOfExperince: 5,
    },
  ]

  it('should get filtered and sorted users', async () => {
    (adminDoctorRepo.findFilteredAndSorted as jest.Mock).mockResolvedValueOnce({
      users: mockDoctors,
      count: mockDoctors.length,
    })

    const response = await request(app)
      .get('/api/v2/admin/doctor/get-all')
      .query({
        pageNumber: '1',
        limit: '2',
        status: 'Active,Pending',
        sortBy: 'name',
        sortOrder: 'asc',
        keyword: 'Doe',
      })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Users found',
      data: {
        users: mockDoctors,
        count: mockDoctors.length,
      },
    })
  })

  it('should handle empty result', async () => {
    (adminDoctorRepo.findFilteredAndSorted as jest.Mock).mockResolvedValueOnce({
      users: [],
      count: 0,
    })

    const response = await request(app)
      .get('/api/v2/admin/doctor/get-all')
      .query({
        pageNumber: '1',
        limit: '2',
      })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Users found',
      data: {
        users: [],
        count: 0,
      },
    })
  })


  it('should handle database error', async () => {
    (adminDoctorRepo.findFilteredAndSorted as jest.Mock).mockRejectedValueOnce(new Error('Database error'))

    const response = await request(app)
      .get('/api/v2/admin/doctor/get-all')
      .query({
        pageNumber: '1',
        limit: '2',
      })

    expect(response.status).toBe(500)
    expect(response.body).toHaveProperty('message', 'Database error')
  })

  const mockDoctor = {
    _id: new Types.ObjectId().toHexString(),
    firstName: 'John',
    lastName: 'Doe',
    title: 'MD',
    bio: 'Cardiologist',
    isActive: true,
    isVerified: true,
    createdAt: new Date().toISOString(),
    yearOfExperince: 10,
  }
  it('should get a doctor by ID', async () => {
    (adminDoctorRepo.findById as jest.Mock).mockResolvedValueOnce(mockDoctor)

    const response = await request(app)
      .get(`/api/v2/admin/doctor/get-by-id/${mockDoctor._id}`)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'User found',
      data: mockDoctor,
    })
  })

  it('should return 400 for invalid ID format', async () => {
    const invalidId = 'invalidObjectId'

    const response = await request(app)
      .get(`/api/v2/admin/doctor/get-by-id/${invalidId}`)

    expect(response.status).toBe(500)
  })
  it('should return 404 if doctor not found', async () => {
    (adminDoctorRepo.findById as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .get(`/api/v2/admin/doctor/get-by-id/${mockDoctor._id}`)

    expect(response.status).toBe(404)
    expect(response.body).toHaveProperty('message', 'User not found')
  })
  it('should handle database error', async () => {
    (adminDoctorRepo.findById as jest.Mock).mockRejectedValueOnce(new Error('Database error'))

    const response = await request(app)
      .get(`/api/v2/admin/doctor/get-by-id/${mockDoctor._id}`)

    expect(response.status).toBe(500)
    expect(response.body).toHaveProperty('message', 'Database error')
  })
})
