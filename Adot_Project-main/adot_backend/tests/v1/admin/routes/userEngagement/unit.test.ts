import request from 'supertest'
import app from '../../../../setup' 
import toolUsersRepo from '../../../../../src/v1/user/repository/toolUsersRepo'
import { isDashboardUser } from '../../../../../src/middlewares/dashboard/authorization'
import userRepo from '../../../../../src/v1/user/repository/userRepo'
import activeUsersRepo from '../../../../../src/v1/admin/repository/adminActiveUsersRepo'
import adminActiveUsersRepo from '../../../../../src/v1/admin/repository/adminActiveUsersRepo'

describe('Tool Users Route', () => {
  beforeEach(() => {
    (isDashboardUser as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { role: 'Admin' }
      next()
    })
  })
  it('should successfully retrieve tool user counts for a time frame', async () => {
    const mockQueryParams = {
      startDate: '2024-01-01',
      endDate: '2024-01-31',
      toolName: 'Chat',
    }

    jest.spyOn(toolUsersRepo, 'countUniqueUsersByDateAndTool').mockResolvedValueOnce(10) 

    const response = await request(app)
      .get('/api/v1/admin/tool-users')
      .query(mockQueryParams)
    expect(response.status).toBe(200)
    expect(response.body.message).toBe(`Unique Tool Users count for ${mockQueryParams.toolName} in Time Frame`)
    expect(response.body.data).toEqual({ count: 10 }) 
  })

  it('should handle missing query parameters', async () => {
    const response = await request(app)
      .get('/api/v1/admin/tool-users')

    expect(response.status).toBe(500) 
  })

  it('should handle server errors', async () => {
    jest.spyOn(toolUsersRepo, 'countUniqueUsersByDateAndTool').mockRejectedValueOnce(new Error('Mock Error'))

    const mockQueryParams = {
      startDate: '2024-01-01',
      endDate: '2024-01-31',
      toolName: 'Chat',
    }

    const response = await request(app)
      .get('/api/v1/admin/tool-users')
      .query(mockQueryParams)

    expect(response.status).toBe(500) 
  })
  
  it('should handle invalid tool name', async () => {
    const mockQueryParams = {
      startDate: '2024-01-01',
      endDate: '2024-01-31',
      toolName: 'InvalidTool', 
    }

    const response = await request(app)
      .get('/api/v1/admin/tool-users')
      .query(mockQueryParams)

    expect(response.status).toBe(400)
    
  })

  it('should successfully retrieve the count of registered users for a time frame', async () => {
    const mockQueryParams = {
      startDate: '2024-01-01',
      endDate: '2024-01-31',
    }

    jest.spyOn(userRepo, 'findAllTimeBoundRegisteredUsers').mockResolvedValueOnce(50) // Mocking 50 as the count

    const response = await request(app)
      .get('/api/v1/admin/time-bound-registered-users')
      .query(mockQueryParams)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Active registered in Time Frame')
    expect(response.body.data).toEqual({ count: 50 }) // Expecting the count to be 50 based on our mock
  })

  it('should handle missing query parameters', async () => {
    const response = await request(app)
      .get('/api/v1/admin/time-bound-registered-users')
    expect(response.status).toBe(400)
  })
  it('should successfully retrieve the count of active users for a time frame', async () => {
    const mockQueryParams = {
      startDate: '2024-01-01',
      endDate: '2024-01-31',
    }

    jest.spyOn(activeUsersRepo, 'findAllTimeBoundActiveUsers').mockResolvedValueOnce(50)

    const response = await request(app)
      .get('/api/v1/admin/time-bound-users')
      .query(mockQueryParams)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Active Users in Time Frame')
    expect(response.body.data).toEqual({ count: 50 }) 
  })
  it('should handle missing query parameters', async () => {
    const response = await request(app)
      .get('/api/v1/admin/time-bound-users')
    expect(response.status).toBe(400)
    expect(response.body.message).toBe('Start date and end date are required')
  })

  it('should successfully retrieve active users with last active date', async () => {
    const mockQueryParams = {
      pageNumber: '1',
      limit: '10',
      sortBy: 'lastActive',
      sortOrder: 'desc',
      status: 'Active',
      keyword: 'John', 
    }

    jest.spyOn(adminActiveUsersRepo, 'findFilteredAndSortedWithLastActive').mockResolvedValueOnce({
      users: [{ id: '1', firstName: 'John', lastName: 'Doe', lastActive: '2024-03-25T12:00:00.000Z' }],
      count: 1,
    })

    const response = await request(app)
      .get('/api/v1/admin/get-all-active-users')
      .query(mockQueryParams)

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Users found')
    expect(response.body.data).toEqual({
      users: [{ id: '1', firstName: 'John', lastName: 'Doe', lastActive: '2024-03-25T12:00:00.000Z' }],
      count: 1,
    })
  })

})
