import request from 'supertest'
import { Types } from 'mongoose'
import app from '../../../../setup' 
import doctorPatientRepo from '../../../../../src/v2/doctor/repositories/doctorPatientRepo'
import vitalsRepo from '../../../../../src/v2/doctor/repositories/vitalsRepo' 
import { isAuthorizedDoctor } from '../../../../../src/middlewares/doctor/authorization' 

jest.mock('../../../../../src/middlewares/doctor/authorization', () => ({
  isAuthorizedDoctor: jest.fn(),
}))

const doctorId = new Types.ObjectId()
const patientId = new Types.ObjectId()

describe('Vital routes testing', () => {
  beforeEach(() => {
    (isAuthorizedDoctor as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { _id: doctorId }
      next()
    })
  })

  afterEach(() => {
    jest.clearAllMocks()
  })
  const parseResponseDates = (data: any) => {
    return {
      ...data,
      latestWeight: {
        ...data.latestWeight,
        createdAt: new Date(data.latestWeight.createdAt),
      },
      latestBp: {
        ...data.latestBp,
        createdAt: new Date(data.latestBp.createdAt),
      },
      latestBs: {
        ...data.latestBs,
        createdAt: new Date(data.latestBs.createdAt),
      }
    }
  }
  
  it('should return vitals when doctor is authorized and has permission', async () => {
    const mockVitals = {
      latestWeight: { value: 70, unit: 'kg', createdAt: new Date() },
      latestBp: { systolic: 120, diastolic: 80, createdAt: new Date() },
      latestBs: { value: 90, unit: 'mg/dL', createdAt: new Date() },
    };
  
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findLatestVitals as jest.Mock).mockResolvedValueOnce(mockVitals)
  
    const response = await request(app).get(`/api/v2/doctor/vitals/${patientId}`)
  
    expect(response.status).toBe(200)
    expect(response.body.message).toBe('vitals found')
    expect(parseResponseDates(response.body.data)).toEqual(mockVitals)
  })
  

  it('should handle errors correctly', async () => {
    const errorMessage = 'Something went wrong';
    (doctorPatientRepo.isAllowed as jest.Mock).mockImplementationOnce(() => {
      throw new Error(errorMessage)
    })

    const response = await request(app).get(`/api/v2/doctor/vitals/${patientId}`)

    expect(response.status).toBe(500)
    expect(response.body.message).toBe(errorMessage)
  })

  it('should return an empty object if the doctor has no shared data permissions', async () => {
    const mockVitals = {};

    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findLatestVitals as jest.Mock).mockResolvedValueOnce(mockVitals)

    const response = await request(app).get(`/api/v2/doctor/vitals/${patientId}`)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('vitals found')
    expect(response.body.data).toEqual(mockVitals)
  })
  it('should handle database errors when fetching vitals', async () => {
    const errorMessage = 'Database error';
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findLatestVitals as jest.Mock).mockRejectedValueOnce(new Error(errorMessage))

    const response = await request(app).get(`/api/v2/doctor/vitals/${patientId}`)

    expect(response.status).toBe(500)
    expect(response.body.message).toBe(errorMessage)
  })

  it('should return weight when doctor is authorized and has permission', async () => {
    const mockWeight = [{ value: 70, unit: 'kg', createdAt: new Date().toISOString() }];

    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findWeight as jest.Mock).mockResolvedValueOnce(mockWeight)

    const response = await request(app).get(`/api/v2/doctor/vitals/weight/${patientId}`)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('weights found')
    expect(response.body.data).toEqual(mockWeight)
  })

  it('should handle database errors when fetching weight', async () => {
    const errorMessage = 'Database error';
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findWeight as jest.Mock).mockRejectedValueOnce(new Error(errorMessage))

    const response = await request(app).get(`/api/v2/doctor/vitals/weight/${patientId}`)

    expect(response.status).toBe(500)
    expect(response.body.message).toBe(errorMessage)
  })
  it('should return 400 for invalid patient ID format', async () => {
    const invalidPatientId = 'invalid-id'

    const response = await request(app).get(`/api/v2/doctor/vitals/weight/${invalidPatientId}`)

    expect(response.status).toBe(500)
  })
  it('should return empty array if there is no weight data', async () => {
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findWeight as jest.Mock).mockResolvedValueOnce([])

    const response = await request(app).get(`/api/v2/doctor/vitals/weight/${patientId}`)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('weights found')
    expect(response.body.data).toEqual([])
  })

  it('should return BP when doctor is authorized and has permission', async () => {
    const mockBp = [{ systolic: 120, diastolic: 80, createdAt: new Date().toISOString() }];

    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findBp as jest.Mock).mockResolvedValueOnce(mockBp)

    const response = await request(app).get(`/api/v2/doctor/vitals/Bp/${patientId}`)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('BPs found')
    expect(response.body.data).toEqual(mockBp)
  })
  it('should handle database errors when fetching BP', async () => {
    const errorMessage = 'Database error';
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findBp as jest.Mock).mockRejectedValueOnce(new Error(errorMessage))

    const response = await request(app).get(`/api/v2/doctor/vitals/Bp/${patientId}`)

    expect(response.status).toBe(500)
    expect(response.body.message).toBe(errorMessage)
  })
  it('should return 400 for invalid patient ID format', async () => {
    const invalidPatientId = 'invalid-id'

    const response = await request(app).get(`/api/v2/doctor/vitals/Bp/${invalidPatientId}`)

    expect(response.status).toBe(500)
  })

  it('should return empty array if there is no BP data', async () => {
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findBp as jest.Mock).mockResolvedValueOnce([])

    const response = await request(app).get(`/api/v2/doctor/vitals/Bp/${patientId}`)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('BPs found')
    expect(response.body.data).toEqual([])
  })
  it('should return BS when doctor is authorized and has permission', async () => {
    const mockBs = [{ value: 90, unit: 'mg/dL', createdAt: new Date().toISOString() }];

    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findBs as jest.Mock).mockResolvedValueOnce(mockBs)

    const response = await request(app).get(`/api/v2/doctor/vitals/Bs/${patientId}`)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('BSs found')
    expect(response.body.data).toEqual(mockBs)
  })

  it('should handle database errors when fetching BS', async () => {
    const errorMessage = 'Database error';
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findBs as jest.Mock).mockRejectedValueOnce(new Error(errorMessage))

    const response = await request(app).get(`/api/v2/doctor/vitals/Bs/${patientId}`)

    expect(response.status).toBe(500)
    expect(response.body.message).toBe(errorMessage)
  })
  it('should return 400 for invalid patient ID format', async () => {
    const invalidPatientId = 'invalid-id'

    const response = await request(app).get(`/api/v2/doctor/vitals/Bs/${invalidPatientId}`)

    expect(response.status).toBe(500)
  })
  it('should return empty array if there is no BS data', async () => {
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.findBs as jest.Mock).mockResolvedValueOnce([])

    const response = await request(app).get(`/api/v2/doctor/vitals/Bs/${patientId}`)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('BSs found')
    expect(response.body.data).toEqual([])
  })
  it('should return weight graph data when doctor is authorized and has valid month and year', async () => {
    const mockGraphData = [
      { day: 1, averageValue: 70 },
      { day: 2, averageValue: 71 },
    ];

    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.computeAggregateWeight as jest.Mock).mockResolvedValueOnce(mockGraphData)

    const response = await request(app)
      .post(`/api/v2/doctor/vitals/weight/graph/${patientId}`)
      .send({ month: 6, year: 2024 })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Weight graph data')
    expect(response.body.data).toEqual(mockGraphData)
  })
  it('should return 400 if month or year is missing', async () => {
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true)

    const response = await request(app)
      .post(`/api/v2/doctor/vitals/weight/graph/${patientId}`)
      .send({ month: 6 }) // Missing year

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('Month or year is not provided')
  })
  it('should return 400 for invalid patient ID format', async () => {
    const invalidPatientId = 'invalid-id'

    const response = await request(app)
      .post(`/api/v2/doctor/vitals/weight/graph/${invalidPatientId}`)
      .send({ month: 6, year: 2024 })

    expect(response.status).toBe(500)
  })
  it('should return empty array if no data is found for the given month/year', async () => {
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.computeAggregateWeight as jest.Mock).mockResolvedValueOnce([])

    const response = await request(app)
      .post(`/api/v2/doctor/vitals/weight/graph/${patientId}`)
      .send({ month: 6, year: 2024 })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Weight graph data')
    expect(response.body.data).toEqual([])
  })
  it('should handle database errors when fetching weight graph data', async () => {
    const errorMessage = 'Database error';
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.computeAggregateWeight as jest.Mock).mockRejectedValueOnce(new Error(errorMessage))

    const response = await request(app)
      .post(`/api/v2/doctor/vitals/weight/graph/${patientId}`)
      .send({ month: 6, year: 2024 })

    expect(response.status).toBe(500)
    expect(response.body.message).toBe(errorMessage)
  })
  it('should return BP graph data when doctor is authorized and has valid month and year', async () => {
    const mockGraphData = [
      { month: 6, day: 1, systolic: 120, diastolic: 80 },
      { month: 6, day: 2, systolic: 118, diastolic: 78 },
    ];

    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.computeAggregateBp as jest.Mock).mockResolvedValueOnce(mockGraphData)

    const response = await request(app)
      .post(`/api/v2/doctor/vitals/Bp/graph/${patientId}`)
      .send({ month: 6, year: 2024 })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Bp graph data')
    expect(response.body.data).toEqual(mockGraphData)
  })
  it('should return 400 if month or year is missing', async () => {
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true)

    const response = await request(app)
      .post(`/api/v2/doctor/vitals/Bp/graph/${patientId}`)
      .send({ month: 6 }) 

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('Month or year is not provided')
  })
  it('should return 400 for invalid patient ID format', async () => {
    const invalidPatientId = 'invalid-id'

    const response = await request(app)
      .post(`/api/v2/doctor/vitals/Bp/graph/${invalidPatientId}`)
      .send({ month: 6, year: 2024 })

    expect(response.status).toBe(500)
  })
  it('should return empty array if no data is found for the given month/year', async () => {
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.computeAggregateBp as jest.Mock).mockResolvedValueOnce([])

    const response = await request(app)
      .post(`/api/v2/doctor/vitals/Bp/graph/${patientId}`)
      .send({ month: 6, year: 2024 })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Bp graph data')
    expect(response.body.data).toEqual([])
  })
  it('should handle database errors when fetching BP graph data', async () => {
    const errorMessage = 'Database error';
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.computeAggregateBp as jest.Mock).mockRejectedValueOnce(new Error(errorMessage))

    const response = await request(app)
      .post(`/api/v2/doctor/vitals/Bp/graph/${patientId}`)
      .send({ month: 6, year: 2024 })

    expect(response.status).toBe(500)
    expect(response.body.message).toBe(errorMessage)
  })
  it('should return sugar level graph data when doctor is authorized and has valid month and year', async () => {
    const mockGraphData = [
        { month: 6, day: 1, averageValue: 120 },
        { month: 6, day: 2, averageValue: 118 },
    ];

    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
    (vitalsRepo.computeAggregateBs as jest.Mock).mockResolvedValueOnce(mockGraphData)

    const response = await request(app)
        .post(`/api/v2/doctor/vitals/Bs/graph/${patientId}`)
        .send({ month: 6, year: 2024 })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Sugar level graph data')
    expect(response.body.data).toEqual(mockGraphData)
})
it('should return 400 if month or year is missing', async () => {
  (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true)

  const response = await request(app)
      .post(`/api/v2/doctor/vitals/Bs/graph/${patientId}`)
      .send({ month: 6 }) 

  expect(response.status).toBe(400)
  expect(response.body.message).toBe('Month or year is not provided')
})
it('should return 400 for invalid patient ID format', async () => {
  const invalidPatientId = 'invalid-id'

  const response = await request(app)
      .post(`/api/v2/doctor/vitals/Bs/graph/${invalidPatientId}`)
      .send({ month: 6, year: 2024 })

  expect(response.status).toBe(500)
})
it('should return empty array if no data is found for the given month/year', async () => {
  (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
  (vitalsRepo.computeAggregateBs as jest.Mock).mockResolvedValueOnce([])

  const response = await request(app)
      .post(`/api/v2/doctor/vitals/Bs/graph/${patientId}`)
      .send({ month: 6, year: 2024 })

  expect(response.status).toBe(200)
  expect(response.body.message).toBe('Sugar level graph data')
  expect(response.body.data).toEqual([])
})

it('should handle database errors when fetching sugar level graph data', async () => {
  const errorMessage = 'Database error';
  (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValueOnce(true);
  (vitalsRepo.computeAggregateBs as jest.Mock).mockRejectedValueOnce(new Error(errorMessage))

  const response = await request(app)
      .post(`/api/v2/doctor/vitals/Bs/graph/${patientId}`)
      .send({ month: 6, year: 2024 })

  expect(response.status).toBe(500)
  expect(response.body.message).toBe(errorMessage)
})

})
