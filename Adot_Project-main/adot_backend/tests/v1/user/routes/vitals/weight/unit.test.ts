import request from 'supertest'
import { Types } from 'mongoose'
import { isAuthorized } from '../../../../../../src/middlewares/user/authorization'
import app from '../../../../../setup'
import weightRepo from '../../../../../../src/v1/user/repository/weightRepo'

jest.mock('../../../../../../src/middlewares/loggingMiddleware/logMiddleware', () => ({
  loggerMiddleware: jest.fn(),
}))

jest.mock('../../../../../../src/v1/user/repository/weightRepo', () => ({
  default: jest.fn(),
}))

describe('Weight Routes', () => {
  beforeEach(() => {
    (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { _id: new Types.ObjectId().toHexString() }
      next()
    })
  })

  const userId = new Types.ObjectId()
  const weightId = new Types.ObjectId()

  it('should create a new weight entry', async () => {
    const mockReqBody = {
      userId: userId,
      unit: 'kg',
      weight: 75,
      createdAt: new Date(),
    }

    const mockCreatedWeight = {
      _id: weightId,
      userId: userId,
      unit: mockReqBody.unit,
      value: mockReqBody.weight,
      createdAt: mockReqBody.createdAt,
    };
    (weightRepo.create as jest.Mock).mockResolvedValueOnce(mockCreatedWeight)

    const response = await request(app)
      .post('/api/v1/weight/create')
      .send(mockReqBody)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Weight created successfully',
      data: {
        ...mockCreatedWeight,
        createdAt: mockCreatedWeight.createdAt.toISOString(),
        _id: weightId.toHexString(),
        userId: userId.toHexString(),
      },
    })
  })

  it('should get weight by id', async () => {
    const mockWeight = {
      _id: weightId,
      userId: userId,
      unit: 'kg',
      value: 75,
      createdAt: new Date(),
    };
    (weightRepo.findById as jest.Mock).mockResolvedValueOnce(mockWeight)

    const response = await request(app)
      .get(`/api/v1/weight/${weightId}`)
      .send()

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Weight found',
      data: {
        ...mockWeight,
        createdAt: mockWeight.createdAt.toISOString(),
        _id: weightId.toHexString(),
        userId: userId.toHexString(),
      },
    })
  })

  it('should get all weights', async () => {
    const mockWeights = [
      {
        _id: weightId,
        userId: userId,
        unit: 'kg',
        value: 75,
        createdAt: new Date(),
      },
    ];
    (weightRepo.findAllByUser as jest.Mock).mockResolvedValueOnce(mockWeights)

    const response = await request(app)
      .get('/api/v1/weights')
      .send()

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Weights found',
      data: mockWeights.map(weight => ({
        ...weight,
        createdAt: weight.createdAt.toISOString(),
        _id: weight._id.toHexString(),
        userId: weight.userId.toHexString(),
      })),
    })
  })

  it('should update weight by id', async () => {
    const updatedWeight = {
      _id: weightId,
      userId: userId,
      unit: 'kg',
      value: 80,
      createdAt: new Date(),
    }
    const mockReqBody = {
      unit: 'kg',
      weight: 80,
    };
    (weightRepo.update as jest.Mock).mockResolvedValueOnce(updatedWeight)

    const response = await request(app)
      .put(`/api/v1/weight/${weightId}`)
      .send(mockReqBody)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Weight updated successfully',
      data: {
        ...updatedWeight,
        createdAt: updatedWeight.createdAt.toISOString(),
        _id: weightId.toHexString(),
        userId: userId.toHexString(),
      },
    })
  })

  it('should delete weight by id', async () => {
    const mockWeight = {
      _id: weightId,
      userId: userId,
      unit: 'kg',
      value: 75,
      createdAt: new Date(),
    };
    (weightRepo.deleteById as jest.Mock).mockResolvedValueOnce(mockWeight)

    const response = await request(app)
      .delete(`/api/v1/weight/delete/${weightId}`)
      .send()

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Weight deleted successfully',
    })
  })


  it('should get graph of weight data', async () => {
    const mockGraphData = [
      { day: 1, averageValue: 75 },
      { day: 2, averageValue: 76 },
      { day: 3, averageValue: 74 },
    ];

    (weightRepo.computeAggregate as jest.Mock).mockResolvedValueOnce(mockGraphData)

    const requestBody = {
      month: 3, 
      year: 2024, 
    }

    const response = await request(app)
      .post('/api/v1/graph/weight')
      .send(requestBody)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Graph data',
      data: mockGraphData,
    })
  })
})
