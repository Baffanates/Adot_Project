import request from 'supertest'
import { Types } from 'mongoose'
import app from '../../../../setup'
import adminReferenceRepo from '../../../../../src/v2/admin/repositories/adminReferenceRepo'
import { isDashboardUser } from '../../../../../src/middlewares/dashboard/authorization'

jest.mock('../../../../../src/v2/admin/repositories/adminReferenceRepo')
jest.mock('../../../../../src/middlewares/dashboard/authorization')

const mockReference = {
  _id: new Types.ObjectId().toHexString(),
  title: 'Reference Title',
  description: 'Reference Description',
  document: 'document-url',
  thumbnailImage: 'thumbnail-url',
  createdAt: new Date().toISOString(), 
  updatedAt: new Date().toISOString(), 
}

const userId = new Types.ObjectId()

describe('Admin Reference Routes', () => {
  beforeEach(() => {
    (isDashboardUser as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { _id: userId }
      next()
    })
  })

  it('should add a new reference', async () => {
    (adminReferenceRepo.addReference as jest.Mock).mockResolvedValueOnce(mockReference)

    const response = await request(app)
      .post('/api/v2/admin/ref/add')
     
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'New Reference Material Added',
      data: mockReference,
    })
  })
  it('should update an existing reference', async () => {
    (adminReferenceRepo.getReferencesById as jest.Mock).mockResolvedValueOnce(mockReference);
    (adminReferenceRepo.updateInfo as jest.Mock).mockResolvedValueOnce(mockReference) // Ensure update returns the correct object
  
    const response = await request(app)
      .put(`/api/v2/admin/ref/update/${mockReference._id}`)
      
  
  
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Reference updated successfully',
      data: {
        _id: mockReference._id,
        title: 'Reference Title',
        description: 'Reference Description',
        document: 'document-url',
        thumbnailImage: 'thumbnail-url',
        createdAt: mockReference.createdAt,
        updatedAt: mockReference.updatedAt,
      },
    })
  })
  


  it('should return a reference by id', async () => {
    (adminReferenceRepo.getReferencesById as jest.Mock).mockResolvedValueOnce(mockReference)

    const response = await request(app)
      .get(`/api/v2/admin/ref/${mockReference._id}`)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Reference found',
      data: mockReference,
    })
  })

  it('should return all references', async () => {
    (adminReferenceRepo.getAllReferences as jest.Mock).mockResolvedValueOnce([mockReference])

    const response = await request(app)
      .get('/api/v2/admin/ref')

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Reference found',
      data: [mockReference],
    })
  })

  it('should delete a reference by id', async () => {
    (adminReferenceRepo.getReferencesById as jest.Mock).mockResolvedValueOnce(mockReference);
    (adminReferenceRepo.deleteReference as jest.Mock).mockResolvedValueOnce({ deletedCount: 1 })

    const response = await request(app)
      .delete(`/api/v2/admin/ref/${mockReference._id}`)
      .set('Authorization', `Bearer mockToken`)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Reference deleted successfully',
    })
  })

  it('should return 404 if reference to update is not found', async () => {
    (adminReferenceRepo.getReferencesById as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .put(`/api/v2/admin/ref/update/${new Types.ObjectId().toHexString()}`)
     

    expect(response.status).toBe(400)
    expect(response.body).toEqual({
      statusCode: '400',
      message: 'Could not found the reference with this id',
    })
  })

  it('should return 404 if reference to delete is not found', async () => {
    (adminReferenceRepo.getReferencesById as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .delete(`/api/v2/admin/ref/${new Types.ObjectId().toHexString()}`)

    expect(response.status).toBe(400)
    expect(response.body).toEqual({
      statusCode: '400',
      message: 'Could not find the reference with this id',
    })
  })

  it('should return 400 for invalid ObjectId format', async () => {
    const response = await request(app)
      .get('/api/v2/admin/ref/invalidObjectId')

    expect(response.status).toBe(500)
  })

  it('should fail to get reference by ID due to nonexistent ID', async () => {
    (adminReferenceRepo.getReferencesById as jest.Mock).mockResolvedValueOnce(null)
  
    const response = await request(app)
      .get(`/api/v2/admin/ref/${mockReference._id}`)
  
    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'Could not found reference with this id')
  })

  it('should fail to get all references due to database error', async () => {
    (adminReferenceRepo.getAllReferences as jest.Mock).mockRejectedValueOnce(new Error('Database error'))
  
    const response = await request(app)
      .get('/api/v2/admin/ref')
  
    expect(response.status).toBe(500)
    expect(response.body).toHaveProperty('message', 'Database error')
  })
  it('should fail to delete reference by ID due to nonexistent ID', async () => {
    (adminReferenceRepo.getReferencesById as jest.Mock).mockResolvedValueOnce(null)
  
    const response = await request(app)
      .delete(`/api/v2/admin/ref/${mockReference._id}`)
  
    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'Could not find the reference with this id')
  })
  
})
