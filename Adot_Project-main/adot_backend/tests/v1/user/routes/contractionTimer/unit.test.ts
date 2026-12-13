import request from 'supertest'
import app from '../../../../setup'
import ctRepo from '../../../../../src/v1/user/repository/contractionTimerRepo'
import toolUsersRepo from '../../../../../src/v1/user/repository/toolUsersRepo' 
import { isAuthorized } from '../../../../../src/middlewares/user/authorization'
import { Types } from 'mongoose'

jest.mock('../../../../../src/v1/user/repository/contractionTimerRepo', () => ({
  create: jest.fn(),
}))

jest.mock('../../../../../src/middlewares/loggingMiddleware/logMiddleware', () => ({
  loggerMiddleware: jest.fn(),
}))
const userId = new Types.ObjectId() 
const ctId = new Types.ObjectId() 
describe('Contraction Timer Route', () => {

  beforeEach(() => {
    (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
        req.user = { _id: userId }
        next()
    })
})

  it('should create a new contraction timer', async () => {
    const mockRequestData = {
      user: { _id: userId },
      body: {
        startTime: '2024-02-27T08:00:00.000Z',
        endTime: '2024-02-27T08:30:00.000Z',
        contractions: [
          { startTime: '2024-02-27T08:05:00.000Z', endTime: '2024-02-27T08:07:00.000Z' },
          { startTime: '2024-02-27T08:10:00.000Z', endTime: '2024-02-27T08:12:00.000Z' },
        ],
      },
    }

    const mockCreatedCt = {
      _id: ctId.toHexString(), 
      userId: userId.toHexString(), 
      sessions: [
        {
          startTime: new Date(mockRequestData.body.startTime),
          endTime: new Date(mockRequestData.body.endTime),
          contractions: mockRequestData.body.contractions.map((contraction) => ({
            startTime: new Date(contraction.startTime),
            endTime: new Date(contraction.endTime),
          })),
          totalContractions: 2, 
          averageDuration: 120, 
          averageFrequency: 0.2, 
        },
      ],
    };

    (ctRepo.create as jest.Mock).mockResolvedValueOnce(mockCreatedCt);

    (toolUsersRepo.create as jest.Mock).mockResolvedValueOnce({})

    const response = await request(app)
      .post('/api/v1/ct/create')
      .send(mockRequestData.body)


    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: "200",
      message: 'Ct created successfully',
      data: {
        _id: ctId.toHexString(), 
        userId: userId.toHexString(), 
        startTime: "2024-02-27T08:00:00.000Z",
        endTime: "2024-02-27T08:30:00.000Z",
        contractions: [
            { startTime: '2024-02-27T08:05:00.000Z', endTime: '2024-02-27T08:07:00.000Z' },
            { startTime: '2024-02-27T08:10:00.000Z', endTime: '2024-02-27T08:12:00.000Z' },
          ], 
        totalContractions: 2,
        averageDuration: 120000,
        averageFrequency: 0.2
      }
    })
  })

  it('should get a contraction timer by ID', async () => {
    const mockCt = {
      _id: ctId,
      userId: userId,
      sessions: [
        {
          startTime: new Date('2024-02-27T08:00:00.000Z'),
          endTime: new Date('2024-02-27T08:30:00.000Z'),
          contractions: [
            {
              startTime: new Date('2024-02-27T08:05:00.000Z'),
              endTime: new Date('2024-02-27T08:07:00.000Z'),
            },
            {
              startTime: new Date('2024-02-27T08:10:00.000Z'),
              endTime: new Date('2024-02-27T08:12:00.000Z'),
            },
          ],
          totalContractions: 2,
          averageDuration: 120000,
          averageFrequency: 0.2,
        },
      ],
    };

    (ctRepo.findById as jest.Mock).mockResolvedValueOnce(mockCt)

    const response = await request(app).get(`/api/v1/ct/${ctId}`)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Ct found',
      data: {
        _id: ctId.toHexString(),
        userId: userId.toHexString(),
        startTime: '2024-02-27T08:00:00.000Z',
        endTime: '2024-02-27T08:30:00.000Z',
        contractions: [{ startTime: '2024-02-27T08:05:00.000Z', endTime: '2024-02-27T08:07:00.000Z' }, { startTime: '2024-02-27T08:10:00.000Z', endTime: '2024-02-27T08:12:00.000Z' }],
        totalContractions: 2,
        averageDuration: 120000,
      }
    })
    
    
  })  

  it('should get all contraction timers for the user', async () => {
    // Mock data
    const mockCts = [
      {
        _id: new Types.ObjectId(),
        userId: userId,
        sessions: [
          {
            startTime: new Date('2024-02-27T08:00:00.000Z'),
            endTime: new Date('2024-02-27T08:30:00.000Z'),
            contractions: [
              {
                startTime: new Date('2024-02-27T08:05:00.000Z'),
                endTime: new Date('2024-02-27T08:07:00.000Z'),
              },
              {
                startTime: new Date('2024-02-27T08:10:00.000Z'),
                endTime: new Date('2024-02-27T08:12:00.000Z'),
              },
            ],
            totalContractions: 2,
            averageDuration: 120000,
          },
        ],
      },
    ];

    (ctRepo.findAllByUser as jest.Mock).mockResolvedValueOnce(mockCts);

    (toolUsersRepo.create as jest.Mock).mockResolvedValueOnce({})

    const response = await request(app).get('/api/v1/cts')

    const expectedBody = {
      statusCode: '200',
      message: 'Ct found',
      data: mockCts.map((ct) => ({
        _id: ct._id.toHexString(),
        userId: userId.toHexString(),
        startTime: '2024-02-27T08:00:00.000Z',
        endTime: '2024-02-27T08:30:00.000Z',
        contractions: [
          { startTime: '2024-02-27T08:05:00.000Z', endTime: '2024-02-27T08:07:00.000Z' },
          { startTime: '2024-02-27T08:10:00.000Z', endTime: '2024-02-27T08:12:00.000Z' },
        ],
        totalContractions: 2,
        averageDuration: 120000,
      })),
    }

    expect(response.status).toBe(200)
    expect(response.body).toEqual(expectedBody)
  })
  it('should update a contraction timer by ID', async () => {
    const updatedData = {
      startTime: '2024-02-27T08:00:00.000Z',
      endTime: '2024-02-27T08:40:00.000Z',
      contractions: [
        { startTime: '2024-02-27T08:05:00.000Z', endTime: '2024-02-27T08:10:00.000Z' },
        { startTime: '2024-02-27T08:15:00.000Z', endTime: '2024-02-27T08:20:00.000Z' },
      ],
    }
  
    const updatedCt = {
      _id: ctId.toHexString(),
      userId: userId.toHexString(),
      sessions: [
        {
          startTime: new Date(updatedData.startTime),
          endTime: new Date(updatedData.endTime),
          contractions: updatedData.contractions.map((contraction) => ({
            startTime: new Date(contraction.startTime),
            endTime: new Date(contraction.endTime),
          })),
          totalContractions: 2,
          averageDuration: 300,
          averageFrequency: 0.3, 
        },
      ],
    };
  
    (ctRepo.update as jest.Mock).mockResolvedValueOnce(updatedCt)
  
    const response = await request(app)
      .put(`/api/v1/ct/${ctId}`)
      .send(updatedData)
  
    // Convert dates to strings for comparison
    const expectedBody = {
      statusCode: '200',
      message: 'Ct updated successfully',
      data: {
        _id: ctId.toHexString(),
        userId: userId.toHexString(),
        sessions: [
          {
            startTime: '2024-02-27T08:00:00.000Z',
            endTime: '2024-02-27T08:40:00.000Z',
            contractions: [
              { startTime: '2024-02-27T08:05:00.000Z', endTime: '2024-02-27T08:10:00.000Z' },
              { startTime: '2024-02-27T08:15:00.000Z', endTime: '2024-02-27T08:20:00.000Z' },
            ],
            totalContractions: 2,
            averageDuration: 300, 
            averageFrequency: 0.3, 
          },
        ],
      },
    }
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual(expectedBody)
  })
  
  it('should delete a contraction timer entry by ID', async () => {
    const mockResponse = {
        statusCode: '200',
        message: 'Ct deleted successfully',
    };

    (ctRepo.deleteById as jest.Mock).mockResolvedValueOnce(mockResponse)

    const response = await request(app).delete(`/api/v1/ct/delete/${ctId}`)

    expect(response.status).toBe(200) 
    expect(ctRepo.deleteById).toHaveBeenCalledWith(ctId) 
    expect(response.body).toEqual(mockResponse) 
})
})
