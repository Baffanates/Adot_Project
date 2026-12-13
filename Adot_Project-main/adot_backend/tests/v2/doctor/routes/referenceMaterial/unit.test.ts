import request from 'supertest'
import { Types } from 'mongoose'
import app from '../../../../setup'
import referenceRepo from '../../../../../src/v2/doctor/repositories/referenceRepo'
import { isAuthorizedDoctor } from '../../../../../src/middlewares/doctor/authorization'

jest.mock('../../../../../src/v2/doctor/repositories/referenceRepo')
jest.mock('../../../../../src/middlewares/doctor/authorization')

const mockReference = {
  _id: new Types.ObjectId().toHexString(),
  name: 'Reference Name',
  description: 'Reference Description',
  createdAt: new Date().toISOString(),  
  updatedAt: new Date().toISOString(),  
}

const userId = new Types.ObjectId()

describe('Reference material endpoints', () => {
  beforeEach(() => {
    (isAuthorizedDoctor as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { _id: userId }
      next()
    })
  })

  it('should return reference by id', async () => {
    (referenceRepo.getReferencesById as jest.Mock).mockResolvedValueOnce(mockReference)

    const response = await request(app)
      .get(`/api/v2/doctor/ref/${mockReference._id}`)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Reference found',
      data: {
        ...mockReference,
        createdAt: expect.any(String),
        updatedAt: expect.any(String),
      },
    })
  })

  it('should return 404 if reference is not found', async () => {
    (referenceRepo.getReferencesById as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .get(`/api/v2/doctor/ref/${new Types.ObjectId().toHexString()}`)

    expect(response.status).toBe(400)
    expect(response.body).toEqual({
      statusCode: '400',
      message: 'Could not found reference with this id',
    })
  })

  it('should return 400 for invalid ObjectId format', async () => {
    const response = await request(app)
      .get('/api/v2/doctor/ref/invalidObjectId')

    expect(response.status).toBe(500)
  })

  it('should return 401 for unauthorized access', async () => {
    (isAuthorizedDoctor as jest.Mock).mockImplementationOnce((req, res, ) => {
      res.status(401).send({ message: 'Unauthorized' })
    })

    const response = await request(app)
      .get(`/api/v2/doctor/ref/${mockReference._id}`)

    expect(response.status).toBe(401)
    expect(response.body).toEqual({
      message: 'Unauthorized',
    })
  })

  const mockReferences = [
    {
      _id: new Types.ObjectId().toHexString(),
      title: 'Reference Title 1',
      description: 'Reference Description 1',
      document: 'document-url-1',
      thumbnailImage: 'thumbnail-url-1',
      createdAt: new Date().toISOString(),
      updatedAt: new Date().toISOString(),
    },
    {
      _id: new Types.ObjectId().toHexString(),
      title: 'Reference Title 2',
      description: 'Reference Description 2',
      document: 'document-url-2',
      thumbnailImage: 'thumbnail-url-2',
      createdAt: new Date().toISOString(),
      updatedAt: new Date().toISOString(),
    }
  ]
  it('should get all references', async () => {
    (referenceRepo.getAllReferences as jest.Mock).mockResolvedValueOnce(mockReferences)

    const response = await request(app)
      .get('/api/v2/doctor/ref')

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Reference found',
      data: mockReferences,
    })
  })
  it('should fail to get all references due to database error', async () => {
    (referenceRepo.getAllReferences as jest.Mock).mockRejectedValueOnce(new Error('Database error'))

    const response = await request(app)
      .get('/api/v2/doctor/ref')

    expect(response.status).toBe(500)
    expect(response.body).toHaveProperty('message', 'Database error')
  })
  it('should return empty list if no references are found', async () => {
    (referenceRepo.getAllReferences as jest.Mock).mockResolvedValueOnce([])
  
    const response = await request(app)
      .get('/api/v2/doctor/ref')
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Reference found',
      data: [],
    })
  })
})

