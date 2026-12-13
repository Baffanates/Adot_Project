import request from 'supertest'
import { Types } from 'mongoose'
import { isAuthorized } from '../../../../../src/middlewares/user/authorization'
import app from '../../../../setup'
import questionRepo from '../../../../../src/v1/user/repository/quizCategoryRepo'

jest.mock('../../../../../src/middlewares/loggingMiddleware/logMiddleware', () => ({
    loggerMiddleware: jest.fn(),
}))

const userId = new Types.ObjectId()
const mockCategoryId = new Types.ObjectId().toHexString()
const mockCategoryData = {
    titles: {
        en: 'Health and Wellness',
        fr: 'Santé et bien-être',
    },
    imageUrl: 'https://example.com/health_wellness_image.jpg',
    createdAt: new Date(),
    updatedAt: new Date()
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


describe('Quiz access by user routes', () => {
    beforeEach(() => {
        (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
            req.user = userId
            next()
        })
    })

    it('should find a random quiz category', async () => {
        (questionRepo.getRandomCategory as jest.Mock).mockResolvedValueOnce({ _id: mockCategoryId, ...mockCategoryData })

        const response = await request(app)
            .get('/api/v1/quiz/getRandomCategory')

        expect(response.status).toBe(200)
        expect(response.body).toEqual({
            data: {
                _id: mockCategoryId,
                ...mockCategoryData,
                createdAt: expect.any(String),
                updatedAt: expect.any(String)
            },
            statusCode: "200",
            message: "Random category"
        })
    })

    it('should find a random questions of a category', async () => {
        (questionRepo.getRandomQuestionsByCategory as jest.Mock).mockResolvedValueOnce([{ _id: mockQuizQuestionId, ...mockQuestionData }])

        const response = await request(app)
            .get(`/api/v1/quiz/question/category/${mockCategoryId}`)

        expect(response.status).toBe(200)
        expect(response.body).toEqual({
            data: [{
                _id: mockQuizQuestionId,
                ...mockQuestionData,
                createdAt: expect.any(String),
                updatedAt: expect.any(String)
            }],
            statusCode: "200",
            message: "Random questions for the quiz",
        })
    })
})