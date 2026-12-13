import request from 'supertest'
import { isAuthorized } from '../../../../../src/middlewares/user/authorization'
import topicRepo from '../../../../../src/v1/user/repository/topicRepo'
import app from '../../../../setup'
import { Types } from 'mongoose'

jest.mock('../../../../../src/helpers/createContentAction', () => ({
  createContentAction: jest.fn(),
}))

describe('Topic Routes', () => {
  const topicId = new Types.ObjectId().toHexString()
  const categoryId = new Types.ObjectId().toHexString()
  const mockUser = { _id: new Types.ObjectId().toHexString() }
  const mockReq = { params: { id: topicId }, user: mockUser } as any
  const nonExistentCategoryId = new Types.ObjectId().toHexString()
  
  const languageVersion = {
    language: 'English',
    title: 'Topic Title',
    description: 'Topic Description'
  }

  beforeEach(() => {
    (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { role: 'User' } 
      next()
    })
  })


  it('should perform a fuzzy search for topics', async () => {
    // Mock the fuzzySearchTopics method of topicRepo
    (topicRepo.fuzzySearchTopics as jest.Mock).mockResolvedValueOnce([
      {
        _id: topicId,
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        category: categoryId,
        rank: 100,
        archived: false
      }
    ])

    const response = await request(app)
      .get('/api/v1/topic/search')
      .query({ query: 'search_query' })
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: [
        {
          _id: topicId,
          thumbnailImage: 'image_url',
          versions: [languageVersion],
          category: categoryId,
          rank: 100,
          archived: false
        }
      ],
      message: 'Topic found',
      statusCode: '200'
    })
  })

  it('should get all topics', async () => {
    // Mock the getAllTopics method of topicRepo
    (topicRepo.findAll as jest.Mock).mockResolvedValueOnce([
      {
        _id: topicId,
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        category: categoryId,
        rank: 100,
        archived: false
      }
    ])
  
    const response = await request(app).get('/api/v1/topic')
  
    expect(response.status).toBe(200)
    expect(response.body.data).toEqual([
      {
        _id: topicId,
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        category: categoryId,
        rank: 100,
        archived: false
      }
    ])
  })
  


it('should get topics by category', async () => {
    // Mock the getTopicsByCategory method of topicRepo
    (topicRepo.findByCategoryId as jest.Mock).mockResolvedValueOnce([
      {
        _id: topicId,
        thumbnailImage: 'image_url',
        versions: [{ language: 'English', title: 'Topic Title', description: 'Topic Description' }],
        category: categoryId,
        rank: 100,
        archived: false
      }
    ])
  
    const response = await request(app).get(`/api/v1/topic/category/${categoryId}`)
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: [
        {
          _id: topicId,
          thumbnailImage: 'image_url',
          versions: [{ language: 'English', title: 'Topic Title', description: 'Topic Description' }],
          category: categoryId,
          rank: 100,
          archived: false
        }
      ],
      message: 'Topics found for the category',
      statusCode: '200'
    })
  })
it('should get a topic by ID', async () => {
  (topicRepo.findById as jest.Mock).mockResolvedValueOnce({
    _id: topicId,
    thumbnailImage: 'image_url',
    versions: [{ language: 'English', title: 'Topic Title', description: 'Topic Description' }],
    category: categoryId,
    rank: 100,
    archived: false
  })

  const response = await request(app).get(`/api/v1/topic/${topicId}`).send(mockReq)

  expect(response.status).toBe(200)
  expect(response.body).toEqual({
    data: {
      _id: topicId,
      thumbnailImage: 'image_url',
      versions: [{ language: 'English', title: 'Topic Title', description: 'Topic Description' }],
      category: categoryId,
      rank: 100,
      archived: false
    },
    message: 'Topic found',
    statusCode: '200',
  })

  
})

it('should return 404 when topic is not found', async () => {
  (topicRepo.findById as jest.Mock).mockResolvedValueOnce(null)

  const response = await request(app).get(`/api/v1/topic/${nonExistentCategoryId}`).send(mockReq)

  expect(response.status).toBe(404)
  expect(response.body).toEqual({
    message: 'No topics found',
    statusCode: '404',
  })
})
it('should return 404 when getting all topics', async () => {
  (topicRepo.findAll as jest.Mock).mockResolvedValueOnce([])

  const response = await request(app).get('/api/v1/topic')

  expect(response.status).toBe(404)
})
it('should return 404 when getting topics by non-existent category', async () => {
  (topicRepo.findByCategoryId as jest.Mock).mockResolvedValueOnce([])

  const response = await request(app).get(`/api/v1/topic/category/${nonExistentCategoryId}`)

  expect(response.status).toBe(404)
})
it('should return 404 when getting a non-existent topic by ID', async () => {
  (topicRepo.findById as jest.Mock).mockResolvedValueOnce(null)

  const response = await request(app).get(`/api/v1/topic/${nonExistentCategoryId}`).send(mockReq)

  expect(response.status).toBe(404)
})
it('should return 400 when performing a fuzzy search without query parameter', async () => {
  const response = await request(app).get('/api/v1/topic/search')

  expect(response.status).toBe(400)
})
it('should return 500 when an internal server error occurs during fuzzy search', async () => {
  (topicRepo.fuzzySearchTopics as jest.Mock).mockRejectedValueOnce(new Error('Internal Server Error'))

  const response = await request(app)
    .get('/api/v1/topic/search')
    .query({ query: 'search_query' })

  expect(response.status).toBe(500)
})
})