import { getSession } from 'next-auth/react'
import { createApi, fetchBaseQuery } from "@reduxjs/toolkit/query/react"; 
import { Doctor } from '@/types/doctor';
import adotApi from ".";

const addTokenToRequest = async (headers: any, {}: any) => {
    const session: any = await getSession();
    if (session) {
     const token = session.tokens.accessToken
     headers.set("Authorization", `Bearer ${token}`);
    }
     return headers;
};

export const doctorSlice = adotApi.injectEndpoints({
  endpoints: (builder) => ({
    registerDoctor: builder.mutation<any, { dataToSend: Pick<Doctor, 'firstName' | 'lastName' | 'email' | 'phoneNumber'> }>({
      query: ({ dataToSend }) => {
        return {
          url: '/doctor/signup',
          method: 'POST',
          body: dataToSend,
        };
      },
      invalidatesTags: ['Doctors'],
    }),
  }),
});

export const { useRegisterDoctorMutation } = doctorSlice;