import request from 'supertest'
import { Types } from 'mongoose'
import { isAuthorized } from '../../../../../src/middlewares/user/authorization'
import app from '../../../../setup'
import appointmentRepository from '../../../../../src/v1/user/repository/appointmentRepository'


jest.mock('../../../../../src/middlewares/loggingMiddleware/logMiddleware', () => ({
  loggerMiddleware: jest.fn(),
}))

jest.mock('../../../../../src/helpers/createContentAction', () => ({
  createContentAction: jest.fn(),
}))
 
describe('Admin appointment CRUD Operations', () => {
    const appId = new Types.ObjectId().toHexString()
    const mockUser = {
      _id: new Types.ObjectId().toHexString(),
    }
    const mockReq = {
    user: mockUser,
    body: {
        userId: mockUser._id,
        title:"Recurrence Testing Appointment with no recurrings",
        description: "Recurrence Testing Appointment with no recurrings",
        date:"2023-02-01T14:56:59.301Z",
        time: "2023-01-22T14:56:59.301Z",
        frequency: "Every year",
        reminder: "10 mins before"
    }
    }

  beforeEach(() => {
    (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { _id: new Types.ObjectId().toHexString() }
      next()
    })
  })

  
  it('should create a new appointment', async () => {
    // Mock the create method of appointmentRepository
    (appointmentRepository.create as jest.Mock).mockResolvedValueOnce({
      _id: appId,
      userId: mockUser._id,
      title: mockReq.body.title,
      description: mockReq.body.description,
      date: mockReq.body.date,
      time: mockReq.body.time,
      frequency: mockReq.body.frequency,
      reminder: mockReq.body.reminder
    })

    const response = await request(app)
      .post('/api/v1/appointment/create')
      .send({
        title: mockReq.body.title,
        description: mockReq.body.description,
        date: mockReq.body.date,
        time: mockReq.body.time,
        frequency: mockReq.body.frequency,
        reminder: mockReq.body.reminder
      })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data:{  _id: appId,
        userId: mockUser._id,
        title: mockReq.body.title,
        description: mockReq.body.description,
        date: mockReq.body.date,
        time: mockReq.body.time,
        frequency: mockReq.body.frequency,
        reminder: mockReq.body.reminder},
      message: 'Appointment created successfully',
      statusCode: '200'
    })
  })
  it('should update a appointment', async () => {
    (appointmentRepository.update as jest.Mock).mockResolvedValueOnce({
      _id: appId,
      title: "updated title",
      description:  "updated description"
    })
    
    const response = await request(app)
      .put(`/api/v1/appointment/test/${appId}`)
      .send({
        title: "updated title",
        description:  "updated description"
      })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: {
        _id: appId,
        title: "updated title",
        description:  "updated description"
      },
      message: 'Appointment updated successfully',
      statusCode: '200'
    })
  })

  it('should get all appointments', async () => {
    (appointmentRepository.findAll as jest.Mock).mockResolvedValueOnce([
      {
        _id: appId,
        userId: mockUser._id,
        title: "title",
        description: "description",
        date: "13-03-2024"
      }
    ])
    const response = await request(app)
      .get('/api/v1/appointments')
      .send()
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: [{
        headEvent: appId,
        userId: mockUser._id,
        title: "title",
        description: "description",
        date: "13-03-2024",
      }],
      message: 'Appointments found',
      statusCode: '200'
    })
  })


  it('should delete a appointment', async () => {
    (appointmentRepository.deleteById as jest.Mock).mockResolvedValueOnce({
      _id: appId,
      title: "title",
      description:  "description"
    })

    // Send a request to delete a topic
    const response = await request(app).delete(`/api/v1/appointment/${appId}`)

    // Verify the response
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
        data: {
             _id: appId,
             description: "description",
             title: "title",
          },
      message: 'Appointment deleted successfully',
      statusCode: '200'
    })
  })
})



 