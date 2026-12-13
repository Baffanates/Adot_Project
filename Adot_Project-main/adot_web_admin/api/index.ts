import { createApi, fetchBaseQuery } from "@reduxjs/toolkit/query/react";
import { getSession } from "next-auth/react";


const addTokenToRequest = async (headers: any, {}: any) => {
  const session: any = await getSession();
  if (session) {
    const token = session.tokens.accessToken;
    headers.set("Authorization", `Bearer ${token}`);
  }
  return headers;
};

export const adotApi = createApi({
  reducerPath: "adotApi",
  baseQuery: fetchBaseQuery({
    baseUrl: "https://adot-backend-ij7jnmwh2q-zf.a.run.app/api/v1",

    prepareHeaders: (headers, { getState }: any) => {
      return addTokenToRequest(headers, { getState });
    },
  }),
  endpoints: () => ({}),
  tagTypes: ["Categories", "Insights", "Quizzes", "Topics", "Users","Doctors"],
});

export default adotApi;
