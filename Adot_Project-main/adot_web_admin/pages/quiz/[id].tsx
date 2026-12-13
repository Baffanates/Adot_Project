import SearchBar from "@/components/common/SearchBar";
import AddQuizForm from "@/components/quiz/AddQuizForm";
import RootLayout from "@/layouts/RootLayout";
import Head from "next/head";
import { useRouter } from "next/router";
import React from "react";
import {useGetQuestionQuery} from "@/api/quiz-api";

function EditQuiz() {
    const router = useRouter();
    const { id } = router.query;
    const {data,isLoading,isError,isSuccess} = useGetQuestionQuery({id:id as string});
    return (
        <RootLayout>
            {isLoading && <div>Loading...</div>}
            {isError && <div>Something went wrong</div>}
            {isSuccess && (<><Head>Add Quiz Question</Head><div className="mx-16 my-6 h-full">
                {/* <SearchBar text={"quizzes"} /> */}
                <div className="bg-white h-[77%] rounded-xl overflow-scroll shadow-md border-gray-300">
                    <div className=" my-10 mx-8 px-6 font-semibold text-xl text-secondary">
                        Edit Quiz Question
                    </div>
                    <div className="my-6 mx-8">
                        <AddQuizForm quizQuestion={data?.data} isEdit={true} />
                    </div>
                </div>
            </div></>)}
        </RootLayout>
    );
}

export default EditQuiz;