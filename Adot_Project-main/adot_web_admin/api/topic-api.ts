 import { Topic, TopicContainer } from '@/types/topic';
import adotApi from ".";


export const topicSlice = adotApi.injectEndpoints({
  endpoints: (builder) => ({
    getAllTopics: builder.query<TopicContainer, void>({
      query: () => {
      return{  
        url: "/admin/topicsWithInsight",
        method: "GET",
      }
      },
      
      providesTags: ['Topics'],
    }),
    getSortedTopics: builder.query<{ data: { topics: Topic[], count: number } }, any>({
      query: ({page, limit, sortBy, sortOrder, isArchived, keyword}) => {
        return {
          url: `/admin/sorted-topics?pageNumber=${page}&limit=${limit}&sortBy=${sortBy}&sortOrder=${sortOrder}&isArchived=${isArchived}&keyword=${keyword}`,
          method: "GET",
        }
      },
      providesTags: ['Topics'],
    }),
    getTopicById: builder.query<{ data: Topic}, string>({
      query: (id) => {
        return {
          url: `/admin/topics/${id}`,
          method: "GET",
        }
      },
      providesTags: ['Topics'],
    }),
    addTopic: builder.mutation<any, { data: FormData }>({
      query: ({ data }) => {
        return {
          url: '/admin/topics/create',
          method: 'POST',
          body: data,
          formData: true
        };
      },
      invalidatesTags: ['Topics','Categories'],
    }),
    updateTopic: builder.mutation<any, { data: FormData, id: string }>({
      query: ({ data, id }) => {
        return {
          url: `/admin/topics/${id}`,
          method: 'PUT',
          body: data,
          formData: true
        };
      },
      invalidatesTags: ['Topics','Categories'],
    }),
    archiveTopic: builder.mutation<any, { id: string }>({
      query: ({ id }) => {
        return {
          url: `/admin/archiveTopic/${id}`,
          method: 'PUT',
        };
      },
      invalidatesTags: ['Topics','Categories'],
    }),
    unarchiveTopic: builder.mutation<any, { id: string }>({
      query: ({ id }) => {
        return {
          url: `/admin/unarchiveTopic/${id}`,
          method: 'PUT',
        };
      },
      invalidatesTags: ['Topics','Categories'],
    }),
    searchTopic: builder.query<{ data: Topic[] }, any>({
      query: ({userQuery}) => {
        return {
          url: `/admin/topics/search?query=${userQuery}`,
          method: "GET",
        }
      },
      providesTags: ['Topics'],
    }),
  }),
});

export const { useGetAllTopicsQuery, useAddTopicMutation, useGetSortedTopicsQuery, useGetTopicByIdQuery, useUpdateTopicMutation, useArchiveTopicMutation, useUnarchiveTopicMutation, useSearchTopicQuery} = topicSlice;