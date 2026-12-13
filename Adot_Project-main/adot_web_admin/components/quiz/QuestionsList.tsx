"use client";

import Link from "next/link";
import React, { Key, useState, useCallback, useEffect } from "react";
import { useGetAllQuestionsQuery } from "@/api/quiz-api";
import { FiEdit2, FiTrash2 } from "react-icons/fi";
import { Accordion, AccordionItem, Skeleton } from "@nextui-org/react";
import { Question } from "@/types/quiz";
import { IconButton } from "@material-tailwind/react";
import { useDeleteQuestionMutation } from "@/api/quiz-api";
import Image from "next/image";
import { useRouter } from "next/router";

function QuestionsList({ keyword, setLoading, isLoading }: { keyword: any; setLoading: Function; isLoading: boolean }) {
    const router = useRouter();
    const { data: res, isSuccess } = useGetAllQuestionsQuery({keyword});
    const [deleteQuestion] = useDeleteQuestionMutation();
    const [questions, setQuestions] = useState<Question[]>([]);

    const renderSkeletons = useCallback(() => {
        
        return Array.from({ length: 2 }, (_, i) => (
            <div key={i}>
                <Skeleton className="h-40 mb-2 w-120 rounded-xl" />
                <Skeleton className="h-40 mb-2 w-120 rounded-xl" />
                <Skeleton className="h-40 mb-2 w-120 rounded-xl" />
                <Skeleton className="h-40 mb-2 w-120 rounded-xl" />
            </div>
        ));
    }, []);


    useEffect(() => {
        if (isSuccess) {
            setQuestions(res.data.questions);
            setLoading(false);
        }
    }, [res, isSuccess]);

    if (isLoading) {
        return (
            <div>
                {renderSkeletons()}
            </div>
        );
    }

    return (
      <div className="px-4 sm:px-6 lg:px-8">
        <div className="-mx-4 -my-2 sm:-mx-6 lg:-mx-8">
          {questions &&
            questions.map((question: Question, i: number) => (
              <Accordion
                variant="splitted"
                key={i}
                className="inline-block min-w-full py-2 align-middle text-xs"
                selectionMode={"single"}
              >
                <AccordionItem
                  key={i}
                  aria-label="Accordion 1"
                  title={
                    <div className="text-gray-500 px-3 text-sm font-semibold leading-9">
                      {i + 1}. {question.question.English}
                      <span className="block ml-4 text-xs">
                        {question.question.Amharic}
                      </span>
                    </div>
                  }
                >
                  <div className="flex justify-between text-gray-400">
                    <div className="flex flex-wrap mb-7 w-[85%] h-fit">
                      {question.choices.choiceA && (
                        <div
                          className={`mx-2 rounded-full ${
                            question.answer == "choiceA"
                              ? "text-primary"
                              : "text-gray-400"
                          }  text-sm my-2 px-4 border-2 border-primary border-opacity-20 min-w-fit py-2 items-center`}
                        >
                          A. {question.choices.choiceA.English}
                          <span className="block ml-4 text-xs">
                            {question.choices.choiceA.Amharic}
                          </span>
                        </div>
                      )}
                      {question.choices.choiceB && (
                        <div
                          className={`mx-2 rounded-full ${
                            question.answer == "choiceB"
                              ? "text-primary"
                              : "text-gray-400"
                          }  text-sm my-2 border-2 border-primary border-opacity-20 px-4 min-w-fit py-2 items-center`}
                        >
                          B. {question.choices.choiceB.English}
                          <span className="block ml-4 text-xs">
                            {question.choices.choiceB.Amharic}
                          </span>
                        </div>
                      )}
                      {question.choices.choiceC && (
                        <div
                          className={`mx-2 rounded-full ${
                            question.answer == "choiceC"
                              ? "text-primary"
                              : "text-gray-400"
                          }  text-sm my-2 px-4 border-2 border-primary border-opacity-20 min-w-fit py-2 items-center`}
                        >
                          C. {question.choices.choiceC?.English}
                          <span className="block ml-4 text-xs">
                            {question.choices.choiceC.Amharic}
                          </span>
                        </div>
                      )}
                      {question.choices.choiceD && (
                        <div
                          className={`mx-2 rounded-full ${
                            question.answer == "choiceD"
                              ? "text-primary": "text-gray-400"
                          }  text-sm my-2 px-4 border-2 border-primary border-opacity-20 min-w-fit py-2 items-center`}
                        >
                          D. {question.choices.choiceD?.English}
                          <span className="block ml-4 text-xs">
                            {question.choices.choiceD.Amharic}
                          </span>
                        </div>
                      )}
                    </div>
                    <div className="flex pl-8 mb-7 mt-2 h-9 space-x-2">
                      <IconButton className="bg-primary text-white font-medium text-xs px-4 py-2 rounded-full flex items-center" onClick={()=>{router.push( `/quiz/${question._id}`)}}>
                        <FiEdit2 className="h-4 w-4" />
                      </IconButton>
                      <IconButton
                        className="bg-primary text-white font-medium text-xs px-4 py-2 rounded-full flex items-center"
                        onClick={() => {
                          deleteQuestion({ id: question._id });
                        }}
                      >
                        <FiTrash2 className="h-4 w-4" />
                      </IconButton>
                    </div>
                  </div>
                  <div></div>
                  <div className="flex justify-between">
                    <div className="text-gray-500 px-3  font-semibold leading-9">
                      <div className="text-md">Explanation</div>
                      <div className="text-xs">
                        {question.explanation.English}
                      </div>
                    </div>
                    <div className="text-gray-500 px-3  font-semibold leading-9">
                      <div className="text-sm mb-2">ማብራሪያ</div>
                      <div className="text-xs">
                        {question.explanation.Amharic}
                      </div>
                    </div>
                  </div>
                  <div>
                    <Image
                      src={question.explanationImage}
                      className="rounded-md mt-4 ml-2"
                      width={200}
                      height={200}
                      alt="Picture of the author"
                    />
                  </div>
                </AccordionItem>
              </Accordion>
            ))}
        </div>
      </div>
    );
}
export default QuestionsList;