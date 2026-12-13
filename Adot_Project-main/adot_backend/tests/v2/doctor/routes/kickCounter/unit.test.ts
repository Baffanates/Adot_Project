import request from 'supertest'
import app from '../../../../setup'
import kickCounterRepo from '../../../../../src/v2/doctor/repositories/kickCounterRepo'
import { isAuthorizedDoctor } from '../../../../../src/middlewares/doctor/authorization'
import { Types } from 'mongoose'

jest.mock('../../../../../src/v2/doctor/repositories/kickCounterRepo', () => ({
  findAllByUser: jest.fn(),
}))

const userId = new Types.ObjectId()
const doctorId = new Types.ObjectId()

describe('Doctor Kick Counter Route', () => {
    beforeEach(() => {
        (isAuthorizedDoctor as jest.Mock).mockImplementation((req, res, next) => {
            req.user = { _id: userId }
            next()
        })
    })
  it('should get all kicks by user', async () => {
    jest.mock('../../../../../src/middlewares/doctor/authorization', () => ({
      isAuthorizedDoctor: jest.fn().mockImplementation((req, res, next) => {
        req.user = { _id: doctorId }
        next()
      })
    }))


    const mockKicks = [
      { _id: new Types.ObjectId(), date: '2024-02-27T08:00:00.000Z', count: 5 },
      { _id: new Types.ObjectId(), date: '2024-02-28T08:00:00.000Z', count: 3 }
    ];

    (kickCounterRepo.findAllByUser as jest.Mock).mockResolvedValueOnce(mockKicks)

    const stringifiedMockKicks = mockKicks.map(kick => ({ ...kick, _id: kick._id.toHexString() }))

    const response = await request(app)
      .get(`/api/v2/doctor/kick/${userId}`)
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: "200",
      message: 'Kick found',
      data: stringifiedMockKicks 
    })
  })
  it('should return 401 when user is not authorized as a doctor', async () => {
    (isAuthorizedDoctor as jest.Mock).mockImplementation((req, res) => {
        res.status(401).send({ message: 'Unauthorized' })
    })

    const response = await request(app)
        .get(`/api/v2/doctor/kick/${userId}`)

    expect(response.status).toBe(401)
    expect(response.body).toEqual({ message: 'Unauthorized' })
})
it('should return an empty kick list when no kicks are found for the user', async () => {
    (kickCounterRepo.findAllByUser as jest.Mock).mockResolvedValueOnce([])

    const response = await request(app)
        .get(`/api/v2/doctor/kick/${userId}`)
    
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
        statusCode: "200",
        message: 'Kick found',
        data: []
    })
})
it('should return 500 when an error occurs while fetching kicks', async () => {
    const errorMessage = 'Internal Server Error';
    (kickCounterRepo.findAllByUser as jest.Mock).mockRejectedValueOnce(new Error(errorMessage))

    const response = await request(app)
        .get(`/api/v2/doctor/kick/${userId}`)
    
    expect(response.status).toBe(500)
    expect(response.body).toEqual({ message: errorMessage, statusCode: "500" })
})
})
