import request from 'supertest'
import { Types } from 'mongoose'
import { isAuthorized } from '../../../../../src/middlewares/user/authorization'
import app from '../../../../setup'
import medicationRepo from '../../../../../src/v1/user/repository/medicationRepo'


jest.mock('../../../../../src/middlewares/loggingMiddleware/logMiddleware', () => ({
  loggerMiddleware: jest.fn(),
}))

jest.mock('../../../../../src/helpers/createContentAction', () => ({
  createContentAction: jest.fn(),
}))
 
describe('Admin medication CRUD Operations', () => {
    const medId = new Types.ObjectId().toHexString()
    const mockUser = {
      _id: new Types.ObjectId().toHexString(),
    }
    const mockReq = {
    user: mockUser,
    body: {
        userId: mockUser._id,
        name:"Name",
        type:"Pills",
        mealTime: "Before Meal",
        startDate:"2023-02-01T14:56:59.301Z",
        time: "2023-01-22T14:56:59.301Z",
        frequency: "Every year",
        reminder: "10 mins before"
    }
    }

    beforeEach(() => {
      (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
        req.user = { _id: mockUser._id }
        next()
      })
    })

  
  it('should create a new medication', async () => {

    (medicationRepo.create as jest.Mock).mockResolvedValueOnce({
      _id: medId,
      userId: mockUser._id,
      name: mockReq.body.name,
      type: mockReq.body.type,
      mealTime: mockReq.body.mealTime,
      startDate:mockReq.body.startDate,
      time: mockReq.body.time,
      frequency: mockReq.body.frequency,
      reminder: mockReq.body.reminder

    })
    const response = await request(app)
      .post('/api/v1/medication/create')
      .send({
        name: mockReq.body.name,
        type: mockReq.body.type,
        mealTime: mockReq.body.mealTime,
        startDate:mockReq.body.startDate,
        time: mockReq.body.time,
        frequency: mockReq.body.frequency,
        reminder: mockReq.body.reminder
      })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data:{  
        _id: medId,
        userId: mockUser._id,
        name: mockReq.body.name,
        type: mockReq.body.type,
        mealTime: mockReq.body.mealTime,
        startDate:mockReq.body.startDate,
        time: mockReq.body.time,
        frequency: mockReq.body.frequency,
        reminder: mockReq.body.reminder
      },
      message: 'Medication created successfully',
      statusCode: '200'
    })
  })
  
  it('should update a appointment', async () => {
    (medicationRepo.update as jest.Mock).mockResolvedValueOnce({
      _id: medId,
      name: "Updated name",
      type: "Injection",
      mealTime: "After Meal"
    })
    
    const response = await request(app)
      .put(`/api/v1/medication/test/${medId}`)
      .send({
        name: "Updated name",
        type: "Injection",
        mealTime: "After Meal"
      })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: {
        _id: medId,
        name: "Updated name",
        type: "Injection",
        mealTime: "After Meal"
      },
      message: 'Medication updated successfully',
      statusCode: '200'
    })
  })

  it('should get all medications', async () => {
    (medicationRepo.findAll as jest.Mock).mockResolvedValueOnce([
      {
        _id: medId,
      userId: mockUser._id,
      name: mockReq.body.name,
      type: mockReq.body.type,
      mealTime: mockReq.body.mealTime
      }
    ])
    const response = await request(app)
      .get('/api/v1/medications')
      .send()
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: [{
        userId: mockUser._id,
        headEvent: medId,
        notificationScheduled: false,
        name: mockReq.body.name,
        type: mockReq.body.type,
        mealTime: mockReq.body.mealTime
      }],
      message: 'Medications found',
      statusCode: '200'
    })
  })


  it('should delete a medication', async () => {
    // Mock the delete method of topicRepo
    (medicationRepo.deleteById as jest.Mock).mockResolvedValueOnce({
      _id: medId,
      userId: mockUser._id,
      name: mockReq.body.name,
      type: mockReq.body.type,
      mealTime: mockReq.body.mealTime
    })

    // Send a request to delete a topic
    const response = await request(app).delete(`/api/v1/medication/${medId}`)

    // Verify the response
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
        data: {
          _id: medId,
          userId: mockUser._id,
          name: mockReq.body.name,
          type: mockReq.body.type,
          mealTime: mockReq.body.mealTime
          },
      message: 'Medication deleted successfully',
      statusCode: '200'
    })
  })
})





 



 