import request from 'supertest'
import sampleRepo from '../../../../../src/v1/user/repository/sampleRepo'
import app from "../../../../setup"

describe('Sample CRUD Operations', () => {
  const sampleId = '605a8fb7b292f215a4cf8b72' // Sample ID for testing

  it('should create a new sample', async () => {
    (sampleRepo.create as jest.Mock).mockResolvedValueOnce({
      _id: sampleId,
      title: 'Sample Title',
      desc: 'Sample Description'
    })

    const response = await request(app)
      .post('/api/v1/sample/create')
      .send({
        title: 'Sample Title',
        desc: 'Sample Description'
      })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: {
        _id: sampleId,
        title: 'Sample Title',
        desc: 'Sample Description'
      },
      message: 'Sample created successfully',
      statusCode: '200'
    })
  })


  it('should get a sample by ID', async () => {
    (sampleRepo.findById as jest.Mock).mockResolvedValueOnce({
      _id: sampleId,
      title: 'Sample Title',
      desc: 'Sample Description'
    })

    const response = await request(app).get(`/api/v1/sample/${sampleId}`)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: {
        _id: sampleId,
        title: 'Sample Title',
        desc: 'Sample Description'
      },
      message: 'Sample found',
      statusCode: '200'
    })
  })

  it('should update a sample', async () => {
    (sampleRepo.update as jest.Mock).mockResolvedValueOnce({
      _id: sampleId,
      title: 'Updated Title',
      desc: 'Updated Description'
    })

    const response = await request(app)
      .put(`/api/v1/sample/${sampleId}`)
      .send({
        title: 'Updated Title',
        desc: 'Updated Description'
      })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      data: {
        _id: sampleId,
        title: 'Updated Title',
        desc: 'Updated Description'
      },
      message: 'Sample updated successfully',
      statusCode: '200'
    })
  })


  it('should delete a sample', async () => {
    (sampleRepo.deleteById as jest.Mock).mockResolvedValueOnce(true)

    const response = await request(app).delete(`/api/v1/sample/${sampleId}`)

    expect(response.status).toBe(204)  
    expect(response.body).toEqual({})  
  })
})