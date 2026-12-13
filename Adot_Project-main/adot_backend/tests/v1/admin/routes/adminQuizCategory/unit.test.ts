import { Types } from 'mongoose'
import request from 'supertest'
import { isDashboardUser } from '../../../../../src/middlewares/dashboard/authorization'
import adminQuizCategoryRepo from '../../../../../src/v1/admin/repository/adminQuizCategoryRepo'
import app from '../../../../setup'


describe('Quiz Category Routes', () => {
    const mockCategoryData = {
        titles: { en: 'Test Category', fr: 'Catégorie de test' },
        imageUrl: 'https://example.com/image.jpg',
        createdAt: new Date(),
        updatedAt: new Date()
    }
    const invalidMockCategoryData = {
        imageUrl: 'https://example.com/image.jpg',
        createdAt: new Date(),
        updatedAt: new Date()
    }
    const invalidMockCategoryDataForUpdate = {
        titles: "new title",
        imageUrl: 'https://example.com/image.jpg',
        createdAt: new Date(),
        updatedAt: new Date()
    }
    const mockQuizCategoryId = new Types.ObjectId().toHexString()
    const randomCategoryId = new Types.ObjectId().toHexString()


    beforeEach(() => {
        (isDashboardUser as jest.Mock).mockImplementation((req, res, next) => {
            req.user = { role: 'Admin' }
            next()
        })
    })

    it('should create a new QuizCategory', async () => {

        (adminQuizCategoryRepo.create as jest.Mock).mockResolvedValueOnce({
            _id: mockQuizCategoryId,
            ...mockCategoryData
        })


        const response = await request(app)
            .post('/api/v1/admin/quiz/addCategory')
            .send(mockCategoryData)

        expect(response.body).toEqual({
            data: {
                _id: mockQuizCategoryId,
                ...mockCategoryData,
                createdAt: expect.any(String),
                updatedAt: expect.any(String)
            },
            message: "Quiz category has been created",
            statusCode: '200'
        })
    })

    it('should fail to create a new QuizCategory due to invalid format', async () => {

        (adminQuizCategoryRepo.create as jest.Mock).mockResolvedValueOnce(null)


        const response = await request(app)
            .post('/api/v1/admin/quiz/addCategory')
            .send(invalidMockCategoryData)
        expect(response.status).toBe(400)
        expect(response.body).toEqual({
            statusCode: "400",
            message: "titles is required"
        })
    })

    it('should delete a quiz category', async () => {
        (adminQuizCategoryRepo.findById as jest.Mock).mockResolvedValueOnce({ _id: mockQuizCategoryId, ...mockCategoryData });
        (adminQuizCategoryRepo.deleteById as jest.Mock).mockResolvedValueOnce({
            _id: mockQuizCategoryId,
            ...mockCategoryData
        })

        const response = await request(app)
            .delete(`/api/v1/admin/quiz/deleteCategory/${mockQuizCategoryId}`)

        expect(response.status).toBe(200)
        expect(response.body).toEqual({
            data: {
                _id: mockQuizCategoryId,
                ...mockCategoryData,
                createdAt: expect.any(String),
                updatedAt: expect.any(String)
            },
            "statusCode": "200",
            "message": "Quiz Category Found and Deleted"
        })
    })

    it("should fail to delete a quiz category that doesn't exist", async () => {
        (adminQuizCategoryRepo.findById as jest.Mock).mockResolvedValueOnce(null);
        (adminQuizCategoryRepo.deleteById as jest.Mock).mockResolvedValueOnce(null)

        const response = await request(app)
            .delete(`/api/v1/admin/quiz/deleteCategory/${randomCategoryId}`)

        expect(response.status).toBe(404)
        expect(response.body).toEqual({
            statusCode: "404",
            message: 'Quiz Category of given id is not found'
        })
    })

    const updatedMockCategoryData = {
        titles: { en: 'Test Category Updated', fr: 'Catégorie de test updated' },
        imageUrl: 'https://example.com/image.jpg',
        createdAt: new Date(),
        updatedAt: new Date()
    }

    it('should update a quiz category', async () => {
        (adminQuizCategoryRepo.findById as jest.Mock).mockResolvedValueOnce({ _id: mockQuizCategoryId, ...mockCategoryData });
        (adminQuizCategoryRepo.updateInfo as jest.Mock).mockResolvedValueOnce({ _id: mockQuizCategoryId, ...updatedMockCategoryData })

        const response = await request(app)
            .put(`/api/v1/admin/quiz/updateCategory/${mockQuizCategoryId}`)
            .send(updatedMockCategoryData)

        expect(response.status).toBe(200)
        expect(response.body).toEqual({
            data: {
                _id: mockQuizCategoryId,
                ...updatedMockCategoryData,
                createdAt: expect.any(String),
                updatedAt: expect.any(String)
            },
            message: 'Quiz category updated successfully',
            statusCode: '200'
        })
    })

    it('should fail to update a quiz category that does not exist', async () => {
        (adminQuizCategoryRepo.findById as jest.Mock).mockResolvedValueOnce(null);
        (adminQuizCategoryRepo.updateInfo as jest.Mock).mockResolvedValueOnce(null)

        const response = await request(app)
            .put(`/api/v1/admin/quiz/updateCategory/${randomCategoryId}`)
            .send(updatedMockCategoryData)

        expect(response.status).toBe(404)
        expect(response.body).toEqual({
            message: 'Could not find quiz category',
            statusCode: '404'
        })
    })

    it('should fail to update a quiz category with invalid format', async () => {
        (adminQuizCategoryRepo.findById as jest.Mock).mockResolvedValueOnce({ _id: mockQuizCategoryId, ...mockCategoryData });
        (adminQuizCategoryRepo.updateInfo as jest.Mock).mockResolvedValueOnce(null)

        const response = await request(app)
            .put(`/api/v1/admin/quiz/updateCategory/${mockQuizCategoryId}`)
            .send(invalidMockCategoryDataForUpdate)

        expect(response.status).toBe(400)
        expect(response.body).toEqual({
            statusCode: "400",
            message: "titles must be of type object"
        })
    })

    it('should find all quiz categories', async () => {
        (adminQuizCategoryRepo.findAllCategories as jest.Mock).mockResolvedValueOnce([{ _id: mockQuizCategoryId, ...mockCategoryData }])

        const response = await request(app)
            .get('/api//v1/admin/quiz/getAllCategory')
            .send(updatedMockCategoryData)

        expect(response.status).toBe(200)
        expect(response.body).toEqual({
            data: [{
                _id: mockQuizCategoryId,
                ...mockCategoryData,
                createdAt: expect.any(String),
                updatedAt: expect.any(String)
            }],
            message: 'categories found',
            statusCode: '200'
        })
    })

})
