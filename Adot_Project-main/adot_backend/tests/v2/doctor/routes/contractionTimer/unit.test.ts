import request from 'supertest'
import app from '../../../../setup'
import contractionRepo from '../../../../../src/v2/doctor/repositories/contractionRepo'
import { isAuthorizedDoctor } from '../../../../../src/middlewares/doctor/authorization'
import { Types } from 'mongoose'

jest.mock('../../../../../src/v2/doctor/repositories/contractionRepo', () => ({
  findAllByUser: jest.fn(),
}))

const userId = new Types.ObjectId()
const doctorId = new Types.ObjectId()

describe('Doctor Contraction Timer Route', () => {
    beforeEach(() => {
        (isAuthorizedDoctor as jest.Mock).mockImplementation((req, res, next) => {
            req.user = { _id: doctorId }
            next()
        })
    })

    it('should get all contraction timers by user', async () => {
        const mockCts = [
            {
                _id: new Types.ObjectId(),
                userId: userId,
                sessions: [
                    {
                        startTime: new Date('2024-02-27T08:00:00.000Z'),
                        endTime: new Date('2024-02-27T08:30:00.000Z'),
                        contractions: [
                            {
                                startTime: new Date('2024-02-27T08:05:00.000Z'),
                                endTime: new Date('2024-02-27T08:07:00.000Z'),
                            },
                            {
                                startTime: new Date('2024-02-27T08:10:00.000Z'),
                                endTime: new Date('2024-02-27T08:12:00.000Z'),
                            },
                        ],
                        totalContractions: 2,
                        averageDuration: 120000,
                    },
                ],
            },
        ];

        (contractionRepo.findAllByUser as jest.Mock).mockResolvedValueOnce(mockCts)

        const response = await request(app).get(`/api/v2/doctor/contraction/${userId}`)

        const expectedBody = {
            statusCode: '200',
            message: 'Ct found',
            data: mockCts.map((ct) => ({
                _id: ct._id.toHexString(),
                userId: userId.toHexString(),
                startTime: '2024-02-27T08:00:00.000Z',
                endTime: '2024-02-27T08:30:00.000Z',
                contractions: [
                    { startTime: '2024-02-27T08:05:00.000Z', endTime: '2024-02-27T08:07:00.000Z' },
                    { startTime: '2024-02-27T08:10:00.000Z', endTime: '2024-02-27T08:12:00.000Z' },
                ],
                totalContractions: 2,
                averageDuration: 120000,
            })),
        }

        expect(response.status).toBe(200)
        expect(response.body).toEqual(expectedBody)
    })

    it('should return 500 when an error occurs while fetching contraction timers', async () => {
        const errorMessage = 'Internal Server Error';
        (contractionRepo.findAllByUser as jest.Mock).mockRejectedValueOnce(new Error(errorMessage))

        const response = await request(app).get(`/api/v2/doctor/contraction/${userId}`)

        expect(response.status).toBe(500)
        expect(response.body).toEqual({ message: errorMessage , statusCode: "500"})
    })
    it('should return 404 when no contraction timers are found for the user', async () => {
        (contractionRepo.findAllByUser as jest.Mock).mockResolvedValueOnce([])
    
        const response = await request(app).get(`/api/v2/doctor/contraction/${userId}`)
    
        expect(response.status).toBe(200)
        expect(response.body).toEqual({ message: 'Ct found', data: [], statusCode: "200"})
    })
      
    
})
