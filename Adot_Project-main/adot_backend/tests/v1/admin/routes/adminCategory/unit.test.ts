import request from 'supertest'
import { isDashboardUser } from '../../../../../src/middlewares/dashboard/authorization'  
import categoryRepo from '../../../../../src/v1/admin/repository/adminCategoryRepo'
import app from "../../../../setup"
import adminCategoryRepo from '../../../../../src/v1/admin/repository/adminCategoryRepo'


describe('Admin Category CRUD Operations', () => {
  const categoryId = '605a8fb7b292f215a4cf8b72'
  beforeEach(() => {
    (isDashboardUser as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { role: 'Admin' } 
      next()
    })
  })

  it('should create a new category', async () => {
    (categoryRepo.create as jest.Mock).mockResolvedValueOnce({
      _id: categoryId,
      versions: [{ language: 'English', title: 'Category Title', desc: 'Category Description' }],
      rank: 1
    })

    const response = await request(app)
      .post('/api/v1/admin/categories/create')
      .send({
        versions: [{ language: 'English', title: 'Category Title', desc: 'Category Description' }],
        rank: 1
      })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: {
        _id: categoryId,
        versions: [{ language: 'English', title: 'Category Title', desc: 'Category Description' }],
        rank: 1
      },
      message: 'Category created successfully',
      statusCode: '200'
    })
  })

  it('should update a category', async () => {
    (categoryRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: categoryId,
      versions: [{ language: 'English', title: 'Category Title', desc: 'Category Description' }],
      rank: 1
    });
  
    (categoryRepo.update as jest.Mock).mockResolvedValueOnce({
      _id: categoryId,
      versions: [{ language: 'English', title: 'Updated Category Title', desc: 'Updated Category Description' }],
      rank: 1
    });
  
    (categoryRepo.findAllActiveCategories as jest.Mock).mockResolvedValue([
      { _id: '1', rank: 1 },
      { _id: '2', rank: 2 },
    ])
  
    const response = await request(app)
      .put(`/api/v1/admin/categories/${categoryId}`)
      .send({
        versions: [{ language: 'English', title: 'Updated Category Title', desc: 'Updated Category Description' }],
        rank: 1
      })
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: {
        _id: categoryId,
        versions: [{ language: 'English', title: 'Updated Category Title', desc: 'Updated Category Description' }],
        rank: 1
      },
      message: 'Category updated successfully',
      statusCode: '200'
    })
  })
  
  it('should get active categories sorted by rank', async () => {
    (categoryRepo.findActiveCategoriesSortedByRank as jest.Mock).mockResolvedValueOnce([
      { _id: 'categoryId', rank: 1 },
      { _id: 'categoryId2', rank: 2 },
    ])

    const response = await request(app).get('/api/v1/admin/categories/active/by-rank')

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Categories sorted by rank')
    expect(response.body.data).toEqual([
      { _id: 'categoryId', rank: 1 },
      { _id: 'categoryId2', rank: 2 },
    ])
  })

  it('should get active categories sorted by title', async () => {
    (categoryRepo.findActiveCategoriesSortedByAlphabet as jest.Mock).mockResolvedValueOnce([
      { _id: 'categoryId', versions: [{ language: 'English', title: 'Category A' }] },
      { _id: 'categoryId2', versions: [{ language: 'English', title: 'Category B' }] },
    ])

    const response = await request(app).get('/api/v1/admin/categories/active/by-title')

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Categories sorted by title')
    expect(response.body.data).toEqual([
      { _id: 'categoryId', versions: [{ language: 'English', title: 'Category A' }] },
      { _id: 'categoryId2', versions: [{ language: 'English', title: 'Category B' }] },
    ])
  })

  it('should get active categories sorted by time', async () => {
    (categoryRepo.findActiveCategoriesSortedByTime as jest.Mock).mockResolvedValueOnce([
      { _id: 'categoryId', updatedAt: '2022-01-01T00:00:00.000Z' },
      { _id: 'categoryId2', updatedAt: '2022-01-02T00:00:00.000Z' },
    ])
    const response = await request(app).get('/api/v1/admin/categories/active/by-date')
  
    const responseData = response.body.data
  
    const receivedData = responseData ? responseData.map((item: any) => ({
      ...item,
      updatedAt: new Date(item.updatedAt),
    })) : []
  
    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Categories sorted by date')
    expect(receivedData).toEqual([
      { _id: 'categoryId', updatedAt: new Date('2022-01-01') },
      { _id: 'categoryId2', updatedAt: new Date('2022-01-02') },
    ])
  })
 

  it('should archive a category', async () => {
    (categoryRepo.archiveCategory as jest.Mock).mockResolvedValueOnce({
      _id: categoryId,
      thumbnailImage: 'image_url',
      archived: true
    });
    (adminCategoryRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: categoryId,
      archived: false,
      updatedAt: new Date().toISOString(),
    })

    const response = await request(app)
      .put(`/api/v1/admin/archiveCategory/${categoryId}`)
      .send()

      expect(response.status).toBe(200)
      expect(response.body).toEqual({
        message: 'Category and related topics and insights archived successfully',
        statusCode: '200'
      })
  })

  it('should unarchive a topic', async () => {
    (categoryRepo.unarchiveCategory as jest.Mock).mockResolvedValueOnce({
      _id: categoryId,
      thumbnailImage: 'image_url',
      archived: false
    });
    (adminCategoryRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: categoryId,
      archived: false,
      updatedAt: new Date().toISOString(),
    })

    const response = await request(app)
      .put(`/api/v1/admin/unarchiveCategory/${categoryId}`)
      .send()

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      message: 'Category and related topics and insights unarchived successfully',
      statusCode: '200'
    })
  })
  it('should get archived categories sorted by time', async () => {
    (categoryRepo.findArchivedCategoriesSortedByTime as jest.Mock).mockResolvedValueOnce([
      { _id: 'categoryId', updatedAt: '2022-01-01T00:00:00.000Z' },
      { _id: 'categoryId2', updatedAt: '2022-01-02T00:00:00.000Z' },
    ])
  
    const response = await request(app).get('/api/v1/admin/categories/archived/by-date')
  
    const responseData = response.body.data
  
    const receivedData = responseData ? responseData.map((item: any) => ({
      ...item,
      updatedAt: new Date(item.updatedAt),
    })) : []
  
    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Categories sorted by date')
    expect(receivedData).toEqual([
      { _id: 'categoryId', updatedAt: new Date('2022-01-01') },
      { _id: 'categoryId2', updatedAt: new Date('2022-01-02') },
    ])
  
    expect(categoryRepo.findArchivedCategoriesSortedByTime).toHaveBeenCalled()
  })

  it('should get archived categories sorted by title', async () => {
    (categoryRepo.findArchivedCategoriesSortedByAlphabet as jest.Mock).mockResolvedValueOnce([
      { _id: 'categoryId', versions: [{ title: 'Category A' }] },
      { _id: 'categoryId2', versions: [{ title: 'Category B' }] },
    ])
  
    const response = await request(app).get('/api/v1/admin/categories/archived/by-title')
  
    const responseData = response.body.data
  
    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Categories sorted by title')
  
    expect(responseData).toEqual([
      { _id: 'categoryId', versions: [{ title: 'Category A' }] },
      { _id: 'categoryId2', versions: [{ title: 'Category B' }] },
    ])
  
    expect(categoryRepo.findArchivedCategoriesSortedByAlphabet).toHaveBeenCalled()
  })
  
  it('should get archived categories sorted by rank', async () => {
    (categoryRepo.findArchivedCategoriesSortedByRank as jest.Mock).mockResolvedValueOnce([
      { _id: 'categoryId', rank: 1 },
      { _id: 'categoryId2', rank: 2 },
    ])
  
    const response = await request(app).get('/api/v1/admin/categories/archived/by-rank')
  
    const responseData = response.body.data
  
    expect(response.status).toBe(200)
  
    expect(responseData).toEqual([
      { _id: 'categoryId', rank: 1 },
      { _id: 'categoryId2', rank: 2 },
    ])
  
    expect(categoryRepo.findArchivedCategoriesSortedByRank).toHaveBeenCalled()
  })
  
})
