import request from 'supertest'
import app from '../../../../setup' 
import { isAuthorized } from '../../../../../src/middlewares/user/authorization'
import { Types } from 'mongoose'
import dangerRepo from '../../../../../src/v1/user/repository/dangerRepo'

describe('Danger Routes', () => {
    beforeEach(() => {
        (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
          req.user = { _id: new Types.ObjectId().toHexString() }
          next()
        })
      })
    

  it('should create a danger sign', async () => {
    const mockCreatedDanger = { _id: 'mockId', questions: [], userId: 'mockUserId' };
    (dangerRepo.create as jest.Mock).mockResolvedValueOnce(mockCreatedDanger)

    const response = await request(app)
      .post('/api/v1/danger/create')
      .send({ questions: [{ question: 'Sample question', answer: 'Sample answer' }] })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Danger created successfully')
    expect(response.body.data).toEqual(mockCreatedDanger)
  })

  it('should get all dangers for the user', async () => {
    const mockDangers = [
      { _id: 'mockId1', questions: [], userId: 'mockUserId' },
      { _id: 'mockId2', questions: [], userId: 'mockUserId' },
    ];
    (dangerRepo.findAllByUser as jest.Mock).mockResolvedValueOnce(mockDangers)

    const response = await request(app)
      .get('/api/v1/dangers')

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Dangers found')
    expect(response.body.data).toEqual(mockDangers)
  })
})
