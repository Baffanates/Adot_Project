import request from 'supertest'
import app from '../../../../setup'
import { isAuthorized } from '../../../../../src/middlewares/user/authorization'
import { Types } from 'mongoose'
import JournalRepo from '../../../../../src/v1/user/repository/journalRepo'

describe('Journal Routes', () => {
  beforeEach(() => {
    (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { _id: new Types.ObjectId().toHexString() }
      next()
    })
  })

  it('should create a journal entry', async () => {
    const mockCreatedJournal = { _id: 'mockId', title: 'Mock Journal', userId: 'mockUserId' };
    (JournalRepo.create as jest.Mock).mockResolvedValueOnce(mockCreatedJournal)

    const response = await request(app)
      .post('/api/v1/journal/create')
      .send({
        title: 'Mock Journal',
        userId: 'mockUserId',
        voice: 'sample_voice',
        image: 'image_url1',
        content: 'Sample content',
        imageUrl: 'image_url',
        voiceUrl: 'voice_url'
      })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Journal created successfully')
    expect(response.body.data).toEqual(mockCreatedJournal)
  })

  it('should get a journal entry by ID', async () => {
    const mockJournalId = new Types.ObjectId().toHexString()
    const mockJournal = { _id: mockJournalId, title: 'Mock Journal', userId: 'mockUserId' };
    (JournalRepo.findById as jest.Mock).mockResolvedValueOnce(mockJournal)

    const response = await request(app)
      .get(`/api/v1/journal/${mockJournalId}`)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Journal found')
    expect(response.body.data).toEqual(mockJournal)
  })

  it('should update a journal entry by ID', async () => {
    const mockJournalId = new Types.ObjectId().toHexString()
    const updatedJournalData = {
      title: 'Updated Title',
      content: 'Updated Content',
      imageUrl: 'https://example.com/updated-image.jpg',
      voiceUrl: 'https://example.com/updated-voice.mp3',
      imageArray: ['image1.jpg', 'image2.jpg'],
    }

    const mockJournalExist = {
      _id: mockJournalId,
      title: 'Old Title',
      content: 'Old Content',
      imageUrl: 'https://example.com/old-image.jpg',
      voiceUrl: 'https://example.com/old-voice.mp3',
      imageArray: ['old-image1.jpg', 'old-image2.jpg'],
    };
    (JournalRepo.findPrivateJournalById as jest.Mock).mockResolvedValueOnce(mockJournalExist)

    const response = await request(app)
      .put(`/api/v1/journal/${mockJournalId}`)
      .send(updatedJournalData)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Journal updated successfully')
    expect(response.body.data).toEqual({
      ...mockJournalExist, 
      ...updatedJournalData, 
    })

    expect(JournalRepo.updateInfo).toHaveBeenCalledWith({
      ...mockJournalExist,
      ...updatedJournalData,
    })
  })
  it('should handle not found error when deleting a journal entry', async () => {
    const mockJournalId = new Types.ObjectId().toHexString();

    (JournalRepo.deleteById as jest.Mock).mockResolvedValueOnce(false)

    const response = await request(app).delete(`/api/v1/journal/${mockJournalId}`)

    expect(response.status).toBe(404)
    expect(response.body.message).toBe('Journal not found')

  })

  it('should search journals based on a query', async () => {
    const searchTerm = 'example'
    const mockJournals = [
      { _id: '66055ae917d7fb2886929b8d', title: 'Example Journal 1', content: 'Sample content 1', userId: '66055ae917d7fb2886929b8e' },
      { _id: '66055ae917d7fb2886929b8f', title: 'Example Journal 2', content: 'Sample content 2', userId: '66055ae917d7fb2886929b90' },
    ];
  
    (JournalRepo.fuzzySearchJournal as jest.Mock).mockResolvedValueOnce(mockJournals)
  
    const response = await request(app)
      .post('/api/v1/journal/search?query=example')
      .send({ query: searchTerm })
  
    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Journal found')

    const responseIds = response.body.data.map((journal: any) => journal._id.toString())

    expect(responseIds).toEqual(mockJournals.map(journal => journal._id))

    expect(response.body.data).toEqual(mockJournals)
  })
  
  
  it('should handle error when no search query is provided', async () => {
    const response = await request(app)
      .post('/api/v1/journal/search')
      .send({})
  
    expect(response.status).toBe(400)
    expect(response.body.message).toBe('No parameter passed')
  })

  it('should return all journals for the authenticated user', async () => {
    const response = await request(app)
      .get('/api/v1/journal')
    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      message: 'Journals found',
      statusCode:"200",
     
    })
  })
  it('should delete an image from the journal and return success response', async () => {
    JournalRepo.removeImage = jest.fn().mockResolvedValueOnce({ _id: 'existingJournalId', imageArray: [] })

    const response = await request(app)
      .post('/api/v1/journal/image')
      .send({ journalId: 'existingJournalId', imageUrl: 'existingImageUrl' })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      message: 'Image deleted from the journal',
      statusCode:"200",
      data: { _id: 'existingJournalId', imageArray: [] },
    })
    expect(JournalRepo.removeImage).toHaveBeenCalledWith('existingJournalId', 'existingImageUrl')
  })

  it('should handle error when journal or image not found', async () => {
    JournalRepo.removeImage = jest.fn().mockResolvedValueOnce(null as any) 

    const response = await request(app)
      .post('/api/v1/journal/image')
      .send({ journalId: 'nonExistingJournalId', imageUrl: 'nonExistingImageUrl' })

    expect(response.status).toBe(404)
    expect(response.body).toEqual({
      message: 'Journal or Image in the Journal not found',
      statusCode:"404"
    })
    expect(JournalRepo.removeImage).toHaveBeenCalledWith('nonExistingJournalId', 'nonExistingImageUrl')
  })

  it('should return an empty array when no journals are found', async () => {
    (JournalRepo.findAllByUser as jest.Mock).mockResolvedValueOnce([])

    const response = await request(app).get('/api/v1/journal')

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      message: 'Journals found',
      statusCode: '200',
      data: [],
    })
  })

  it('should handle error when a journal entry is not updated', async () => {
    const mockJournalId = new Types.ObjectId().toHexString()
    const updatedJournalData = {
      title: 'Updated Title',
      content: 'Updated Content',
      imageUrl: 'https://example.com/updated-image.jpg',
      voiceUrl: 'https://example.com/updated-voice.mp3',
      imageArray: ['image1.jpg', 'image2.jpg'],
    };

    (JournalRepo.findPrivateJournalById as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .put(`/api/v1/journal/${mockJournalId}`)
      .send(updatedJournalData)

    expect(response.status).toBe(404) // Assuming you're returning a 404 status code when journal not found
    expect(response.body).toEqual({
      message: 'Journal not found',
      statusCode: '404',
    })
  })

  it('should handle error when an image is not deleted from the journal', async () => {

    (JournalRepo.removeImage as jest.Mock).mockResolvedValueOnce(null)

    const response = await request(app)
      .post('/api/v1/journal/image')
      .send({ journalId: 'nonExistingJournalId', imageUrl: 'nonExistingImageUrl' })

    expect(response.status).toBe(404)
    expect(response.body).toEqual({
      message: 'Journal or Image in the Journal not found',
      statusCode: '404',
    })
  })

})  