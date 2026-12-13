import request from 'supertest'
import { Types } from 'mongoose'
import { isAuthorized } from '../../../../../src/middlewares/user/authorization'
import insightRepo from '../../../../../src/v1/user/repository/insightRepo'
import app from '../../../../setup'
import userRepo from '../../../../../src/v1/user/repository/userRepo'
import userInsightRepo from '../../../../../src/v1/user/repository/userInsightRepo'
import topicRepo from '../../../../../src/v1/user/repository/topicRepo'

jest.mock('../../../../../src/middlewares/loggingMiddleware/logMiddleware', () => ({
  loggerMiddleware: jest.fn(),
}))

jest.mock('../../../../../src/helpers/createContentAction', () => ({
  createContentAction: jest.fn(),
}))

describe('User Insight Routes', () => {
  const insightId = new Types.ObjectId().toHexString()
  const topicId = new Types.ObjectId().toHexString()
  const categoryId = new Types.ObjectId().toHexString()
  const reviewerId = new Types.ObjectId().toHexString()
  const mockUser = {
    _id: new Types.ObjectId().toHexString(),
    savedInsights: [new Types.ObjectId()],
  }
  const mockReq = { params: { id: topicId }, user: mockUser } as any

  beforeEach(() => {
    (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { _id: new Types.ObjectId().toHexString() }
      next()
    })
  })

  it('should get all insights', async () => {
    (insightRepo.findAll as jest.Mock).mockResolvedValueOnce([
      {
        _id: insightId,
        versions: [{ language: 'English', title: 'Insight 1', content: 'Content 1' }],
        topic: topicId,
        category: categoryId,
        archived: false,
        stage: 1,
        thumbnailImage: 'image_url1',
        reference: ['reference1'],
        reviewer: reviewerId,
        rank: 1,
        status: true,
        createdAt: '2024-02-29T07:52:21.934Z',
        updatedAt: '2024-02-29T07:52:21.934Z',
      },
    ])

    const response = await request(app).get('/api/v1/insight')

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: [
        {
          _id: insightId,
          versions: [{ language: 'English', title: 'Insight 1', content: 'Content 1' }],
          topic: topicId,
          category: categoryId,
          archived: false,
          stage: 1,
          thumbnailImage: 'image_url1',
          reference: ['reference1'],
          reviewer: reviewerId,
          rank: 1,
          status: true,
          createdAt: '2024-02-29T07:52:21.934Z',
          updatedAt: '2024-02-29T07:52:21.934Z',
        },
      ],
      message: 'insights found',
      statusCode: '200',
    })
  })

  it('should return the insight with the given id', async () => {
    (insightRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: insightId,
      versions: [{ language: 'English', title: 'Insight 1', content: 'Content 1' }],
      topic: topicId,
      category: categoryId,
      stage: 1,
      thumbnailImage: 'image_url1',
      reference: ['reference1'],
      reviewer: reviewerId,
      rank: 1,
      status: true,
      createdAt: '2024-02-29T07:52:21.934Z',
      updatedAt: '2024-02-29T07:52:21.934Z'
    });
  
    (userRepo.findPrivateProfileById as jest.Mock).mockResolvedValueOnce(mockUser);
  
    (userInsightRepo.findByInsight as jest.Mock).mockResolvedValueOnce(null)
  
    insightRepo.findRankedInsights = jest.fn().mockResolvedValueOnce([
      {
        _id: insightId,
        versions: [{ language: 'English', title: 'Mock Insight', content: 'Mock Content' }],
        topic: topicId,
        category: categoryId,
        stage: 1,
        thumbnailImage: 'mock_image_url',
        reference: ['mock_reference'],
        reviewer: reviewerId,
        rank: 1,
        status: true,
        createdAt: '2024-02-29T07:52:21.934Z',
        updatedAt: '2024-02-29T07:52:21.934Z'
      }
    ])
  
    const response = await request(app).get(`/api/v1/insight/${insightId}`).send(mockReq)
    expect(response.body).toEqual({
        statusCode: '200',
        message: 'Insight found',
        data: {
          insight: {
            _id: insightId,
            versions: [{ language: 'English', title: 'Insight 1', content: 'Content 1' }],
            topic: topicId,
            category: categoryId,
            stage: 1,
            thumbnailImage: 'image_url1',
            reference: ['reference1'],
            reviewer: reviewerId,
            rank: 1,
            status: true,
            createdAt: '2024-02-29T07:52:21.934Z',
            updatedAt: '2024-02-29T07:52:21.934Z'
          },
          isSaved: false,
          isRead: false,
          nextInsights: [{
            _id: insightId,
            category: categoryId,
            createdAt: '2024-02-29T07:52:21.934Z',
            isRead: false,
            rank: 1,
            reference: ['mock_reference'],
            reviewer: reviewerId,
            stage: 1,
            status: true,
            thumbnailImage: 'mock_image_url',
            topic: topicId,
            updatedAt: '2024-02-29T07:52:21.934Z',
            versions: [{ language: 'English', title: 'Mock Insight', content: 'Mock Content' }]
          }]
        }
      })
    })      
  

    it('should return the saved insights', async () => {
      (insightRepo.findAllWithSavedStatus as jest.Mock).mockResolvedValueOnce([
    {
      _id: insightId,
      versions: [{ language: 'English', title: 'Insight 1', content: 'Content 1' }],
      topic: topicId,
      category: categoryId,
      stage: 1,
      thumbnailImage: 'image_url1',
      reference: ['reference1'],
      reviewer: reviewerId,
      rank: 1,
      status: true,
      createdAt: '2024-02-29T07:52:21.934Z',
      updatedAt: '2024-02-29T07:52:21.934Z'
    }
  ]);

  (userRepo.findPrivateProfileById as jest.Mock).mockResolvedValueOnce(mockUser)

  const response = await request(app).get(`/api/v1/insight/saved`).send(mockReq)

  expect(response.status).toBe(200)
  expect(response.body).toEqual({
    statusCode: '200',
    message: 'Insights found',
    data: [
      {
        _id: insightId,
        versions: [{ language: 'English', title: 'Insight 1', content: 'Content 1' }],
        topic: topicId,
        category: categoryId,
        stage: 1,
        thumbnailImage: 'image_url1',
        reference: ['reference1'],
        reviewer: reviewerId,
        rank: 1,
        status: true,
        createdAt: '2024-02-29T07:52:21.934Z',
        updatedAt: '2024-02-29T07:52:21.934Z'
      }
    ]
  })
})


it('should return the stage insights', async () => {
  (userRepo.calculateWeekAndTrimester as jest.Mock).mockResolvedValueOnce({ trimester: 1 });

  (insightRepo.findRandomTodaysInsights as jest.Mock).mockResolvedValueOnce([
    {
      _id: insightId,
      versions: [{ language: 'English', title: 'Insight 1', content: 'Content 1' }],
      topic: topicId,
      category: categoryId,
      stage: 1,
      thumbnailImage: 'image_url1',
      reference: ['reference1'],
      reviewer: reviewerId,
      rank: 1,
      status: true,
      createdAt: '2024-02-29T07:52:21.934Z',
      updatedAt: '2024-02-29T07:52:21.934Z'
    }
  ]);

  (insightRepo.findAll as jest.Mock).mockResolvedValueOnce([{ count: 1 }])

  const response = await request(app).get(`/api/v1/insight/stage`).send(mockReq)

  expect(response.status).toBe(200)
  expect(response.body).toEqual({
    statusCode: '200',
    message: 'Insights found for the specified stage',
    data: [
      {
        _id: insightId,
        versions: [{ language: 'English', title: 'Insight 1', content: 'Content 1' }],
        topic: topicId,
        category: categoryId,
        stage: 1,
        thumbnailImage: 'image_url1',
        reference: ['reference1'],
        reviewer: reviewerId,
        rank: 1,
        status: true,
        createdAt: '2024-02-29T07:52:21.934Z',
        updatedAt: '2024-02-29T07:52:21.934Z'
      }
    ]
  })
})

it('should return the recent insights', async () => {

  (insightRepo.findByTopicAndRecent as jest.Mock).mockResolvedValueOnce([
    {
      _id: insightId,
      versions: [{ language: 'English', title: 'Insight 1', content: 'Content 1' }],
      topic: topicId,
      category: categoryId,
      stage: 1,
      thumbnailImage: 'image_url1',
      reference: ['reference1'],
      reviewer: reviewerId,
      rank: 1,
      status: true,
      createdAt: '2024-02-29T07:52:21.934Z',
      updatedAt: '2024-02-29T07:52:21.934Z'
    }
  ])


  const response = await request(app).get(`/api/v1/insight/bytopicandrecent/${topicId}/${5}`).send(mockReq)

  expect(response.status).toBe(200)
  expect(response.body).toEqual({
    statusCode: '200',
    message: 'Insights found for the specified topic and recent additions',
    data: [
      {
        _id: insightId,
        versions: [{ language: 'English', title: 'Insight 1', content: 'Content 1' }],
        topic: topicId,
        category: categoryId,
        stage: 1,
        thumbnailImage: 'image_url1',
        reference: ['reference1'],
        reviewer: reviewerId,
        rank: 1,
        status: true,
        createdAt: '2024-02-29T07:52:21.934Z',
        updatedAt: '2024-02-29T07:52:21.934Z'
      }
    ]
  })
})

it('should return the insights by topic', async () => {
  const mockInsights = [
    {
      _id: insightId
    },
  ]
  const mockProcessed = [
    {
      insightId: new Types.ObjectId(),
      isRead: true,
    },
  ]
  
  
  const mockTopic = {
    _id: topicId,
  };
  
  (insightRepo.findByTopic as jest.Mock).mockResolvedValueOnce(mockInsights);
  (userInsightRepo.findByTopicAndUser as jest.Mock).mockResolvedValueOnce(mockProcessed);
  (topicRepo.findById as jest.Mock).mockResolvedValueOnce(mockTopic)

  const response = await request(app).get(`/api/v1/insight/bytopic/${topicId}`)

  expect(response.status).toBe(200)
  expect(response.body).toEqual({
    statusCode: '200',
    message: 'Insights found for the specified topic',
    data: {
      topic: {
        _id: topicId,
        coveragePercentage: 0,
      },
      insights: [
        {
          _id: insightId,
          isRead: false,
        },
      ],
    },
  })
  
})

it('should handle failure when getting insight by id fails', async () => {
  (insightRepo.findById as jest.Mock).mockResolvedValueOnce(null)

  const response = await request(app).get(`/api/v1/insight/${insightId}`)

  expect(response.status).toBe(404)
  expect(response.body).toEqual({
    message: 'Insight not found',
    statusCode: '404'
  })
})

it('should handle failure when getting saved insights fails', async () => {
  (insightRepo.findAllWithSavedStatus as jest.Mock).mockResolvedValueOnce(null)

  const response = await request(app).get(`/api/v1/insight/saved`)
  expect(response.status).toBe(400)
  expect(response.body).toEqual({
    message: 'User could not be found',
    statusCode: '400'
  })
})

it('should handle failure when getting insights by topic fails', async () => {
  (insightRepo.findByTopic as jest.Mock).mockResolvedValueOnce(null)

  const response = await request(app).get(`/api/v1/insight/bytopic/${topicId}`)

  expect(response.status).toBe(404)
  expect(response.body).toEqual({
    message: 'No topics found',
    statusCode: '404'
  })
})
it('should handle invalid input when getting insight by id', async () => {
  const invalidId = 'invalid_id'

  const response = await request(app).get(`/api/v1/insight/${invalidId}`)

  expect(response.status).toBe(500)
  expect(response.body).toEqual({
    message: 'input must be a 24 character hex string, 12 byte Uint8Array, or an integer',
    statusCode: '500'
  })
})
it('should handle missing user when getting insight by id', async () => {
  const mockReq = { params: { id: insightId } } as any

  const response = await request(app).get(`/api/v1/insight/${insightId}`).send(mockReq)

  expect(response.status).toBe(404)
  expect(response.body).toEqual({
    message: 'Insight not found',
    statusCode: '404'
  })
})
it('should handle invalid input when getting saved insights', async () => {
  const mockReq = { user: mockUser } as any

  const response = await request(app).get(`/api/v1/insight/saved`).send(mockReq)

  expect(response.status).toBe(400)
  expect(response.body).toEqual({
    message: 'User could not be found',
    statusCode: '400'
  })
})
})