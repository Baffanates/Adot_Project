import request from 'supertest'
import { Types } from 'mongoose'
import { isDashboardUser } from '../../../../../src/middlewares/dashboard/authorization'
import topicRepo from '../../../../../src/v1/admin/repository/adminTopicRepo'
import app from '../../../../setup'


describe('Admin Topic CRUD Operations', () => {
  const topicId = new Types.ObjectId().toHexString()
  const categoryId = new Types.ObjectId().toHexString()
  const languageVersion = {
    language: 'English',
    title: 'Topic Title',
    description: 'Topic Description'
  }
  beforeEach(() => {
    (isDashboardUser as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { role: 'Admin' } 
      next()
    })
  })

  
  it('should create a new topic', async () => {
    (topicRepo.create as jest.Mock).mockResolvedValueOnce({
      _id: topicId,
      thumbnailImage: 'image_url',
      versions: [languageVersion],
      category: categoryId,
      rank: 100,
      archived: false
    })

    const response = await request(app)
      .post('/api/v1/admin/topics/create')
      .send({
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        category: categoryId,
        rank: 100
      })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: {
        _id: topicId,
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        category: categoryId,
        rank: 100,
        archived: false
      },
      message: 'Topic created successfully',
      statusCode: '200'
    })
  })
  
  it('should get all topics', async () => {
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

    const response = await request(app)
      .get('/api/v1/admin/topics')
      .send()
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: [{
        _id: topicId,
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        category: categoryId,
        rank: 100,
        archived: false
      }],
      message: 'Topics found',
      statusCode: '200'
    })
  })

  it('should update a topic', async () => {
    (topicRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: topicId,
      thumbnailImage: 'original_image_url',
      versions: [languageVersion],
      category: categoryId,
      rank: 50,
      archived: false,
    });
  
    (topicRepo.update as jest.Mock).mockResolvedValueOnce({
      _id: topicId,
      thumbnailImage: 'updated_image_url',
      versions: [{ ...languageVersion, title: 'Updated Topic Title' }],
      category: categoryId,
      rank: 100,
      archived: false,
    });
    (topicRepo.findAllActiveCategories as jest.Mock).mockResolvedValue([
      { _id: '1', rank: 1 },
      { _id: '2', rank: 2 },
    ])

    const response = await request(app)
      .put(`/api/v1/admin/topics/${topicId}`)
      .send({
        thumbnailImage: 'updated_image_url',
        versions: [{ ...languageVersion, title: 'Updated Topic Title' }],
        category: categoryId,
        rank: 100,
      })
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: {
        _id: topicId,
        thumbnailImage: 'updated_image_url',
        versions: [{ ...languageVersion, title: 'Updated Topic Title' }],
        category: categoryId,
        rank: 100,
        archived: false,
      },
      message: 'Topic updated successfully',
      statusCode: '200',
    })
  })
  


  it('should get all topics with insights', async () => {
    (topicRepo.findAllTopicswithInsights as jest.Mock).mockResolvedValueOnce([
      {
        _id: topicId,
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        category: categoryId,
        rank: 100,
        archived: false,
        insights: [{ title: 'Insight 1' }, { title: 'Insight 2' }]
      }
    ])

    const response = await request(app)
      .get('/api/v1/admin/topicswithInsight')
      .send()
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: [
        {
          _id: topicId,
          thumbnailImage: 'image_url',
          versions: [languageVersion],
          category: categoryId,
          rank: 100,
          archived: false,
          insights: [{ title: 'Insight 1' }, { title: 'Insight 2' }]
        }
      ],
      message: 'Topics found',
      statusCode: '200'
    })
  })


  it('should perform a fuzzy search for topics', async () => {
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
      .get('/api/v1/admin/topics/search')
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

  it('should get topics by category', async () => {
    // Mock the findByCategoryId method of topicRepo
    (topicRepo.findByCategoryId as jest.Mock).mockResolvedValueOnce([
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
      .get(`/api/v1/admin/topics/categories/${categoryId}`)
      .send()

    expect(response.status).toBe(200)
    expect(response.body.data).toEqual([
      {
        _id: topicId,
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        category: categoryId,
        rank: 100,
        archived: false
      },
    ])
  })


  it('should delete a topic', async () => {
    (topicRepo.deleteById as jest.Mock).mockResolvedValueOnce({
      _id: topicId,
      thumbnailImage: 'image_url',
      versions: [languageVersion],
      category: categoryId,
      rank: 100,
      archived: false
    })

    const response = await request(app).delete(`/api/v1/admin/topics/${topicId}`)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      message: 'Topic deleted successfully!',
      statusCode: '200'
    })
  })

  it('should archive a topic', async () => {
    (topicRepo.archiveTopic as jest.Mock).mockResolvedValueOnce({
      _id: topicId,
      thumbnailImage: 'image_url',
      versions: [languageVersion],
      category: categoryId,
      rank: 100,
      archived: true
    });

    (topicRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: topicId,
      thumbnailImage: 'image_url',
      versions: [languageVersion],
      category: categoryId,
      rank: 100,
      archived: true
    });

    (topicRepo.findAllActiveCategories as jest.Mock).mockResolvedValue([
      { _id: '1', rank: 1 },
      { _id: '2', rank: 2 },
    ])

    const response = await request(app)
      .put(`/api/v1/admin/archiveTopic/${topicId}`)
      .send()

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      message: 'Topic and related insights archived successfully',
      statusCode: '200'
    })
  })
  it('should unarchive a topic', async () => {
    (topicRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: topicId,
      thumbnailImage: 'image_url',
      versions: [languageVersion],
      category: categoryId,
      rank: 50,
      archived: true,
    });
  
    (topicRepo.findAllActiveCategories as jest.Mock).mockResolvedValue([
      { _id: '1', rank: 1 },
      { _id: '2', rank: 2 },
    ]);
  
    (topicRepo.unarchiveTopic as jest.Mock).mockResolvedValueOnce({
      _id: topicId,
      thumbnailImage: 'image_url',
      versions: [languageVersion],
      category: categoryId,
      rank: 50,
      archived: false,
    })
  
    const response = await request(app)
      .put(`/api/v1/admin/unarchiveTopic/${topicId}`)
      .send()
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      message: 'Topic and related insights unarchived successfully',
      statusCode: '200'
    })
  })
  

  it('should get sorted topics', async () => {
    (topicRepo.findTopics as jest.Mock).mockResolvedValueOnce([
      {
        _id: topicId,
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        archived: false
      }
    ])

    const response = await request(app)
      .get('/api/v1/admin/sorted-topics')
      .send()

      expect(response.status).toBe(200)
      expect(response.body.data.topics).toEqual([
        {
          _id: topicId,
          archived: false,
          thumbnailImage: 'image_url',
          versions: [{
            description: 'Topic Description',
            language: 'English',
            title: 'Topic Title'
          }]
        }
      ])
  })
  it('should handle not found error when updating a non-existent topic', async () => {
    // Mocking a scenario where the repository function returns null indicating the topic is not found
    (topicRepo.findById as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .put(`/api/v1/admin/topics/${topicId}`)
      .send({
        thumbnailImage: 'updated_image_url',
        versions: [{ ...languageVersion, title: 'Updated Topic Title' }],
        category: categoryId,
        rank: 100,
      })

    expect(response.status).toBe(404)
    // Add more assertions if needed
  })
  it('should handle server error when creating a new topic', async () => {
    // Mocking a scenario where the repository function throws an error
    (topicRepo.create as jest.Mock).mockRejectedValueOnce(new Error('Failed to create topic'))

    const response = await request(app)
      .post('/api/v1/admin/topics/create')
      .send({
        thumbnailImage: 'image_url',
        versions: [languageVersion],
        category: categoryId,
        rank: 100
      })

    expect(response.status).toBe(500) // Assuming the error handling returns 500
    // Add more assertions if needed
  })
  it('should handle not found error when getting all topics', async () => {
    // Mocking a scenario where the repository function returns an empty array indicating no topics found
    (topicRepo.findAll as jest.Mock).mockResolvedValueOnce([])

    const response = await request(app)
      .get('/api/v1/admin/topics')
      .send()

    expect(response.status).toBe(404)
    // Add more assertions if needed
  })
  it('should handle server error when updating a topic', async () => {
    // Mocking a scenario where the repository function throws an error
    (topicRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: topicId,
      thumbnailImage: 'original_image_url',
      versions: [languageVersion],
      category: categoryId,
      rank: 50,
      archived: false,
    });

    (topicRepo.update as jest.Mock).mockRejectedValueOnce(new Error('Failed to update topic'))

    const response = await request(app)
      .put(`/api/v1/admin/topics/${topicId}`)
      .send({
        thumbnailImage: 'updated_image_url',
        versions: [{ ...languageVersion, title: 'Updated Topic Title' }],
        category: categoryId,
        rank: 100,
      })

    expect(response.status).toBe(500) 
  })
  it('should handle not found error when getting topics by category', async () => {
    (topicRepo.findByCategoryId as jest.Mock).mockResolvedValueOnce([])

    const response = await request(app)
      .get(`/api/v1/admin/topics/categories/${categoryId}`)
      .send()

    expect(response.status).toBe(404)
  })
  it('should handle server error when deleting a topic', async () => {
    (topicRepo.deleteById as jest.Mock).mockRejectedValueOnce(new Error('Failed to delete topic'))

    const response = await request(app).delete(`/api/v1/admin/topics/${topicId}`)

    expect(response.status).toBe(500) 
  })
  it('should handle not found error when archiving a topic', async () => {
    (topicRepo.findById as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .put(`/api/v1/admin/archiveTopic/${topicId}`)
      .send()

    expect(response.status).toBe(404)
  })

  it('should handle server error when unarchiving a topic', async () => {
    (topicRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: topicId,
      thumbnailImage: 'image_url',
      versions: [languageVersion],
      category: categoryId,
      rank: 50,
      archived: true,
    });

    (topicRepo.unarchiveTopic as jest.Mock).mockRejectedValueOnce(new Error('Failed to unarchive topic'))

    const response = await request(app)
      .put(`/api/v1/admin/unarchiveTopic/${topicId}`)
      .send()

    expect(response.status).toBe(500)
  })

})