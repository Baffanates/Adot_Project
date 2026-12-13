import request from 'supertest'
import app from '../../../../setup'
import kickcountRepo from '../../../../../src/v1/user/repository/kickcountRepo'
import toolUsersRepo from '../../../../../src/v1/user/repository/toolUsersRepo' 
import { isAuthorized } from '../../../../../src/middlewares/user/authorization'
import { Types } from 'mongoose'

jest.mock('../../../../../src/v1/user/repository/kickcountRepo', () => ({
  create: jest.fn(),
}))

jest.mock('../../../../../src/middlewares/loggingMiddleware/logMiddleware', () => ({
  loggerMiddleware: jest.fn(),
}))
const userId = new Types.ObjectId() 
const kickId = new Types.ObjectId() 

describe('Kick Counter Route', () => {

  beforeEach(() => {
    (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
        req.user = { _id: userId }
        next()
    })
})

  it('should create a new kick counter', async () => {
    const mockRequestData = {
      user: { _id: userId },
      body: {
        date: '2024-02-27T08:00:00.000Z',
        count: 5,
        userId: userId
      },
    }

    const mockCreatedKick = {
      _id: kickId.toHexString(), 
      userId: userId.toHexString(), 
      date: '2024-02-27T08:00:00.000Z',
      count: 5
    };

    (kickcountRepo.create as jest.Mock).mockResolvedValueOnce(mockCreatedKick);

    (toolUsersRepo.create as jest.Mock).mockResolvedValueOnce({})

    const response = await request(app)
      .post('/api/v1/kick-counter/create')
      .send(mockRequestData.body)


    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: "200",
      message: 'Kick created successfully',
      data: {
        _id: kickId.toHexString(), 
      userId: userId.toHexString(), 
      date: '2024-02-27T08:00:00.000Z',
      count: 5 
      }
    })
  })

  it('should get a kick count by ID', async () => {
    const mockKick = {
      _id: kickId,
      userId: userId,
      date: '2024-02-27T08:00:00.000Z',
      count: 5
    };

    (kickcountRepo.findById as jest.Mock).mockResolvedValueOnce(mockKick)

    const response = await request(app).get(`/api/v1/kick-counter/${kickId}`)

    expect(response.status).toBe(200)
  
    
  })  

  it('should update a kick counter by ID', async () => {
    const mockUpdatedRequestData = {
      user: { _id: userId },
      body: {
        date: '2024-02-27T08:00:00.000Z',
        count: 5,
        userId: userId
      },
    };

    (kickcountRepo.update as jest.Mock).mockResolvedValueOnce(mockUpdatedRequestData)
  
    const response = await request(app)
      .put(`/api/v1/kick-counter/${kickId}`)
      .send(mockUpdatedRequestData.body)
    
    expect(response.status).toBe(200)
  
  })
  
  it('should delete a kick counter entry by ID', async () => {
    const mockResponse = 
    { statusCode: '200', message: 'Kick deleted successfuly', data: {} };

    (kickcountRepo.deleteById as jest.Mock).mockResolvedValueOnce(mockResponse)

    const response = await request(app).delete(`/api/v1/kick-counter/${kickId}`)
    expect(response.status).toBe(200) 
    expect(kickcountRepo.deleteById).toHaveBeenCalledWith(kickId) 
    expect(response.body).toEqual(mockResponse) 
})
})