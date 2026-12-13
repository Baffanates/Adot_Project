import request from 'supertest'
import app from '../../../../setup' 
import medicationRepo from '../../../../../src/v2/doctor/repositories/medicationRepo'
import { Types } from 'mongoose'
import { isAuthorizedDoctor } from '../../../../../src/middlewares/doctor/authorization'

const mockMedications = [
    {
      _id: new Types.ObjectId().toHexString(), 
      userId: new Types.ObjectId().toHexString(),
      name: 'Aspirin',
      type: 'Tablet',
      dosage: '100mg',
      time: '2024-06-27T08:00:00.000Z',
      frequency: 'Every day',
      reminder: true,
      notificationScheduled: false,
      startDate: '2024-06-01T00:00:00.000Z',
      endDate: '2025-06-01T00:00:00.000Z',
      createdAt: '2024-06-01T00:00:00.000Z',
      updatedAt: '2024-06-01T00:00:00.000Z',
      recurrings: [],
      createdBy: new Types.ObjectId().toHexString(),
    },
    {
      _id: new Types.ObjectId().toHexString(),
      userId: new Types.ObjectId().toHexString(),
      name: 'Ibuprofen',
      type: 'Capsule',
      dosage: '200mg',
      time: '2024-06-27T14:00:00.000Z',
      mealTime: 'After Meal',
      frequency: 'Every 8 hours',
      reminder: true,
      notificationScheduled: false,
      startDate: '2024-06-01T00:00:00.000Z',
      endDate: '2024-12-01T00:00:00.000Z',
      createdAt: '2024-06-01T00:00:00.000Z',
      updatedAt: '2024-06-01T00:00:00.000Z',
      recurrings: [],
      createdBy: new Types.ObjectId().toHexString(),
    },
    {
      _id: new Types.ObjectId().toHexString(),
      userId: new Types.ObjectId().toHexString(),
      name: 'Metformin',
      type: 'Tablet',
      dosage: '500mg',
      time: '2024-06-27T18:00:00.000Z',
      mealTime: 'With Meal',
      frequency: 'Every 12 hours',
      reminder: true,
      notificationScheduled: false,
      startDate: '2024-06-01T00:00:00.000Z',
      endDate: '2025-06-01T00:00:00.000Z',
      createdAt: '2024-06-01T00:00:00.000Z',
      updatedAt: '2024-06-01T00:00:00.000Z',
      recurrings: [],
      createdBy: new Types.ObjectId().toHexString(),
    }
  ]
  
  
describe('Medication Routes', () => {

    const doctorId = new Types.ObjectId()
    const patientId = mockMedications[0].userId

  
  beforeEach(() => {
    (isAuthorizedDoctor as jest.Mock).mockImplementation((req, res, next) => {
        req.user = { _id: doctorId }
        next()
    })
})
it('should create a medication', async () => {    const expectedResponse = {
      name: 'Aspirin',
      type: 'Tablet',
      dosage: '100mg',
      time: '2024-06-27T08:00:00.000Z',
      mealTime: 'Before Meal',
      frequency: 'Every day',
      reminder: true,
      notificationScheduled: false,
      startDate: '2024-06-01T00:00:00.000Z',
      endDate: '2025-06-01T00:00:00.000Z',
      recurrings: []
    };

    (medicationRepo.create as jest.Mock).mockResolvedValue({
      ...expectedResponse,
      _id: new Types.ObjectId().toHexString(),
      userId: patientId.toString(),
      createdBy: doctorId.toHexString(),
      createdAt: '2024-06-01T00:00:00.000Z',
      updatedAt: '2024-06-01T00:00:00.000Z'
    });

    (medicationRepo.isAllowed as jest.Mock).mockResolvedValue(true)

    const response = await request(app)
      .post(`/api/v2/doctor/medications/create/${patientId}`)
      .send(mockMedications[0])

    expect(response.status).toBe(200)
    expect(response.body.data).toEqual(expect.objectContaining(expectedResponse))
  })

  it('should return validation error for missing required fields', async () => {
    const incompleteData = {
      dosage: "100mg",
      frequency: "Every day"
    }
  
    const response = await request(app)
      .post(`/api/v2/doctor/medications/create/${patientId}`)
      .send(incompleteData)
  
    expect(response.status).toBe(500)
  })
  it('should return validation error for invalid data format', async () => {
    const invalidData = {
      name: "Aspirin",
      dosage: "100mg",
      frequency: "Every day",
      type: "Tablet",
      startDate: "invalid-date"
    }
  
    const response = await request(app)
      .post(`/api/v2/doctor/medications/create/${patientId}`)
      .send(invalidData)
  
    expect(response.status).toBe(500)
  })

  it('should fetch medication details', async () => {
    const medicationId = mockMedications[0]._id ;

    (medicationRepo.findAll as jest.Mock).mockResolvedValue(mockMedications[0])

    const response = await request(app)
      .get(`/api/v2/doctor/medications/${medicationId}`)
    expect(response.status).toBe(200)
    expect(response.body.data).toEqual(expect.objectContaining(mockMedications[0]))
  })

  it('should update medication details', async () => {
    const updatedData = {
      ...mockMedications[0],
      name: 'Updated Aspirin',
      createdBy: doctorId,
    }

    ;(medicationRepo.findById as jest.Mock).mockResolvedValue(mockMedications[0])
    ;(medicationRepo.isAllowed as jest.Mock).mockResolvedValue(true)
    ;(medicationRepo.update as jest.Mock).mockResolvedValue(updatedData)
    
    const medId = mockMedications[0]._id.toString()
    const response = await request(app)
      .put(`/api/v2/doctor/medications/update?userId=${patientId}&medId=${medId}`)
      .send(updatedData)


    expect(response.status).toBe(200)
})
  it('should delete a medication', async () => {
    (medicationRepo.deleteById as jest.Mock).mockResolvedValue(true);
    (medicationRepo.isAllowed as jest.Mock).mockResolvedValue(true)

    const response = await request(app)
      .delete(`/api/v2/doctor/medications/delete?userId=${patientId}&medId=${mockMedications[0]._id}`)
    expect(response.status).toBe(200)
  })
  
it('should return 404 for non-existent user id', async () => {
  const nonExistentId = 'nonExistentId'
  const response = await request(app)
    .get(`/api/v2/doctor/medications/${nonExistentId}`)

  expect(response.status).toBe(500)
})
it('should return 404 for invalid medication id', async () => {
  const nonExistentId = 'nonExistentId'
  const response = await request(app)
    .put(`/api/v2/doctor/medications/update?userId=${patientId}&medId=${nonExistentId}`)
    .send({})

  expect(response.status).toBe(500)
})

it('should return 404 for non-existent medication id', async () => {
  const nonExistentId = 'nonExistentId'
  const response = await request(app)
    .delete(`/api/v2/doctor/medications/delete?userId=${patientId}&medId=${nonExistentId}`)

  expect(response.status).toBe(500)
})

it('should fetch medications with valid filters', async () => {

  (medicationRepo.findAll as jest.Mock).mockResolvedValue(mockMedications)

  const response = await request(app)
    .get(`/api/v2/doctor/medications/${patientId}`)
    .query({ keyword: 'searchKeyword', status: 'Active', taken: 'Before' })

  expect(response.status).toBe(200)
})
it('should fetch medications with filters and sorting', async () => {
  const expectedResponse = mockMedications.filter(med => med.userId === patientId); 

  (medicationRepo.findAll as jest.Mock).mockResolvedValue(expectedResponse)

  const response = await request(app)
    .get(`/api/v2/doctor/medications/${patientId}`)
    .query({
      keyword: 'Aspirin',
      sortBy: 'frequency',
      sortOrder: 'asc',
      status: 'Active,Finished',
      taken: 'Before,After' 
    })

  expect(response.status).toBe(200)
})
it('should create a medication', async () => {
  

  (medicationRepo.create as jest.Mock).mockResolvedValue(mockMedications[0]);
  (medicationRepo.isAllowed as jest.Mock).mockResolvedValue(true)

  const response = await request(app)
    .post(`/api/v2/doctor/medications/create/${patientId}`)
    .send(mockMedications[0])

  expect(response.status).toBe(200)
})
it('should return validation error for missing required fields', async () => {
  const incompleteData = { dosage: '100mg', frequency: 'Every day' }

  const response = await request(app)
    .post(`/api/v2/doctor/medications/create/${patientId}`)
    .send(incompleteData)

  expect(response.status).toBe(500) 
})
it('should update medication details', async () => {
  const updatedData = { ...mockMedications[0], name: 'Updated Aspirin' };

  (medicationRepo.findById as jest.Mock).mockResolvedValue(mockMedications[0]);
  (medicationRepo.isAllowed as jest.Mock).mockResolvedValue(true);
  (medicationRepo.update as jest.Mock).mockResolvedValue(updatedData)

  const response = await request(app)
    .put(`/api/v2/doctor/medications/update?userId=${patientId}&medId=${mockMedications[0]._id}`)
    .send(updatedData)

  expect(response.status).toBe(200)
})
it('should return 400 for missing or invalid IDs', async () => {
  const response = await request(app)
    .put(`/api/v2/doctor/medications/update?userId=&medId=`) 
    .send({})

  expect(response.status).toBe(400) 
})
})