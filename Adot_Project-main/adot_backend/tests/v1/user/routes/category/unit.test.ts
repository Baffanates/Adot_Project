import request from 'supertest'
import { Types } from 'mongoose'
import { isAuthorized } from '../../../../../src/middlewares/user/authorization'
import categoryRepo from '../../../../../src/v1/user/repository/categoryRepo'
import app from '../../../../setup'


describe('Category Routes', () => {
  const categoryId = new Types.ObjectId().toHexString()
  const nonExistentCategoryId = new Types.ObjectId().toHexString()
  
  const languageVersion = {
    language: 'English',
    title: 'category Title',
    description: 'category Description'
  }
  beforeEach(() => {
    (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { role: 'User' } 
      next()
    })
  })


  it('should perform a fuzzy search for categories', async () => {
    (categoryRepo.fuzzySearchCategories as jest.Mock).mockResolvedValueOnce([
      {
        _id: categoryId,
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        rank: 100,
        archived: false
      }
    ])

    const response = await request(app)
      .get('/api/v1/category/search')
      .query({ query: 'search_query' })
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: [
        {
          _id: categoryId,
          thumbnailImage: 'image_url',
          versions: [languageVersion],
          rank: 100,
          archived: false
        }
      ],
      message: 'Category found',
      statusCode: '200'
    })
  })  

  it('should fail the fuzzy search for categories', async () => {
    (categoryRepo.fuzzySearchCategories as jest.Mock).mockResolvedValueOnce([])
  
    const response = await request(app)
      .get('/api/v1/category/search')
      .query({ query: 'search_query' })
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Category found',
      data: []
    })
  })
  
  it('should get a category by ID', async () => {
    (categoryRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: categoryId,
      thumbnailImage: 'image_url',
      versions: [languageVersion],
      rank: 100,
      archived: false,
    })

    const response = await request(app).get(`/api/v1/category/${categoryId}`)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: {
        _id: categoryId,
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        rank: 100,
        archived: false,
      },
      message: 'Category found',
      statusCode: '200',
    })
  })

  it('should return 404 when category is not found', async () => {
    (categoryRepo.findById as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app).get(`/api/v1/category/${nonExistentCategoryId}`)

    expect(response.status).toBe(404)
    expect(response.body).toEqual({
      message: 'Category not found',
      statusCode: '404',
    })
  })
})
