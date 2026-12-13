import { Types } from 'mongoose'
import request from 'supertest'
import { isDashboardUser } from '../../../../../src/middlewares/dashboard/authorization'
import { fuzzySearchAdmins, fuzzySearchUsers } from '../../../../../src/v1/admin/controllers/adminUserController'
import { UserRole } from '../../../../../src/v1/admin/model/adminUserModel'
import userAdminRepo from '../../../../../src/v1/user/repository/userAdminRepo'
import app from '../../../../setup'
import { createAdminTokens as mockCreateAdminTokens } from '../../../../../src/auth/authUtils'
// import resetRepo from '../../../../../src/v1/user/repository/resetRepo'

jest.mock('../../../../../src/middlewares/dashboard/authorization')
jest.mock('../../../../../src/v1/admin/controllers/adminUserController', () => ({
  fuzzySearchAdmins: jest.fn(),
  fuzzySearchUsers: jest.fn()
}))
jest.mock('../../../../../src/auth/authUtils', () => ({
  createAdminTokens: jest.fn()
}))

jest.mock('../../../../../src/v1/user/repository/userAdminRepo', () => ({
  userAdminRepo: jest.fn()
}))

jest.mock('../../../../../src/v1/user/repository/userAdminRepo', () => ({
  resetRepo: jest.fn()
}))




const id = new Types.ObjectId()

describe('Admin Routes', () => {
  const mockUserId = new Types.ObjectId().toHexString()
  const mockUser = {
    firstName: "Tigi",
    lastName: "Yitayew",
    email: "test@gmail.com",
    isActive: true,
    isVerified: true,
    role: UserRole.SuperAdmin,
    createdAt: new Date("2023-01-01T00:00:00Z"),
    updatedAt: new Date("2023-01-01T00:00:00Z"),
  }



  beforeEach(() => {
    (isDashboardUser as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { role: 'Admin' }
      next()
    })
  })

  it('should return search results for dashboard users', async () => {
    const searchTerm = 'Ruth'
    const mockSearchResults = [{ id: id, query: 'Ruth' }];

    (fuzzySearchAdmins as jest.Mock).mockResolvedValueOnce(mockSearchResults)

    const response = await request(app)
      .get('/api/v1/admin/dashboard/users/search')
      .query({ keyword: searchTerm })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      message: "Admin users  found",
      statusCode: "200"
    })
  })

  it('should return search results for mobile users', async () => {
    const searchTerm = 'Tigist'
    const mockSearchResults = [{ id: id, query: 'Tigist' }];

    (fuzzySearchUsers as jest.Mock).mockResolvedValueOnce(mockSearchResults)

    const response = await request(app)
      .get('/api/v1/admin/mobile/users/search')
      .query({ query: searchTerm })

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      message: "Users  found",
      statusCode: "200"
    })
  })

  it('should return the profile of the logged-in admin', async () => {

      (userAdminRepo.findPrivateProfileById as jest.Mock).mockResolvedValueOnce({ _id: mockUserId, ...mockUser })
    const response = await request(app)
      .get('/api/v1/admin/profile')
      .set('Authorization', 'Bearer mockToken')

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: "200",
      message: "success",
      data: {
        user: {
          _id: mockUserId, ...mockUser, createdAt: expect.any(String),
          updatedAt: expect.any(String)
        }
      }
    })
  })

  it('should return authentication error if bearer token is not set', async () => {
    const response = await request(app)
      .get('/api/v1/admin/profile')

    expect(response.status).toBe(400)
    expect(response.body).toEqual({
      statusCode: "400",
      message: "User could not be found",
    })
  })

  it('should update the profile of the logged-in admin', async () => {
    const mockId = new Types.ObjectId().toHexString()
    const mockUser = {
      firstName: 'John',
      lastName: 'Doe',
      email: 'johndoe@example.com',
      isActive: true,
      isVerified: false,
      role: 'Super Admin',
      createdAt: new Date(),
      updatedAt: new Date(),
      password: 'mockPassword'
    }

    const updatedUser = {
      ...mockUser,
      firstName: 'Jane',
      lastName: 'Smith', 
    };


    (userAdminRepo.findPrivateProfileById as jest.Mock).mockResolvedValueOnce({ _id: mockId, ...mockUser });
    (userAdminRepo.updateInfo as jest.Mock).mockResolvedValueOnce({_id:mockId, ...updatedUser})
    const response = await request(app)
      .put('/api/v1/admin/profile/update')
      .set('Authorization', 'Bearer mockToken2')
      .send(updatedUser)

    expect(response.status).toBe(200)
    expect(response.body).toEqual({
      statusCode: '200',
      message: 'Profile updated',
      data: {
        _id: mockId, ...updatedUser, createdAt: expect.any(String),
        updatedAt: expect.any(String)
},
    })

})

  it('should login successfully with correct email and password', async () => {
    const mockUser = {
      _id: mockUserId,
      firstName: 'John',
      lastName: 'Doe',
      email: 'johndoe@example.com',
      isActive: true,
      isVerified: true,
      role: 'Super Admin',
      password: '$2b$10$h7s8p3qmqiPwkEGbTXPbJerLI.g/9kOgSG2068o4FvyIOM7DH8o6u',
      unHashedPassword: '1234'
    };
    (userAdminRepo.findByEmail as jest.Mock).mockResolvedValueOnce(mockUser);
    (mockCreateAdminTokens as jest.Mock).mockResolvedValueOnce({
        accessToken: 'mockAccessToken',
        refreshToken: 'mockRefreshToken',
      })
    const response = await request(app)
      .post('/api/v1/admin/login')
      .send({ email: mockUser.email, password: mockUser.unHashedPassword })
    expect(response.status).toBe(200)
    expect(response.body).toHaveProperty('statusCode', '200')
    expect(response.body).toHaveProperty('message', 'Login Success')
    expect(response.body).toHaveProperty('data.user._id', mockUserId)
    expect(response.body).toHaveProperty('data.tokens.accessToken')
    expect(response.body).toHaveProperty('data.tokens.refreshToken')
    expect(response.body).toHaveProperty('data.profile.firstName', 'John')
    expect(response.body).toHaveProperty('data.profile.lastName', 'Doe')
    expect(response.body).toHaveProperty('data.profile.email', 'johndoe@example.com')
    expect(response.body).toHaveProperty('data.profile.role', 'Super Admin')
  })

  it('should return authentication failure with incorrect password', async () => {
    const mockUser = {
      _id: mockUserId,
      firstName: 'John',
      lastName: 'Doe',
      email: 'johndoe@example.com',
      isActive: true,
      isVerified: true,
      role: 'Super Admin',
      password: '$2b$10$h7s8p3qmqiPwkEGbTXPbJerLI.g/9kOgSG2068o4FvyIOM7DH8o6u',
      unHashedPassword: '1234'
    };
    (userAdminRepo.findByEmail as jest.Mock).mockResolvedValueOnce(mockUser);
      (mockCreateAdminTokens as jest.Mock).mockResolvedValueOnce({
        accessToken: 'mockAccessToken',
        refreshToken: 'mockRefreshToken',
      })
    const response = await request(app)
      .post('/api/v1/admin/login')
      .send({ email: mockUser.email, password: 'incorrectpassword' })
    expect(response.status).toBe(401)
    expect(response.body).toHaveProperty('message', 'Authentication failure')
  })

  it('should return authentication failure with incorrect email', async () => {
    (userAdminRepo.findByEmail as jest.Mock).mockResolvedValueOnce(null);
    (mockCreateAdminTokens as jest.Mock).mockResolvedValueOnce({
      accessToken: 'mockAccessToken',
      refreshToken: 'mockRefreshToken',
    })
    const response = await request(app)
      .post('/api/v1/admin/login')
      .send({ email:'wrongEmail', password: 'incorrectpassword' })
    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User not registered')
  })

  it('should return authentication failure with inactive user', async () => {
    const mockUser = {
      _id: mockUserId,
      firstName: 'John',
      lastName: 'Doe',
      email: 'johndoe@example.com',
      isActive: false,
      isVerified: true,
      role: 'Super Admin',
      password: '$2b$10$h7s8p3qmqiPwkEGbTXPbJerLI.g/9kOgSG2068o4FvyIOM7DH8o6u',
      unHashedPassword: '1234'
    };
    (userAdminRepo.findByEmail as jest.Mock).mockResolvedValueOnce(mockUser);
    (mockCreateAdminTokens as jest.Mock).mockResolvedValueOnce({
      accessToken: 'mockAccessToken',
      refreshToken: 'mockRefreshToken',
    })
    const response = await request(app)
      .post('/api/v1/admin/login')
      .send({ email: mockUser.email, password: mockUser.unHashedPassword })
    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User is no longer active')
  })

  it('should return authentication failure with unverified user', async () => {
    const mockUser = {
      _id: mockUserId,
      firstName: 'John',
      lastName: 'Doe',
      email: 'johndoe@example.com',
      isActive: true,
      isVerified: false,
      role: 'Super Admin',
      password: '$2b$10$h7s8p3qmqiPwkEGbTXPbJerLI.g/9kOgSG2068o4FvyIOM7DH8o6u',
      unHashedPassword: '1234'
    };
    (userAdminRepo.findByEmail as jest.Mock).mockResolvedValueOnce(mockUser);
    (mockCreateAdminTokens as jest.Mock).mockResolvedValueOnce({
      accessToken: 'mockAccessToken',
      refreshToken: 'mockRefreshToken',
    })
    const response = await request(app)
      .post('/api/v1/admin/login')
      .send({ email: mockUser.email, password: mockUser.unHashedPassword })
    expect(response.status).toBe(400)
    expect(response.body).toHaveProperty('message', 'User not verified')
  })

  // it('should change password successfully with valid reset token', async () => {
  //   const mockUser = {
  //     _id: mockUserId,
  //     firstName: 'John',
  //     lastName: 'Doe',
  //     email: 'johndoe@example.com',
  //     isActive: true,
  //     isVerified: true,
  //     role: 'Super Admin',
  //     password: '$2b$10$h7s8p3qmqiPwkEGbTXPbJerLI.g/9kOgSG2068o4FvyIOM7DH8o6u',
  //     unHashedPassword: '1234'
  //   }

  //   const mockToken = {
  //     _id: 'mockTokenId',
  //     email: 'johndoe@example.com',
  //     resetToken: 'mockResetToken',
  //     expirationTime: new Date('2024-04-30T23:59:59Z'),
  //   };

  // (userAdminRepo.findByEmail as jest.Mock).mockResolvedValueOnce(mockUser);

  //  ( resetRepo.checkTokenValidity as jest.Mock).mockResolvedValueOnce(mockToken)

  //    const response = await request(app)
  //     .post('/api/v1/admin/change-password')
  //     .send({ resetToken: mockToken.resetToken, newPassword: 'newPassword' })

  //   expect(response.status).toBe(200)
  //   expect(response.body).toEqual({ statusCode: '200', message: 'Password updated', data: {} })
  //   expect(mockUser.password).toBeDefined()
  // })

})



