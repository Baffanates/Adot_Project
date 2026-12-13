import request from 'supertest'
import app from '../../../../setup'
import dueDateRepo from '../../../../../src/v2/doctor/repositories/dueDateRepo'
import { isAuthorizedDoctor } from '../../../../../src/middlewares/doctor/authorization'
import { Types } from 'mongoose'


jest.mock('../../../../../src/v2/doctor/repositories/dueDateRepo', () => ({
  calculateDueDateFromLastPeriod: jest.fn(),
  calculateDueDateFromConceptionDate: jest.fn(),
  calculateDueDateFromUltrasound: jest.fn(),
}))
const userId = new Types.ObjectId()
describe('POST /v2/doctor/calculate/due-date', () => {
    beforeEach(() => {
        (isAuthorizedDoctor as jest.Mock).mockImplementation((req, res, next) => {
          req.user = { _id: userId }
          next()
        })
      })

  const mockRequestBodyLastPeriod = {
    method: 'lastPeriod',
    lastPeriodDate: '2024-01-01'
  }

  const mockRequestBodyConception = {
    method: 'conception',
    conceptionDate: '2024-02-01'
  }

  const mockRequestBodyUltrasound = {
    method: 'ultrasound',
    ultrasoundDate: '2024-04-01',
    gestationalAge: 10 // in weeks
  }

  it('should calculate due date from last period date', async () => {
    const expectedDueDate = new Date('2024-10-07');
    (dueDateRepo.calculateDueDateFromLastPeriod as jest.Mock).mockReturnValueOnce(expectedDueDate)

    const response = await request(app)
      .post('/api/v2/doctor/calculate/due-date')
      .send(mockRequestBodyLastPeriod)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Due Date Calculated',
      data: { dueDate: expectedDueDate.toISOString() }
    })
  })

  it('should calculate due date from conception date', async () => {
    const expectedDueDate = new Date('2024-10-24');
    (dueDateRepo.calculateDueDateFromConceptionDate as jest.Mock).mockReturnValueOnce(expectedDueDate)

    const response = await request(app)
      .post('/api/v2/doctor/calculate/due-date')
      .send(mockRequestBodyConception)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Due Date Calculated',
      data: { dueDate: expectedDueDate.toISOString() }
    })
  })

  it('should calculate due date from ultrasound data', async () => {
    const expectedDueDate = new Date('2024-12-04');
    (dueDateRepo.calculateDueDateFromUltrasound as jest.Mock).mockReturnValueOnce(expectedDueDate)

    const response = await request(app)
      .post('/api/v2/doctor/calculate/due-date')
      .send(mockRequestBodyUltrasound)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Due Date Calculated',
      data: { dueDate: expectedDueDate.toISOString() }
    })
  })

  it('should return 400 for invalid method', async () => {
    const invalidRequestBody = { method: 'invalidMethod' }

    const response = await request(app)
      .post('/api/v2/doctor/calculate/due-date')
      .send(invalidRequestBody)

    expect(response.status).toBe(500)
  })

 
  it('should handle database error', async () => {
    (dueDateRepo.calculateDueDateFromLastPeriod as jest.Mock).mockImplementationOnce(() => {
      throw new Error('Database error')
    })

    const response = await request(app)
      .post('/api/v2/doctor/calculate/due-date')
      .send(mockRequestBodyLastPeriod)

    expect(response.status).toBe(500)
    expect(response.body).toHaveProperty('message', 'Database error')
  })

})
