import request from 'supertest'
import { Types } from 'mongoose'
import { isAuthorized } from '../../../../../../src/middlewares/user/authorization'
import app from '../../../../../setup'
import sugarRepo from '../../../../../../src/v1/user/repository/sugarRepo'
import userRepo from '../../../../../../src/v1/user/repository/userRepo'

jest.mock('../../../../../../src/middlewares/loggingMiddleware/logMiddleware', () => ({
    loggerMiddleware: jest.fn(),
}))

const userId = new Types.ObjectId()
const mockSlId =  new Types.ObjectId()
const mockTrimester = 2

describe('Blood Sugar Routes', () => {
    beforeEach(() => {
        (isAuthorized as jest.Mock).mockImplementation((req, res, next) => {
            req.user = { _id: userId }
            next()
        });
        (userRepo.calculateWeekAndTrimester as jest.Mock).mockResolvedValue({ trimester: mockTrimester })

    })

    it('should create a new blood sugar entry', async () => {
        const mockUser = {
            _id: userId,
            isDiabetic: true,
        }
        const mockBloodSugarLevel = 100
        const mockBloodSugarData = {
            alertFlag: 'Normal',
            ranges: {
                min: 80,
                max: 120,
            },
        }
        const mockCreatedSugar = {
            _id: mockSlId.toHexString(),
            userId: userId.toHexString(), 
            unit: 'mg/dL',
            value: mockBloodSugarLevel,
            flag: mockBloodSugarData.alertFlag,
            min: mockBloodSugarData.ranges.min,
            max: mockBloodSugarData.ranges.max,
            createdAt: new Date().toISOString(),
        };
        
        (userRepo.findById as jest.Mock).mockResolvedValueOnce(mockUser);
        (userRepo.calculateWeekAndTrimester as jest.Mock).mockResolvedValueOnce({ trimester: mockTrimester });
        (sugarRepo.create as jest.Mock).mockResolvedValueOnce(mockCreatedSugar)

        const response = await request(app)
            .post('/api/v1/sugar/create')
            .send({
                unit: 'mg/dL',
                bloodSugarLevel: mockBloodSugarLevel,
                createdAt: new Date(),
            })

        expect(response.status).toBe(200) 
        expect(response.body.message).toBe('Sugar created successfully') 
        expect(response.body.data).toEqual(mockCreatedSugar) 
    })

    it('should get a blood sugar entry by ID', async () => {
        const mockUser = {
            _id: userId,
            isDiabetic: true,
        }

        const mockSugarData = {
            _id: mockSlId,
            userId: userId,
            unit: 'mg/dL',
            value: 100,
            flag: 'Normal',
            min: 80,
            max: 120,
            createdAt: new Date().toISOString(),
        };

        (userRepo.findById as jest.Mock).mockResolvedValueOnce(mockUser);
        (sugarRepo.findById as jest.Mock).mockResolvedValueOnce(mockSugarData)

        const response = await request(app).get(`/api/v1/sugar/${mockSlId}`)

        expect(response.status).toBe(200)
        expect(response.body.message).toBe('Sugar found')
        expect(response.body.data).toEqual({
            ...mockSugarData,
            _id: mockSlId.toHexString(), 
            userId: userId.toHexString(), 
            createdAt: mockSugarData.createdAt, 
        })
    })

    it('should get all blood sugar entries', async () => {
        const mockUser = {
            _id: userId,
            isDiabetic: true,
        }

        const mockSugarEntries = [
            {
                _id: new Types.ObjectId(),
                userId: userId,
                unit: 'mg/dL',
                value: 100,
                flag: 'Normal',
                min: 80,
                max: 120,
                createdAt: new Date().toISOString(),
            },
        ];

        (userRepo.findById as jest.Mock).mockResolvedValueOnce(mockUser);
        (sugarRepo.findAllByUser as jest.Mock).mockResolvedValueOnce(mockSugarEntries)

        const response = await request(app).get('/api/v1/sugars')

        expect(response.status).toBe(200)
        expect(response.body.message).toBe('Sugars found')
        expect(response.body.data).toEqual(
            expect.arrayContaining(
                mockSugarEntries.map((entry) => ({
                    ...entry,
                    _id: entry._id.toHexString(), 
                    userId: userId.toHexString(), 
                    createdAt: entry.createdAt, 
                }))
            )
        )
    })

    it('should update a blood sugar entry by ID', async () => {
        const updatedSugarData = {
            _id: mockSlId.toHexString(), 
            userId: userId.toHexString(), 
            unit: 'mg/dL',
            value: 120, 
            flag: 'High', 
            min: 90,
            max: 140,
            createdAt: new Date().toISOString(),
        };
    
        (sugarRepo.update as jest.Mock).mockResolvedValueOnce(updatedSugarData)
    
        const response = await request(app)
            .put(`/api/v1/sugar/update/${mockSlId}`)
            .send({
                unit: updatedSugarData.unit,
                bloodSugarLevel: updatedSugarData.value,
                bloodSugarData: {
                    alertFlag: updatedSugarData.flag,
                    ranges: {
                        min: updatedSugarData.min,
                        max: updatedSugarData.max
                    }
                },
                createdAt: updatedSugarData.createdAt
            })
            expect(response.status).toBe(200)
            expect(sugarRepo.update).toHaveBeenCalledWith(mockSlId, {
                createdAt:updatedSugarData.createdAt,
                unit: updatedSugarData.unit,
                value: updatedSugarData.value,
                flag: updatedSugarData.flag,
                min: 70,
                max: 110,
            })
        })
    })
    
    it('should delete a blood sugar entry by ID', async () => {
        const mockResponse = {
            statusCode: '200',
            message: 'Sugar deleted successfully',
        };

        (sugarRepo.deleteById as jest.Mock).mockResolvedValueOnce(mockResponse)

        const response = await request(app).delete(`/api/v1/sugar/delete/${mockSlId}`)

        expect(response.status).toBe(200) 
        expect(sugarRepo.deleteById).toHaveBeenCalledWith(mockSlId) 
        expect(response.body).toEqual(mockResponse) 
    })

    it('should get blood sugar graph data', async () => {
        const mockResponse = [
            {
                month: 1,
                day: 15,
                averageValue: 100,
            },
            {
                month: 1,
                day: 16,
                averageValue: 105,
            },
        ];

        (sugarRepo.computeAggregate as jest.Mock).mockResolvedValueOnce(mockResponse)

        const requestBody = {
            month: 1,
            year: 2024,
        }

        const response = await request(app)
            .post('/api/v1/graph/sugar')
            .send(requestBody)

        expect(response.status).toBe(200) 
        expect(sugarRepo.computeAggregate).toHaveBeenCalled() 
        expect(response.body.message).toBe('Graph data') 
        expect(response.body.data).toEqual(mockResponse)
    })
