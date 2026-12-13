import request from 'supertest'
import { Types } from 'mongoose'
import { isAuthorized } from '../../../../../../src/middlewares/user/authorization'
import app from '../../../../../setup'
import bpRepo from '../../../../../../src/v1/user/repository/bloodPreasureRepo'
import userRepo from '../../../../../../src/v1/user/repository/userRepo'

jest.mock('../../../../../../src/middlewares/loggingMiddleware/logMiddleware', () => ({
  loggerMiddleware: jest.fn(),
}))
const userId = new Types.ObjectId()
const mockTrimester = 2 
const mockBpId = new Types.ObjectId()

describe('Blood Pressure Routes', () => {
  beforeEach(() => {
    (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
      req.user = userId
      next()
    });
    (userRepo.calculateWeekAndTrimester as jest.Mock).mockResolvedValue({ trimester: mockTrimester })

  })

  it('should create a new blood pressure entry', async () => {
    
    
    (userRepo.calculateWeekAndTrimester as jest.Mock).mockResolvedValueOnce({ trimester: mockTrimester })

    
    const requestBody = {
      unit: 'mmHg',
      systolicPressure: 120,
      diastolicPressure: 80,
      bloodPressureData: {
        alertFlag: 'Normal',
        ranges: {
          systolic: { min: 90, max: 140 },
          diastolic: { min: 60, max: 90 },
        },
      },
      createdAt: new Date(),
    }

    const mockCreatedBp = {
      _id: mockBpId,
      userId: userId, 
      unit: requestBody.unit,
      systolic: requestBody.systolicPressure,
      diastolic: requestBody.diastolicPressure,
      flag: requestBody.bloodPressureData.alertFlag,
      sysmin: requestBody.bloodPressureData.ranges.systolic.min,
      sysmax: requestBody.bloodPressureData.ranges.systolic.max,
      diamin: requestBody.bloodPressureData.ranges.diastolic.min,
      diamax: requestBody.bloodPressureData.ranges.diastolic.max,
      createdAt: requestBody.createdAt,
    };

    (bpRepo.create as jest.Mock).mockImplementation((data) => {
      expect(data.userId).toBe(userId) 
      return Promise.resolve(mockCreatedBp)
    })

    const response = await request(app)
      .post('/api/v1/bp/create')
      .send(requestBody)

      const expectedResponseBody = {
        statusCode: '200',
        message: 'Bp created successfully',
        data: {
          ...mockCreatedBp,
          _id: mockBpId.toHexString(), 
          userId: userId.toHexString(), 
          createdAt: requestBody.createdAt.toISOString(), 
        },
      }
      
      expect(response.body).toEqual(expectedResponseBody)
  })

  it('should get a blood pressure entry by ID', async () => {
    const mockBpData = {
      _id: mockBpId,
      userId: userId.toHexString(), 
      unit: 'mmHg',
      systolic: 120,
      diastolic: 80,
      flag: 'Normal',
      sysmin: 90,
      sysmax: 140,
      diamin: 60,
      diamax: 90,
      createdAt: new Date(),
    };

    (bpRepo.findById as jest.Mock).mockResolvedValueOnce(mockBpData)

    const response = await request(app).get(`/api/v1/bp/${mockBpId}`)

    
    expect(response.status).toBe(200)
    expect(bpRepo.findById).toHaveBeenCalledWith(mockBpId) 
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Bp found',
      data: {
        ...mockBpData,
        _id: mockBpId.toHexString(),
        userId: userId.toHexString(), 
        createdAt: mockBpData.createdAt.toISOString(), 
      },
    })
  })

  it('should get all blood pressure entries', async () => {
    const mockBpEntries = [
      {
        _id: new Types.ObjectId(),
        userId: userId.toHexString(),
        unit: 'mmHg',
        systolic: 120,
        diastolic: 80,
        flag: 'Normal',
        sysmin: 90,
        sysmax: 140,
        diamin: 60,
        diamax: 90,
        createdAt: new Date(),
      },
    ];

    (bpRepo.findAllByUser as jest.Mock).mockResolvedValueOnce(mockBpEntries)

    const response = await request(app).get('/api/v1/bps')

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Bp found',
      data: mockBpEntries.map(entry => ({
        ...entry,
        _id: entry._id.toHexString(), 
        userId: userId.toHexString(), 
        createdAt: entry.createdAt.toISOString(), 
      })),
    })
  })

  it('should update a blood pressure entry by ID', async () => {
    const updatedBpData = {
        _id: mockBpId.toHexString(), 
        userId: userId.toHexString(), 
        unit: 'mmHg',
        systolic: 130,
        diastolic: 85, 
        flag: 'High', 
        sysmin: 90,
        sysmax: 140,
        diamin: 60,
        diamax: 90,
        createdAt: new Date(),
    };
    
    (bpRepo.update as jest.Mock).mockResolvedValueOnce(updatedBpData)
    
    const response = await request(app)
        .put(`/api/v1/bp/${mockBpId}`)
        .send({
            systolic: 130,
            diastolic: 85,
            flag: 'High',
        })

   
    expect(response.body).toEqual({
        statusCode: '200',
        message: 'Bp updated successfully',
        data: {
            ...updatedBpData,
            createdAt: updatedBpData.createdAt.toISOString(), 
        },
    })
})
it('should delete a blood pressure entry by ID', async () => {
    const mockBpId = new Types.ObjectId()
    const mockResponse = {
      statusCode: '200',
      message: 'Bp deleted successfully',
    };

    (bpRepo.deleteById as jest.Mock).mockResolvedValueOnce(mockResponse)

    const response = await request(app).delete(`/api/v1/bp/delete/${mockBpId}`)

    expect(response.status).toBe(200) 
    expect(bpRepo.deleteById).toHaveBeenCalledWith(mockBpId) 
    expect(response.body).toEqual(mockResponse) 
  })

  it('should get graph data for blood pressure', async () => {
    const mockGraphData = [
      {
        month: 1,
        day: 1,
        systolic: 120,
        diastolic: 80,
      },
    ];

    (bpRepo.computeAggregate as jest.Mock).mockResolvedValueOnce(mockGraphData)

    const response = await request(app)
      .post('/api/v1/graph/bp')
      .send({
        month: 1,
        year: 2024, 
      })

    expect(response.status).toBe(200)
    expect(bpRepo.computeAggregate).toHaveBeenCalled() 
    expect(response.body.message).toBe('Graph data') 
    expect(response.body.data).toEqual(mockGraphData) 
})

  
  
})
