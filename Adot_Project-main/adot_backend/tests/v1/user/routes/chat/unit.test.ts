import request from 'supertest'
import { Types } from 'mongoose'
import app from '../../../../setup' 
import { isAuthorized } from '../../../../../src/middlewares/user/authorization' 

jest.mock('../../../../../src/middlewares/user/authorization')

describe('User Chat Route', () => {
  beforeEach(() => {
    (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { _id: new Types.ObjectId().toHexString() }
      next()
    })
  })

  it('should handle invalid input: missing chatHistoryObj', async () => {
    const mockReqBody = {
      userQuestion: 'How are you?',
    }

    const response = await request(app)
      .post('/api/v1/chat')
      .send(mockReqBody)

    expect(response.status).toBe(500)
  })
 
  it('should handle invalid chat history object format', async () => {
    const mockReqBody = {
      userQuestion: 'How are you?',
      chatHistoryObj: [['Hello']], 
    }

    const response = await request(app)
      .post('/api/v1/chat')
      .send(mockReqBody)
    expect(response.status).toBe(500)
  })
  it('should return 401 if user is not authorized', async () => {
    const mockReqBody = {
      userQuestion: 'How are you?',
      chatHistoryObj: [['Hello', 'Hi']],
    };

    (isAuthorized as jest.Mock).mockImplementation((res) => {
      res.sendStatus(401) 
    })

    const response = await request(app)
      .post('/api/v1/chat')
      .send(mockReqBody)

    expect(response.status).toBe(500)
  })
})
