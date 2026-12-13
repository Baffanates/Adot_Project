import { Types } from 'mongoose'
import request from 'supertest'
import { isDashboardUser } from '../../../../../src/middlewares/dashboard/authorization'
import adminQuestionRepo from '../../../../../src/v1/admin/repository/adminQuestionRepo'
import app from '../../../../setup'


describe('Quiz Question Routes', () => {
    const mockCategoryId = new Types.ObjectId().toHexString()
    const randomQuestionId = new Types.ObjectId().toHexString()
    const updatedInvalidMockQuestionData = {
        question: {
            en: "What is the ideal weight gain during pregnancy? - Updated",
            fr: "Quel est le gain de poids idéal pendant la grossesse, - Updated?"
        },
        choices: {
            choiceA: {
                en: "10-15 kg",
                fr: "10-15 kg"
            },
            choiceB: {
                en: "5-10 kg",
                fr: "5-10 kg"
            },
            choiceC: {
                en: 15,
                fr: "15-25 kg"
            },
            choiceD: {
                en: "20-25 kg",
                fr: "20-25 kg"
            },
        },
        explanation: {
            en: "The ideal weight gain during pregnancy is around 10-15 kg to ensure both the mother's and baby's health.",
            fr: "Le gain de poids idéal pendant la grossesse est d'environ 10 à 15 kg pour assurer la santé de la mère et du bébé."
        },
        explanationImage: "https://example.com/pregnancy_weight_gain.jpg",
        answer: "choiceD",
        relatedCategory: mockCategoryId
    }
    const invalidMockQuestionData = {
        question: {
            en: "What is the ideal weight gain during pregnancy? - Updated",
            fr: "Quel est le gain de poids idéal pendant la grossesse, - Updated?"
        },
        choices: {
            choiceA: {
                en: "10-15 kg",
                fr: "10-15 kg"
            },
        },
        explanation: {
            en: "The ideal weight gain during pregnancy is around 10-15 kg to ensure both the mother's and baby's health.",
            fr: "Le gain de poids idéal pendant la grossesse est d'environ 10 à 15 kg pour assurer la santé de la mère et du bébé."
        },
        explanationImage: "https://example.com/pregnancy_weight_gain.jpg",
        answer: "choiceD",
        relatedCategory: mockCategoryId
    }
    const mockQuestionData = {
        question: {
            en: "What is the ideal weight gain during pregnancy?",
            fr: "Quel est le gain de poids idéal pendant la grossesse?"
        },
        choices: {
            choiceA: {
                en: "10-15 kg",
                fr: "10-15 kg"
            },
            choiceB: {
                en: "5-10 kg",
                fr: "5-10 kg"
            },
            choiceC: {
                en: "15-20 kg",
                fr: "15-20 kg"
            },
            choiceD: {
                en: "20-25 kg",
                fr: "20-25 kg"
            },
        },
        explanation: {
            en: "The ideal weight gain during pregnancy is around 10-15 kg to ensure both the mother's and baby's health.",
            fr: "Le gain de poids idéal pendant la grossesse est d'environ 10 à 15 kg pour assurer la santé de la mère et du bébé."
        },
        explanationImage: "https://example.com/pregnancy_weight_gain.jpg",
        answer: "choiceA",
        relatedCategory: mockCategoryId,
        createdAt: new Date(),
        updatedAt: new Date()
    }

    const mockQuizQuestionId = new Types.ObjectId().toHexString()


    beforeEach(() => {
        (isDashboardUser as jest.Mock).mockImplementation((req, res, next) => {
            req.user = { role: 'Admin' }
            next()
        })
    })

    it('should create a new Quiz Question', async () => {
        (adminQuestionRepo.create as jest.Mock).mockResolvedValueOnce({
            _id: mockQuizQuestionId,
            ...mockQuestionData
        })

        const response = await request(app)
            .post('/api/v1/admin/quiz/addQuestion')
            .send(mockQuestionData)

        expect(response.body).toEqual({
            data: {
                _id: mockQuizQuestionId,
                ...mockQuestionData,
                createdAt: expect.any(String),
                updatedAt: expect.any(String)
            },
            statusCode: "200",
            message: "Question created successfully"
        })
    })

    it("should fail update a quiz question that doesn't exist", async () => {
        const response = await request(app)
            .put(`/api/v1/admin/quiz/updateQuestion/${randomQuestionId}`)
            .send(updatedMockQuestionData)

        expect(response.status).toBe(404)
        expect(response.body).toEqual({
            message: "Could not found the question",
            statusCode: "404"
        })
    })

    it('should fail to find a quiz question that does not exist', async () => {
        (adminQuestionRepo.findById as jest.Mock).mockResolvedValueOnce(null)
        const response = await request(app)
            .get(`/api/v1/admin/quiz/getOneQuestion/${randomQuestionId}`)

        expect(response.status).toBe(404)
        expect(response.body).toEqual({
            statusCode: "404",
            message: "Question of given id is not found"
        })
    })


    it('should delete a quiz question', async () => {
        (adminQuestionRepo.findById as jest.Mock).mockResolvedValueOnce({ _id: mockQuizQuestionId, ...mockQuestionData });
        (adminQuestionRepo.deleteById as jest.Mock).mockResolvedValueOnce({
            _id: mockQuizQuestionId,
            ...mockQuestionData
        })

        const response = await request(app)
            .delete(`/api/v1/admin/quiz/deleteQuestion/${mockQuizQuestionId}`)

        expect(response.status).toBe(200)
        expect(response.body).toEqual({
            "statusCode": "200",
            "message": "Question found and deleted"
        })
    })

    const updatedMockQuestionData = {
        question: {
            en: "What is the ideal weight gain during pregnancy? - Updated",
            fr: "Quel est le gain de poids idéal pendant la grossesse, - Updated?"
        },
        choices: {
            choiceA: {
                en: "10-15 kg",
                fr: "10-15 kg"
            },
            choiceB: {
                en: "5-10 kg",
                fr: "5-10 kg"
            },
            choiceC: {
                en: "15-25 kg",
                fr: "15-25 kg"
            },
            choiceD: {
                en: "20-25 kg",
                fr: "20-25 kg"
            },
        },
        explanation: {
            en: "The ideal weight gain during pregnancy is around 10-15 kg to ensure both the mother's and baby's health.",
            fr: "Le gain de poids idéal pendant la grossesse est d'environ 10 à 15 kg pour assurer la santé de la mère et du bébé."
        },
        explanationImage: "https://example.com/pregnancy_weight_gain.jpg",
        answer: "choiceD",
        relatedCategory: mockCategoryId
    }

    it('should update a quiz question', async () => {
        (adminQuestionRepo.findById as jest.Mock).mockResolvedValueOnce({ _id: mockQuizQuestionId, ...mockQuestionData });
        (adminQuestionRepo.updateInfo as jest.Mock).mockResolvedValueOnce({ _id: mockQuizQuestionId, ...updatedMockQuestionData })

        const response = await request(app)
            .put(`/api/v1/admin/quiz/updateQuestion/${mockQuizQuestionId}`)
            .send(updatedMockQuestionData)

        expect(response.status).toBe(200)
        expect(response.body).toEqual({
            data: {
                _id: mockQuizQuestionId,
                ...updatedMockQuestionData,
                createdAt: expect.any(String),
                updatedAt: expect.any(String)
            },
            message: 'Question updated',
            statusCode: '200'
        })
    })

    it('should find a quiz question', async () => {
        (adminQuestionRepo.findById as jest.Mock).mockResolvedValueOnce({ _id: mockQuizQuestionId, ...mockQuestionData })

        const response = await request(app)
            .get(`/api/v1/admin/quiz/getOneQuestion/${mockQuizQuestionId}`)

        expect(response.status).toBe(200)
        expect(response.body).toEqual({
            data: {
                _id: mockQuizQuestionId,
                ...mockQuestionData,
                createdAt: expect.any(String),
                updatedAt: expect.any(String)
            },
            statusCode: "200",
            message: "Question Found"
        })
    })

    it('should find all quiz question', async () => {
        (adminQuestionRepo.findAllQuestions as jest.Mock).mockResolvedValueOnce([{ _id: mockQuizQuestionId, ...mockQuestionData }])

        const response = await request(app)
            .get("/api/v1/admin/quiz/getAllQuestions")

        expect(response.status).toBe(200)
        expect(response.body).toEqual({
            data: [{
                _id: mockQuizQuestionId,
                ...mockQuestionData,
                createdAt: expect.any(String),
                updatedAt: expect.any(String)
            }],
            statusCode: "200",
            message: "All Questions found"
        })
    })

    it('should find a quiz question by category', async () => {
        (adminQuestionRepo.findByCategory as jest.Mock).mockResolvedValueOnce([{ _id: mockQuizQuestionId, ...mockQuestionData }])

        const response = await request(app)
            .get(`/api/v1/admin/quiz/getQuestionByCategory/${mockCategoryId}`)

        expect(response.status).toBe(200)
        expect(response.body).toEqual({
            data: [{
                _id: mockQuizQuestionId,
                ...mockQuestionData,
                createdAt: expect.any(String),
                updatedAt: expect.any(String)
            }],
            statusCode: "200",
            message: "Question of given category is found"
        })
    })

    it('should fail to create a new Quiz Question due to validation error', async () => {

        const response = await request(app)
            .post('/api/v1/admin/quiz/addQuestion')
            .send(invalidMockQuestionData)

        expect(response.status).toBe(400)
        expect(response.body).toEqual({
            message: "choices.choiceB is required",
            statusCode: "400",
        })
    })

    it('should fail to delete a quiz question that does not exist', async () => {

        const response = await request(app)
            .delete(`/api/v1/admin/quiz/deleteQuestion/${randomQuestionId}`)
        expect(response.status).toBe(404)
        expect(response.body).toEqual({
            statusCode: "404",
            message: 'Question of given id is not found'
        })
    })


    it("should fail update a quiz question because of invalid field", async () => {
        (adminQuestionRepo.findById as jest.Mock).mockResolvedValueOnce({ _id: mockQuizQuestionId, ...mockQuestionData });
        (adminQuestionRepo.updateInfo as jest.Mock).mockResolvedValueOnce({ _id: mockQuizQuestionId, ...updatedInvalidMockQuestionData })

        const response = await request(app)
            .put(`/api/v1/admin/quiz/updateQuestion/${mockQuizQuestionId}`)
            .send(updatedInvalidMockQuestionData)

        expect(response.status).toBe(400)
        expect(response.body).toEqual({
            message: "choices.choiceC.en must be a string",
            statusCode: "400"
        })
    })




})