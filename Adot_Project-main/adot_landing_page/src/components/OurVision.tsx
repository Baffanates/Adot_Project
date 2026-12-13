"use client";

import { motion } from "framer-motion";
import { useTranslations } from "next-intl";

export default function OurVision() {
  const t = useTranslations("OurVision");

  return (
    <main className="flex bg-primaryText flex-col">
      <div className="w-full h-fit bg-[url(~/public/about/vision.png)] bg-[position:center_top] md:bg-[position:right_top] bg-no-repeat bg-[length:500px]">
        <div className="pt-48  md:mr-64 z-10">
          <motion.div
            className="box mx-auto mt-72 md:mt-0"
            whileInView={{ scale: [0, 1] }}
            transition={{ duration: 1.0, type: "spring", bounce: 0.5,    ease: [0, 0.71, 0.2, 1.01],}}

          >
            <h1 className="text-4xl flex lg:text-center mx-auto w-fit pt-24 md:pt-0 font-semibold text-white leading-normal">
              <div className="border-t-4 hidden sm:flex border-white w-10 mx-4 mt-6" />
              {t("title")}
              <div className="border-t-4 hidden sm:flex border-white w-10 mx-4 mt-6" />
            </h1>
          </motion.div>
          <motion.div
            className="box"
            whileInView={{ scale: [0, 1] }}
            transition={{ duration: 1.0, type: "spring", bounce: 0.5,    ease: [0, 0.71, 0.2, 1.01],}}

          >
            <p className="text-white w-full tracking-widest leading-10 px-10 md:px-20 lg:px-32 xl:px-64 text-md font-light mb-6 py-4  text-justify lg:text-center ">
              {t("desc")}
            </p>
          </motion.div>
        </div>
      </div>
    </main>
  );
}
