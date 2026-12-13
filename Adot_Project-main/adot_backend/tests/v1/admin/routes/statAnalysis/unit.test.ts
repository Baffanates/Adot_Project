import request from 'supertest'
import app from '../../../../setup' 
import { isDashboardUser } from '../../../../../src/middlewares/dashboard/authorization'
import statRepo from '../../../../../src/v1/admin/repository/adminStatRepo'
import categoryRepo from '../../../../../src/v1/admin/repository/adminCategoryRepo'
import * as helpers from '../../../../../src/helpers'
import userRepo from '../../../../../src/v1/user/repository/userRepo'
import topicRepo from '../../../../../src/v1/admin/repository/adminTopicRepo'
import insightsRepo from '../../../../../src/v1/admin/repository/adminInsightsRepo'
import activeUsersRepo from '../../../../../src/v1/admin/repository/adminActiveUsersRepo'
import { generateDateRange, mergeDateRangeWithActualStats, diffPercentage, calculatePercentageGrowth } from '../../../../../src/helpers'
import telegramActiveUsersRepo from '../../../../../src/v1/admin/repository/adminTelegramActiveUsersRepo'

jest.mock('../../../../../src/helpers', () => ({
  ...jest.requireActual('../../../../../src/helpers'),
  generateDateRange: jest.fn(),
  mergeDateRangeWithActualStats: jest.fn(),
  diffPercentage: jest.fn(),
  calculatePercentageGrowth: jest.fn(),
}))
const mockData = [
  { _id: '2024-01-01', count: 5 },
  { _id: '2024-01-02', count: 10 },
  { _id: '2024-01-03', count: 0 },
  { _id: '2024-01-04', count: 0 },
  { _id: '2024-01-05', count: 0 },
  { _id: '2024-01-06', count: 0 },
  { _id: '2024-01-07', count: 0 },
  { _id: '2024-01-08', count: 0 },
  { _id: '2024-01-09', count: 0 },
  { _id: '2024-01-10', count: 0 },
  { _id: '2024-01-11', count: 0 },
  { _id: '2024-01-12', count: 0 },
  { _id: '2024-01-13', count: 0 },
  { _id: '2024-01-14', count: 0 },
  { _id: '2024-01-15', count: 0 },
  { _id: '2024-01-16', count: 0 },
  { _id: '2024-01-17', count: 0 },
  { _id: '2024-01-18', count: 0 },
  { _id: '2024-01-19', count: 0 },
  { _id: '2024-01-20', count: 0 },
  { _id: '2024-01-21', count: 0 },
  { _id: '2024-01-22', count: 0 },
  { _id: '2024-01-23', count: 0 },
  { _id: '2024-01-24', count: 0 },
  { _id: '2024-01-25', count: 0 },
  { _id: '2024-01-26', count: 0 },
  { _id: '2024-01-27', count: 0 },
  { _id: '2024-01-28', count: 0 },
  { _id: '2024-01-29', count: 0 },
  { _id: '2024-01-30', count: 0 },
  { _id: '2024-01-31', count: 0 },
  { _id: '2024-02-01', count: 0 }
]
describe('Admin Data Count Route', () => {
  beforeEach(() => {
    (isDashboardUser as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { role: 'Admin' }
      next()
    })
  })

  it('should return stat counts for dashboard user', async () => {
    const mockCounts = {
      usersCount: 100,
      totalInsightCount: 50,
      archivedInsightCount: 10,
      totalTopicCount: 200,
      archivedTopicCount: 20,
      totalCategoryCount: 30,
      archivedCategoryCount: 5,
    };

    (statRepo.findStatCount as jest.Mock).mockResolvedValueOnce(mockCounts)

    const response = await request(app)
      .get('/api/v1/admin/data/count')

    expect(response.status).toBe(200)

    expect(response.body).toEqual({
      message: 'Counts found',
      statusCode: '200',
      data: mockCounts,
    })
  })
  

it('should return user counts by number of children', async () => {
    const mockCounts = {
      '0': 10,
      '1': 20,
      '2': 15,
      '3+': 5,
    };
    (userRepo.getUsersCountByNumberOfChildren as jest.Mock).mockResolvedValueOnce(mockCounts)

    const response = await request(app)
      .get('/api/v1/admin/graph/children')
    expect(response.status).toBe(200)
    

    expect(response.body).toEqual({
      message: 'User counts by number of children',
      statusCode:"200",
      data: mockCounts,
    })
  })

  it('should return user counts by age range', async () => {
    const mockCounts = {
      '0-15': 5,
      '16-20': 10,
      '21-25': 15,
      '26-30': 20,
    };
    (userRepo.getUsersCountByAgeRange as jest.Mock).mockResolvedValueOnce(mockCounts)

    const response = await request(app)
      .get('/api/v1/admin/graph/age')

    expect(response.status).toBe(200)

    expect(response.body).toEqual({
      message: 'User counts by age range',
      statusCode:"200",
      data: mockCounts,
    })
  })

  
  it('should return popular features within a date range', async () => {
    const mockResult = [
      { featureName: 'Feature 1', numberOfUniqueUsers: 10, popularity: 50 },
      { featureName: 'Feature 2', numberOfUniqueUsers: 15, popularity: 75 },
    ];
    (statRepo.getPopularFeaturesWithinRange as jest.Mock).mockResolvedValueOnce(mockResult)

    const startDate = '2024-01-01'
    const endDate = '2024-02-01'

    const response = await request(app)
      .get('/api/v1/admin/popular/features')
      .query({ startDate, endDate })

    expect(response.status).toBe(200)

    expect(response.body).toEqual({
      message: 'Popular features found',
      statusCode:"200",
      data: mockResult,
    })
  })

  it('should return graph data for category', async () => {
    const startDate = '2024-01-01'
    const endDate = '2024-02-01'
   
    const mockDateRange = ['2024-01-01', '2024-01-02']
    const mockMergedStats = mockData
    const mockTotalCategoriesAdded = mockMergedStats.reduce((acc, stat) => acc + stat.count, 0);
    (helpers.generateDateRange as jest.Mock).mockReturnValueOnce(mockDateRange);
    (helpers.mergeDateRangeWithActualStats as jest.Mock).mockReturnValueOnce(mockMergedStats);
    (helpers.diffPercentage as jest.Mock).mockReturnValueOnce({ startDatePrevious: '2023-01-01', endDatePrevious: '2023-02-01' });
    (helpers.calculatePercentageGrowth as jest.Mock).mockReturnValueOnce(-25)

    const mockPreviousCount = 20;
    (categoryRepo.getLastCategoryCreatedDateBefore as jest.Mock).mockResolvedValueOnce('2024-01-01');
    (categoryRepo.getCategoryCountBeforeDate as jest.Mock).mockResolvedValueOnce(mockPreviousCount);
    (categoryRepo.getCategoriesAddedStats as jest.Mock).mockResolvedValueOnce(mockData);
    (categoryRepo.findCountInRange as jest.Mock).mockResolvedValueOnce(mockPreviousCount)

    const response = await request(app)
        .get('/api/v1/admin/graph/category')
        .query({ startDate, endDate })

    expect(response.status).toBe(200)

    expect(response.body).toEqual({
        message: 'Categories added stats',
        statusCode: '200',
        data: {
            categoriesAddedStats: mockData,
            totalCategoriesAdded: mockTotalCategoriesAdded,
            percentageGrowth: -25,
        },
    })
})
it('should return graph data for topic', async () => {
  const startDate = '2024-01-01'
  const endDate = '2024-02-01'
 
  const mockDateRange = ['2024-01-01', '2024-01-02']
  const mockMergedStats = mockData
  const mockTotalTopicsAdded = mockMergedStats.reduce((acc, stat) => acc + stat.count, 0);
  
  (helpers.generateDateRange as jest.Mock).mockReturnValueOnce(mockDateRange);
  (helpers.mergeDateRangeWithActualStats as jest.Mock).mockReturnValueOnce(mockMergedStats);
  (helpers.diffPercentage as jest.Mock).mockReturnValueOnce({ startDatePrevious: '2023-01-01', endDatePrevious: '2023-02-01' });
  (helpers.calculatePercentageGrowth as jest.Mock).mockReturnValueOnce(-25)

  const mockPreviousCount = 20;
  (topicRepo.getLastTopicCreatedDateBefore as jest.Mock).mockResolvedValueOnce('2024-01-01');
  (topicRepo.getTopicCountBeforeDate as jest.Mock).mockResolvedValueOnce(mockPreviousCount);
  (topicRepo.getTopicsAddedStats as jest.Mock).mockResolvedValueOnce(mockData);
(topicRepo.findCountInRange as jest.Mock).mockResolvedValueOnce(mockPreviousCount)

  const response = await request(app)
    .get('/api/v1/admin/graph/topic')
    .query({ startDate, endDate })

  expect(response.status).toBe(200)
  expect(response.body).toEqual({
    message: 'Topics added stats',
    statusCode: '200',
    data: {
      topicsAddedStats: mockData,
      totalTopicsAdded: mockTotalTopicsAdded,
      percentageGrowth: -25,
    },
  })
})

it('should return graph data for insight', async () => {
  const startDate = '2024-01-01'
  const endDate = '2024-02-01'
 
  const mockDateRange = ['2024-01-01', '2024-01-02']
  const mockMergedStats = mockData
  const mockTotalInsightsAdded = mockMergedStats.reduce((acc, stat) => acc + stat.count, 0);
  
  (helpers.generateDateRange as jest.Mock).mockReturnValueOnce(mockDateRange);
  (helpers.mergeDateRangeWithActualStats as jest.Mock).mockReturnValueOnce(mockMergedStats);
  (helpers.diffPercentage as jest.Mock).mockReturnValueOnce({ startDatePrevious: '2023-01-01', endDatePrevious: '2023-02-01' });
  (helpers.calculatePercentageGrowth as jest.Mock).mockReturnValueOnce(-25)

  const mockPreviousCount = 20;
  (insightsRepo.getLastInsightCreatedDateBefore as jest.Mock).mockResolvedValueOnce('2024-01-01');
  (insightsRepo.getInsightCountBeforeDate as jest.Mock).mockResolvedValueOnce(mockPreviousCount);
  (insightsRepo.getInsightAddedStats as jest.Mock).mockResolvedValueOnce(mockData);
  (insightsRepo.findCountInRange as jest.Mock).mockResolvedValueOnce(mockPreviousCount)

  const response = await request(app)
    .get('/api/v1/admin/graph/insight')
    .query({ startDate, endDate })

  expect(response.status).toBe(200)
  expect(response.body).toEqual({
    message: 'Insights added stats',
    statusCode: '200',
    data: {
      insightsAddedStats: mockData,
      totalInsightsAdded: mockTotalInsightsAdded,
      percentageGrowth: -25,
    },
  })
})
it('should return graph data for active users', async () => {
  const startDate = '2024-01-01'
  const endDate = '2024-02-01';

  (activeUsersRepo.getLastActiveUsersDateBefore as jest.Mock).mockResolvedValueOnce(new Date('2024-01-01'));
  (activeUsersRepo.getActiveUsersCountBeforeDate as jest.Mock).mockResolvedValueOnce(5);
  (activeUsersRepo.getActiveUsesStats as jest.Mock).mockResolvedValueOnce(mockData);
  (generateDateRange as jest.Mock).mockReturnValueOnce(['2024-01-01', '2024-01-02']);
  (mergeDateRangeWithActualStats as jest.Mock).mockReturnValueOnce(mockData);
  (diffPercentage as jest.Mock).mockReturnValueOnce({ startDatePrevious: '2023-01-01', endDatePrevious: '2023-02-01' });
  (calculatePercentageGrowth as jest.Mock).mockReturnValueOnce(-25)

  const response = await request(app)
    .get('/api/v1/admin/graph/users/active')
    .query({ startDate, endDate })

  expect(response.status).toBe(200)
  expect(response.body).toEqual({
    message: 'Active users stats',
    statusCode: '200',
    data: {
      activeUsersStats: mockData,
      percentageGrowth: null, 
    },
  })
})

it('should return registered users stats', async () => {
  // Mock userRepo function implementations
  (userRepo.getLastRegisteredDateBefore as jest.Mock).mockResolvedValueOnce(new Date());
  (userRepo.getRegisteredUsersCountBeforeDate as jest.Mock).mockResolvedValueOnce(10);
  (userRepo.getUsersAddedStats as jest.Mock).mockResolvedValueOnce([
    { _id: '2024-02-01', count: 5 },
    { _id: '2024-02-02', count: 5 },
  ]);
  (userRepo.findCountInRange as jest.Mock).mockResolvedValueOnce(20)

  // Mock activeUsersRepo function implementations if needed
  // (activeUsersRepo.getLastActiveUsersDateBefore as jest.Mock).mockResolvedValueOnce(/* mock value */);

  // Make the request to your app
  const response = await request(app)
    .get('/api/v1/admin/graph/users/registered')
    .query({ startDate: '2024-02-01', endDate: '2024-02-02' })
    .expect(200)

  // Assert the response
  expect(response.body.message).toBe('Registered users stats')
  expect(response.body.data.registeredUsersStats.length).toBe(2)
})

it('should return graph data for telegram active users', async () => {
  const startDate = '2024-01-01'
  const endDate = '2024-02-01';

  (telegramActiveUsersRepo.getLastActiveUsersDateBefore as jest.Mock).mockResolvedValueOnce(new Date('2024-01-01'));
  (telegramActiveUsersRepo.getActiveUsersCountBeforeDate as jest.Mock).mockResolvedValueOnce(5);
  (telegramActiveUsersRepo.getActiveUsesStats as jest.Mock).mockResolvedValueOnce(mockData);
  (generateDateRange as jest.Mock).mockReturnValueOnce(['2024-01-01', '2024-01-02']);
  (mergeDateRangeWithActualStats as jest.Mock).mockReturnValueOnce(mockData);
  (diffPercentage as jest.Mock).mockReturnValueOnce({ startDatePrevious: '2023-01-01', endDatePrevious: '2023-02-01' });
  (calculatePercentageGrowth as jest.Mock).mockReturnValueOnce(-25)

  const response = await request(app)
    .get('/api/v1/admin/graph/telegram/active-users')
    .query({ startDate, endDate })

  expect(response.status).toBe(200)
  expect(response.body).toEqual({
    message: 'Telegram active users stats',
    statusCode: '200',
    data: {
      activeUsersStats: mockData,
      percentageGrowth: null, 
    },
  })
})

})


