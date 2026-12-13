import adotApi from ".";

export const dashboardSlice = adotApi.injectEndpoints({
  endpoints: (builder) => ({
    getAllTotalCounts: builder.query<{ data: CountStatistics }, void>({
      query: () => ({
        url: "/admin/data/count",
        method: "GET",
      }),
    }),
    getDailyActiveUsers: builder.query<
      { data: ActiveUsersData },
      { startDate: string; endDate: string }
    >({
      query: ({ startDate, endDate }) => ({
        url: `/admin/graph/users/active?startDate=${startDate}&endDate=${endDate}`,
        method: "GET",
      }),
    }),
    getDailyRegisteredUsers: builder.query<
      { data: RegisteredUsersData },
      { startDate: string; endDate: string }
    >({
      query: ({ startDate, endDate }) => ({
        url: `/admin/graph/users/registered?startDate=${startDate}&endDate=${endDate}`,
        method: "GET",
      }),
    }),
    getDailyRegisteredInsights: builder.query<
      { data: InsightsAddedStats },
      { startDate: string; endDate: string }
    >({
      query: ({ startDate, endDate }) => ({
        url: `/admin/graph/insight?startDate=${startDate}&endDate=${endDate}`,
        method: "GET",
      }),
    }),
    getUsersChildren: builder.query<{ data: object }, void>({
      query: () => ({
        url: "/admin/graph/children",
        method: "GET",
      }),
    }),
    getUsersAgeDistribution: builder.query<{ data: object }, void>({
      query: () => ({
        url: "/admin/graph/age",
      }),
    }),
    getDailyRegisteredTopic: builder.query<
      { data: TopicsAddedStats },
      { startDate: string; endDate: string }
    >({
      query: ({ startDate, endDate }) => ({
        url: `/admin/graph/topic?startDate=${startDate}&endDate=${endDate}`,
        method: "GET",
      }),
    }),
    getDailyRegisteredCategory: builder.query<
      { data: CategoriesAddedStats },
      { startDate: string; endDate: string }
    >({
      query: ({ startDate, endDate }) => ({
        url: `/admin/graph/category?startDate=${startDate}&endDate=${endDate}`,
        method: "GET",
      }),
    }),
    getPopularCategories: builder.query<{ data: any }, any>({
      query: ({page, limit, sortBy, sortOrder, isArchived, startDate, endDate}) => {
        return {
          url: `/admin/categories/popular?pageNumber=${page}&limit=${limit}&sortBy=${sortBy}&sortOrder=${sortOrder}&isArchived=${isArchived}&startDate=${startDate}&endDate=${endDate}`,
          method: "GET",
        }
      },
    }),
    getPopularTopics: builder.query<{ data: any }, any>({
      query: ({page, limit, sortBy, sortOrder, isArchived, startDate, endDate}) => {
        return {
          url: `/admin/topics/popular?pageNumber=${page}&limit=${limit}&sortBy=${sortBy}&sortOrder=${sortOrder}&isArchived=${isArchived}&startDate=${startDate}&endDate=${endDate}`,
          method: "GET",
        }
      },
    }),
    getPopularInsights: builder.query<{ data: any }, any>({
      query: ({page, limit, sortBy, sortOrder, isArchived, startDate, endDate}) => {
        return {
          url: `/admin/insights/popular?pageNumber=${page}&limit=${limit}&sortBy=${sortBy}&sortOrder=${sortOrder}&isArchived=${isArchived}&startDate=${startDate}&endDate=${endDate}`,
          method: "GET",
        }
      },
    }),
    getPopularFeatures:builder.query<{data:Feature[]},{startDate:string,endDate:string}>(
      {
        query:({startDate,endDate})=>({
          url:`/admin/popular/features?startDate=${startDate}&endDate=${endDate}`,
          method:"GET"
        })
      }
    ),
   
  }),
});

export const {
  useGetAllTotalCountsQuery,
  useGetDailyActiveUsersQuery,
  useGetDailyRegisteredUsersQuery,
  useGetDailyRegisteredInsightsQuery,
  useGetDailyRegisteredTopicQuery,
  useGetDailyRegisteredCategoryQuery,
  useGetUsersAgeDistributionQuery,
  useGetUsersChildrenQuery,
  useGetPopularFeaturesQuery,
  useGetPopularCategoriesQuery,
  useGetPopularInsightsQuery,
  useGetPopularTopicsQuery
} = dashboardSlice;
