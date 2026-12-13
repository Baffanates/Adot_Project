import { Insight, InsightContainer } from "@/types/insight";
import adotApi from ".";

export const insightSlice = adotApi.injectEndpoints({

  endpoints: (builder) => ({
    getAllInsights: builder.query<InsightContainer, void>({
      query: () => ({
        url: "/admin/insights",
        method: "GET",
      }),
      providesTags: ["Insights"],
    }),
    addInsight: builder.mutation<any, { data: FormData }>({
      query: ({ data }) => {
        return {
          url: "/admin/insights/create",
          method: "POST",
          body: data,
          formData: true,
        };
      },
      invalidatesTags: ["Insights","Topics"],
    }),
    getInsight: builder.query<{ data: {insight: Insight}}, string>({
      query: (id) => ({
        url: `/admin/insights/${id}`,
        method: "GET",
      }),
    }),
    editInsight:builder.mutation<any,{data:FormData, id:string}>({
      query:({id,data})=>{
        return {
          url:`/admin/insights/${id}`,
          method:'PUT',
          body:data,
          formData:true
        }
      },
      invalidatesTags:['Insights',"Topics"]
    }),
    getSortedInsights: builder.query<{ data: {insights: Insight[], count: number} }, any>({
      query: ({page, limit, sortBy, sortOrder, isArchived, keyword}) => {
        return {
          url: `/admin/sorted-insights?pageNumber=${page}&limit=${limit}&sortBy=${sortBy}&sortOrder=${sortOrder}&keyword=${keyword}&isArchived=${isArchived}`,
          method: "GET",
        }
      },
      providesTags: ['Insights'],
    }),
    archiveInsight: builder.mutation<any, { id: string }>({
      query: ({ id }) => {
        return {
          url: `/admin/archiveInsight/${id}`,
          method: 'PUT',
        };
      },
      invalidatesTags: ['Insights',"Topics"],
    }),
    unarchiveInsight: builder.mutation<any, { id: string }>({
      query: ({ id }) => {
        return {
          url: `/admin/unarchiveInsight/${id}`,
          method: 'PUT',
        };
      },
      invalidatesTags: ['Insights',"Topics"],
    }),
    searchInsight: builder.query<{ data: Insight[]}, any>({
      query: (userQuery) => ({
        url: `/admin/insights/search?query=${userQuery}`,
        method: "GET",
      }),
    }),
  }),
});

export const { useGetAllInsightsQuery, useAddInsightMutation ,useGetInsightQuery, useEditInsightMutation, useGetSortedInsightsQuery, useArchiveInsightMutation, useUnarchiveInsightMutation, useSearchInsightQuery} = insightSlice;
