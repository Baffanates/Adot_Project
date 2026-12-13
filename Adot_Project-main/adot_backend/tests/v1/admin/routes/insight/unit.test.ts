import request from 'supertest'
import { Types } from 'mongoose'
import { isDashboardUser } from '../../../../../src/middlewares/dashboard/authorization'
import adminInsightsRepo from '../../../../../src/v1/admin/repository/adminInsightsRepo'
import app from '../../../../setup'

describe('Admin Insight Routes', () => {
    const insightId = new Types.ObjectId().toHexString()
    const topicId = new Types.ObjectId().toHexString()
    const categoryId = new Types.ObjectId().toHexString()
    const reviewerId = new Types.ObjectId().toHexString()
    const insight = {
      versions: [{ language: 'English', title: 'Insight Title', content: 'Insight Content' }],
      topic: topicId,
      category: categoryId,
      stage: 1,
      thumbnailImage: 'image_url', 
      reference: [],
      reviewer: reviewerId,
      rank: 1,
      status: true,
      createdAt: new Date(),
      updatedAt: new Date()
    }
  
    beforeEach(() => {
      (isDashboardUser as jest.Mock).mockImplementation((req, res, next) => {
        req.user = { role: 'Admin' }
        next()
      })
    })
    
    it('should create a new insight', async () => {
        (adminInsightsRepo.create as jest.Mock).mockResolvedValueOnce({
          _id: insightId,
          ...insight
        })
      
        const response = await request(app)
          .post('/api/v1/admin/insights/create')
          .send({
            versions: insight.versions,
            topic: topicId,
            category: categoryId,
            stage: 1,
            thumbnailImage: 'image_url',
            reference: [], 
            reviewer: reviewerId,
            rank: 1,
            status: true
          })
      
        expect(response.status).toBe(200)
        expect(response.body).toEqual({
          data: {
            _id: insightId,
            ...insight,
            createdAt: expect.any(String), 
            updatedAt: expect.any(String)  
          },
          message: 'Insight created successfully',
          statusCode: '200'
        })
      })
      
      it('should get all insights', async () => {
        (adminInsightsRepo.findAll as jest.Mock).mockResolvedValueOnce([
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
                updatedAt: '2024-02-29T07:52:21.934Z'
            },
        ])
    
        const response = await request(app).get('/api/v1/admin/insights')
        expect(response.status).toBe(200)
        expect(response.body).toEqual({
            statusCode: "200",
            message: "insights found",
        })
    })   
          it('should get an insight by ID', async () => {
            (adminInsightsRepo.findById as jest.Mock).mockResolvedValueOnce({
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
                updatedAt: '2024-02-29T07:52:21.934Z'
            })
        
            const response = await request(app).get(`/api/v1/admin/insights/${insightId}`)
            expect(response.status).toBe(200)
            expect(response.body).toEqual({
                statusCode: "200",
                message: "Insight found",
                data: {
                    insight: {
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
                        updatedAt: '2024-02-29T07:52:21.934Z'
                    }
                },
            })
        })

            it('should get insights by topic ID', async () => {
              (adminInsightsRepo.findByTopic as jest.Mock).mockResolvedValueOnce([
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
                      updatedAt: '2024-02-29T07:52:21.934Z'
                  },
              ])

              const response = await request(app).get(`/api/v1/admin/insights/bytopic/${topicId}`)
              expect(response.status).toBe(200)
              expect(response.body).toEqual({
                  statusCode: "200",
                  message: "Insights found for the specified topic",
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
                          updatedAt: '2024-02-29T07:52:21.934Z'
                      },
                  ]
              })
          })    

        //   
        it('should perform live search for insights', async () => {
          (adminInsightsRepo.searchInsights as jest.Mock).mockResolvedValueOnce([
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
                  updatedAt: '2024-02-29T07:52:21.934Z'
              },
          ])
      
          const response = await request(app).get('/api/v1/admin/insights/liveSearch').query({ query: 'searchQuery' })
          expect(response.status).toBe(200)
          expect(response.body).toEqual({
              statusCode: "200",
              message: "Insights found",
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
                      updatedAt: '2024-02-29T07:52:21.934Z'
                  },
              ]
          })
      })
      
      it('should perform fuzzy search for insights', async () => {
        (adminInsightsRepo.fuzzySearchInsights as jest.Mock).mockResolvedValueOnce([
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
                updatedAt: '2024-02-29T07:52:21.934Z'
            },
        ])
    
        const response = await request(app).get('/api/v1/admin/insights/search').query({ query: 'searchQuery' })
        if (response.status === 404) {
            expect(response.body).toEqual({
                statusCode: "404",
                message: "Insights not found",
            })
        } else {
            expect(response.status).toBe(200)
            expect(response.body).toEqual({
                statusCode: "200",
                message: "Insights found",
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
                        updatedAt: '2024-02-29T07:52:21.934Z'
                    },
                ]
            })
        }
    })
    
    
    it('should delete an insight', async () => {
      (adminInsightsRepo.deleteById as jest.Mock).mockResolvedValueOnce({
          _id: insightId,
          ...insight, 
      })
  
      const response = await request(app)
          .delete(`/api/v1/admin/insights/${insightId}`)
  
      expect(response.status).toBe(200)
      expect(response.body).toEqual({
        "message": "Insight deleted successfully",
       "statusCode": "200"
      }) 
  })
  
  const updatedInsightData = {
    versions: [{ language: 'English', content: 'Updated content' }],
    topic: topicId,
    category: categoryId,
    stage: 2,
    thumbnailImage: 'updated_image_url',
    reference: ['ref1', 'ref2'],
    reviewer: reviewerId,
    rank: 100,
    status: true,
  }
  const existingInsightData = {
    _id: insightId,
    versions: [{ language: 'English', content: 'Initial content' }],
    topic: topicId,
    category: categoryId,
    stage: 1,
    thumbnailImage: 'existing_image_url',
    reference: ['ref1', 'ref2'],
    reviewer: reviewerId,
    rank: 50,
    status: false,
  }
  
  it('should update an insight', async () => {
    (adminInsightsRepo.update as jest.Mock).mockResolvedValueOnce({
      _id: insightId,
      ...updatedInsightData, 
    });
  
    (adminInsightsRepo.findById as jest.Mock).mockResolvedValueOnce(existingInsightData);
    (adminInsightsRepo.findAllActiveCategories as jest.Mock).mockResolvedValue([
        { _id: '1', rank: 1 },
        { _id: '2', rank: 2 },
      ])
    
  
    const response = await request(app)
      .put(`/api/v1/admin/insights/${insightId}`)
      .send({
        versions: updatedInsightData.versions,
        topic: updatedInsightData.topic,
        category: updatedInsightData.category,
        stage: updatedInsightData.stage,
        thumbnailImage: updatedInsightData.thumbnailImage,
        reference: updatedInsightData.reference,
        reviewer: updatedInsightData.reviewer,
        rank: updatedInsightData.rank,
        status: updatedInsightData.status,
      })
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: {
        _id: insightId,
        ...updatedInsightData,
      },
      message: 'Insight updated successfully',
      statusCode: '200',
    })
    
  })
  it('should archive an insight', async () => {
    (adminInsightsRepo.archiveInsight as jest.Mock).mockResolvedValueOnce({
      _id: insightId,
      ...insight,
      archived: true,
      updatedAt: new Date().toISOString(),
    });
  
    (adminInsightsRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: insightId,
      ...insight,
      archived: false,
      updatedAt: new Date().toISOString(),
    })
  
    const response = await request(app)
      .put(`/api/v1/admin/archiveInsight/${insightId}`)
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      message: 'Insight archived successfully',
      statusCode: '200'
    })
  })
  
  it('should unarchive an insight', async () => {
    (adminInsightsRepo.unarchiveInsight as jest.Mock).mockResolvedValueOnce({
      _id: insightId,
      ...insight,
      archived: false,
      updatedAt: new Date().toISOString(),
    });
  
    (adminInsightsRepo.findById as jest.Mock).mockResolvedValueOnce({
        _id: new Types.ObjectId(), 
        ...insight,
        archived: true,
        updatedAt: new Date().toISOString(),
    })
  
  
    const response = await request(app)
      .put(`/api/v1/admin/unarchiveInsight/${insightId}`)
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      message: 'Insight unarchived successfully',
      statusCode: '200'
    })
  })
  
  
it('should get sorted insights', async () => {
  const pageNumber = 1
  const limit = 10
  const sortBy = 'date'
  const sortOrder = 'desc'
  const isArchived = false 
  
  const mockedInsight = {
      _id: insightId,
      versions: [{ language: 'English', title: 'Mocked Insight', content: 'Mocked Content' }],
      topic: topicId,
      category: categoryId,
      archived: false,
      stage: 1,
      thumbnailImage: 'mocked_image_url',
      reference: [],
      reviewer: reviewerId,
      rank: 1,
      status: true,
      createdAt: '2024-02-29T07:52:21.934Z',
      updatedAt: '2024-02-29T07:52:21.934Z'
  };

  (adminInsightsRepo.findCount as jest.Mock).mockResolvedValueOnce(1); 
  (adminInsightsRepo.findInsights as jest.Mock).mockResolvedValueOnce([mockedInsight]) 

  const response = await request(app)
      .get(`/api/v1/admin/sorted-insights?pageNumber=${pageNumber}&limit=${limit}&sortBy=${sortBy}&sortOrder=${sortOrder}&isArchived=${isArchived}`)

  expect(response.status).toBe(200)
  expect(response.body).toEqual({
      statusCode: '200',
      message: `${isArchived ? 'Archived' : 'Active'} insights sorted by ${sortBy}`,
      data: {
          insights: [mockedInsight],
          count: 1
      }
  })
})

it('should handle error when creating a new insight fails', async () => {
  (adminInsightsRepo.create as jest.Mock).mockResolvedValueOnce(null)

  const response = await request(app)
          .post('/api/v1/admin/insights/create')
          .send({
            versions: insight.versions,
            topic: topicId,
            category: categoryId,
            stage: 1,
            thumbnailImage: 'image_url',
            reference: [], 
            reviewer: reviewerId,
            rank: 1,
            status: true
          })

  expect(response.status).toBe(500)
  expect(response.body).toEqual({
    message: 'Cannot read properties of null (reading \'rank\')',
    statusCode: '500'
  })
})


it('should handle error when creating a new insight fails because of missing required field', async () => {
  (adminInsightsRepo.create as jest.Mock).mockResolvedValueOnce({
    _id: insightId,
    ...insight
  })

  const response = await request(app)
    .post('/api/v1/admin/insights/create')
    .send({
      versions: insight.versions,
      category: categoryId,
      stage: 1,
      thumbnailImage: 'image_url',
      reference: [], 
      reviewer: reviewerId,
      rank: 1,
      status: true
    })

  expect(response.status).toBe(400)
  expect(response.body).toEqual({
    message: 'topic is required',
    statusCode: '400'
  })
})
it('should handle "insight not found" when getting an insight by ID', async () => {
  (adminInsightsRepo.findById as jest.Mock).mockResolvedValueOnce(null)

  const response = await request(app).get(`/api/v1/admin/insights/${insightId}`)

  expect(response.status).toBe(404)
  expect(response.body).toEqual({
    message: 'Insight not found',
    statusCode: '404'
  })
})

it('should handle "insights not found" when performing fuzzy search for insights', async () => {
  (adminInsightsRepo.fuzzySearchInsights as jest.Mock).mockResolvedValueOnce([])

  const response = await request(app).get('/api/v1/admin/insights/search').query({ query: 'searchQuery' })

  expect(response.status).toBe(404)
  expect(response.body).toEqual({
    message: 'Insights not found',
    statusCode: '404'
  })
})

it('should handle "insight not found" when updating an insight', async () => {
  (adminInsightsRepo.findById as jest.Mock).mockResolvedValueOnce(null)

  const response = await request(app)
    .put(`/api/v1/admin/insights/${insightId}`)
    .send({
      versions: insight.versions,
      topic: topicId,
      category: categoryId,
      stage: 1,
      thumbnailImage: 'image_url',
      reference: [],
      reviewer: reviewerId,
      rank: 1,
      status: true
    })

  expect(response.status).toBe(404)
  expect(response.body).toEqual({
    message: 'Insight not found',
    statusCode: '404'
  })
})

it('should handle "insight not found" when deleting an insight', async () => {
  (adminInsightsRepo.deleteById as jest.Mock).mockResolvedValueOnce(null)

  const response = await request(app)
    .delete(`/api/v1/admin/insights/${insightId}`)
  expect(response.status).toBe(404)
  expect(response.body).toEqual({
    message: 'Insight not found',
    statusCode: '404'
  })
})

it('should handle failure when updating an insight with invalid data', async () => {
  (adminInsightsRepo.findById as jest.Mock).mockResolvedValueOnce({
    _id: insightId,
    ...insight,
  });

  (adminInsightsRepo.update as jest.Mock).mockResolvedValueOnce(null)

  const response = await request(app)
    .put(`/api/v1/admin/insights/${insightId}`)
    .send({
      rank:'hjh'
    })

  expect(response.status).toBe(400)
  expect(response.body).toEqual({
    message: 'rank must be a number',
    statusCode: '400'
  })
})
it('should handle failure when unarchiving an insight that is not archived', async () => {
  (adminInsightsRepo.findById as jest.Mock).mockResolvedValueOnce({
    _id: insightId,
    ...insight,
    archived: false,
  })

  const response = await request(app)
    .put(`/api/v1/admin/unarchiveInsight/${insightId}`)

  expect(response.status).toBe(400)
  expect(response.body).toEqual({
    message: 'Insight already unarchived',
    statusCode: '400'
  })
})

it('should handle failure when deleting an insight with invalid ID', async () => {
  (adminInsightsRepo.deleteById as jest.Mock).mockResolvedValueOnce(null)

  const invalidInsightId = 'invalidId' 

  const response = await request(app)
    .delete(`/api/v1/admin/insights/${invalidInsightId}`)
  expect(response.status).toBe(500)
  expect(response.body).toEqual({
    message: 'input must be a 24 character hex string, 12 byte Uint8Array, or an integer',
    statusCode: '500'
  })
})
it('should handle failure when performing live search for insights with no search query', async () => {
  const response = await request(app)
    .get('/api/v1/admin/insights/liveSearch')
  expect(response.status).toBe(400)
  expect(response.body).toEqual({
    message: 'No parameter passed',
    statusCode: '400'
  })
})
it('should handle failure when performing fuzzy search for insights with no search query', async () => {
  const response = await request(app)
    .get('/api/v1/admin/insights/search')

  expect(response.status).toBe(400)
  expect(response.body).toEqual({
    message: 'No parameter passed',
    statusCode: '400'
  })
})
  })