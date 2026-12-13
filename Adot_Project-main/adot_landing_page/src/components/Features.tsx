"use client";

import { motion, useAnimation } from "framer-motion";
import { useEffect } from "react";
import { useInView } from "react-intersection-observer";
import { useTranslations } from "next-intl";

export default function Features() {
    const t = useTranslations("Features");

    const fadeInVariants = {
        hidden: { opacity: 0, y: 20 },
        visible: { opacity: 1, y: 0, transition: { duration: 1 } },
    };

    // Intersection Observer hooks with updated settings
    const { ref: featuresRef, inView: featuresInView } = useInView({
        triggerOnce: false,
        threshold: 0.2,
    });

    const { ref: insightsRef, inView: insightsInView } = useInView({
        triggerOnce: false,
        threshold: 0.2,
    });

    const { ref: kickCounterRef, inView: kickCounterInView } = useInView({
        triggerOnce: false,
        threshold: 0.2,
    });

    const { ref: journalingRef, inView: journalingInView } = useInView({
        triggerOnce: false,
        threshold: 0.2,
    });

    return (
        <main id="features" className="flex min-h-screen flex-col">
            <div className="min-w-full px-10 md:px-16 max-w-md lg:px-20 xl:px-28">
                <div className="flex flex-col px-6 justify-center items-center">
                    <motion.div
                        className="box mx-auto my-6"
                        initial="hidden"
                        animate={featuresInView ? "visible" : "hidden"}
                        variants={fadeInVariants}
                        ref={featuresRef}
                    >
                        <h1 className="text-4xl flex lg:text-center w-full font-semibold text-primaryText leading-normal">
                            <div className="border-t-4 hidden sm:flex border-primaryText w-10 mx-4 mt-6" />
                                {t("title")}
                            <div className="border-t-4 hidden sm:flex border-primaryText w-10 mx-4 mt-6" />
                        </h1>
                    </motion.div>
                    <motion.div
                        className="box"
                        initial="hidden"
                        animate={featuresInView ? "visible" : "hidden"}
                        variants={fadeInVariants}
                    >
                        <p className="text-subtitle w-full tracking-widest leading-10 px-1 sm:px-10 md:px-20 lg:px-24 xl:px-36 text-md font-light mb-6 py-4 text-center">
                            {t("desc")}
                        </p>
                    </motion.div>
                </div>
            </div>

            {/* Insights */}
            <div className="bg-white">
                <div className="w-full flex h-[1400px] xs:h-[1000px] sm:h-[1000px] md:h-[800px] lg:h-[650px] xl:h-[600px] mt-6 bg-[url(~/public/features/insight-blob.png)] bg-[position:center_top]   md:bg-[position:top_left_-200px] bg-no-repeat bg-[length:710px]">
                    <div className="pt-48 w-full z-10 md:ml-60">
                        <motion.div
                            className="box mx-auto mt-96 md:mt-0"
                            initial="hidden"
                            animate={insightsInView ? "visible" : "hidden"}
                            variants={fadeInVariants}
                            ref={insightsRef}
                        >
                            <h1 className="text-4xl flex lg:text-center mx-auto w-fit pt-18 md:pt-0 font-semibold text-primaryText leading-normal">
                                <div className="border-t-4 hidden sm:flex border-primaryText w-10 mx-4 mt-6" />
                                    {t("insightTitle")}
                                <div className="border-t-4 hidden sm:flex border-primaryText w-10 mx-4 mt-6" />
                            </h1>
                        </motion.div>
                        <motion.div
                            className="box"
                            initial="hidden"
                            animate={insightsInView ? "visible" : "hidden"}
                            variants={fadeInVariants}
                        >
                            <p className="text-subtitle tracking-widest leading-10 w-full px-10 md:px-20 lg:px-32 xl:px-64 text-md font-light mb-6 py-4 text-center">
                                {t("insightDesc")}
                            </p>
                        </motion.div>
                    </div>
                </div>
            </div>

            {/* Kick Counter */}
            <div className="bg-primaryText">
                <div className="h-[1300px] xs:h-[1200px] sm:h-[1000px] md:h-[600px] bg-[url(~/public/features/kick-blob.png)] bg-[position:center_top] md:bg-[position:bottom_right_-212px] bg-no-repeat bg-[length:705px]">
                    <div className="pt-48  z-10 md:mr-52">
                        <motion.div
                            className="box mx-auto mt-96 md:mt-0"
                            initial="hidden"
                            animate={kickCounterInView ? "visible" : "hidden"}
                            variants={fadeInVariants}
                            ref={kickCounterRef}
                        >
                            <h1 className="text-3xl md:text-4xl flex text-center mx-auto w-fit font-semibold text-white leading-normal pt-24 md:pt-0">
                                <div className="border-t-4 hidden lg:flex border-white w-10 mx-4 mt-5" />
                                {t("medTitle")}
                                <div className="border-t-4 hidden lg:flex border-white w-10 mx-4 mt-5" />
                            </h1>
                        </motion.div>
                        <motion.div
                            className="box"
                            initial="hidden"
                            animate={kickCounterInView ? "visible" : "hidden"}
                            variants={fadeInVariants}
                        >
                            <p className="text-white tracking-widest leading-10 w-full px-10 md:px-20 lg:px-32 xl:px-64 text-md font-light mb-6 py-4 text-center">
                                {t("medDesc")}
                            </p>
                        </motion.div>
                    </div>
                </div>
            </div>

            {/* Journaling */}
            <div className="bg-white">
                <div className="w-full flex h-[1200px] xs:h-[1000px] sm:h-[1000px] md:h-[600px] mt-6 bg-[url(~/public/features/journal-blob.png)] bg-[position:center_top] md:bg-[position:bottom_left_-190px] bg-no-repeat bg-[length:700px]">
                    <div className="pt-48 w-full z-10 md:ml-60">
                        <motion.div
                            className="box mx-auto mt-96 md:mt-0"
                            initial="hidden"
                            animate={journalingInView ? "visible" : "hidden"}
                            variants={fadeInVariants}
                            ref={journalingRef}
                        >
                            <h1 className="text-4xl flex lg:text-center mx-auto w-fit pt-24 md:pt-0 font-semibold text-primaryText leading-normal">
                                <div className="border-t-4 hidden sm:flex border-primaryText w-10 mx-4 mt-6" />
                                {t("journalTitle")}
                                <div className="border-t-4 hidden sm:flex border-primaryText w-10 mx-4 mt-6" />
                            </h1>
                        </motion.div>
                        <motion.div
                            className="box"
                            initial="hidden"
                            animate={journalingInView ? "visible" : "hidden"}
                            variants={fadeInVariants}
                        >
                            <p className="text-subtitle tracking-widest leading-10 w-full px-10 md:px-20 lg:px-32 xl:px-64 text-md font-light mb-6 py-4 text-center">
                                {t("journalDesc")}
                            </p>
                        </motion.div>
                    </div>
                </div>
            </div>
        </main>
    );
}
