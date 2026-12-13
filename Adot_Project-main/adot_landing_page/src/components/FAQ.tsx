"use client";

import { Accordion, AccordionItem } from "@nextui-org/react";
import { useTranslations } from "next-intl";

export default function FAQ() {
  const t = useTranslations("FAQ");
  const questions = [
    {
      question: "q1",
      answer: "a1",
    },
    {
      question: "q2",
      answer: "a2",
    },
    {
      question: "q3",
      answer: "a3",
    },
    {
      question: "q4",
      answer: "a4",
    },
    {
      question: "q5",
      answer: "a5",
    }
  ];

  return (
    <main id="faq" className="flex w-full flex-col px-0 sm:px-20">
      <div className="text-4xl flex lg:text-center font-semibold mx-auto mb-10 text-primaryText leading-normal">
        <div className="border-t-4 border-primaryText w-10 mx-4 mt-6" />
        {t("title")}
        <div className="border-t-4 border-primaryText w-10 mx-4 mt-6" />
      </div>
      <Accordion variant="splitted">
        {questions.map((question, idx) => (
          <AccordionItem
            key={idx}
            disableIndicatorAnimation={true}
            aria-label="Anchor"
            indicator={({ isOpen }) =>
              isOpen ? (
                <svg
                  aria-hidden="true"
                  focusable="false"
                  height="24"
                  role="presentation"
                  viewBox="0 0 24 24"
                  width="24"
                  className="mt-3 text-primary"
                >
                  <path
                    stroke="currentColor"
                    strokeLinecap="round"
                    strokeLinejoin="round"
                    strokeWidth="2"
                    d="M1 1h16"
                  />
                </svg>
              ) : (
                <svg
                  aria-hidden="true"
                  focusable="false"
                  height="24"
                  role="presentation"
                  viewBox="0 0 24 24"
                  width="24"
                  className="text-primary"
                >
                  <path
                    stroke="currentColor"
                    strokeLinecap="round"
                    strokeLinejoin="round"
                    strokeWidth="2"
                    d="M9 1v16M1 9h16"
                  />
                </svg>
              )
            }
            title={t(`${question.question}`)}
            className="text-subtitle"
            style={{
              backgroundColor: "#F9F4F8",
              border: "1px solid #AE709F",
              borderRadius: "8px",
              boxShadow: "none",
            }}
          >
            <span className="text-subtitle my-2">
              {t(`${question.answer}`)}
            </span>
          </AccordionItem>
        ))}
      </Accordion>
    </main>
  );
}
