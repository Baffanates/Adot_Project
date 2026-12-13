"use client";

import Image from "next/image";
import logo from "../../public/common/home-mobile.png";
import { motion } from "framer-motion";
import { useTranslations } from "next-intl";
import Link from "next/link";

export default function Hero() {
    const t = useTranslations("Hero");

    return (
        <main
            id="home"
            className="flex lg:min-h-screen -mt-32 h-fit lg:mt-0 lg:bg-transparent bg-primaryText flex-col px-8 sm:px-20 lg:p-20 bg-no-repeat lg:bg-[url(~/public/common/bg-1.png),_url(../../public/common/bg-2.png)] lg:bg-[bottom_center,_bottom_right] lg:bg-[position:left_top_-90px,_right_0px_top_-130px,_left_0px_bottom_0px] lg:bg-[length:4100px,_1440px]"
        >
            <div className="grid grid-cols-2 pt-64 lg:pt-0">
                <motion.div className="min-w-full gap-8 bg-late-100 py-2 lg:py-16 col-span-2 lg:col-span-1">
                    <div className="flex flex-col bg-slate-00 px-0 md:px-6 mb-8 justify-center lg:items-start items-center">
                        <motion.div
                            className="box"
                            initial={{ opacity: 0, scale: 0.8 }}
                            animate={{ opacity: 1, scale: 1 }}
                            transition={{
                                duration: 0.3,
                                ease: [0, 0.71, 0.2, 1.01],
                                scale: {
                                    type: "spring",
                                    damping: 5,
                                    stiffness: 50,
                                    restDelta: 0.001,
                                },
                            }}
                        >
                            <h1 className="text-3xl bg- late-400 lg:text-4xl xl:text-5xl text-center lg:text-left py-4 font-semibold text-white leading-normal">
                                <span className="text-white">{t("title")}</span>{" "}
                                {t("subtitle")}
                            </h1>
                        </motion.div>
                        <motion.div
                            className="box"
                            initial={{ opacity: 0, scale: 0.8 }}
                            animate={{ opacity: 1, scale: 1 }}
                            transition={{
                                duration: 0.3,
                                delay: 0.2,
                                ease: [0, 0.71, 0.2, 1.01],
                                scale: {
                                    type: "spring",
                                    damping: 5,
                                    stiffness: 50,
                                    restDelta: 0.001,
                                },
                            }}
                        >
                            <p className="text-white bg late-400 w-full bg-sate-400 xl:w-9/12 sm:text-lg text-md font-light mt-4 mb-6 py-4 text-center lg:text-left">
                                {t("desc")}
                            </p>
                        </motion.div>
                        <div className="py-2 w-fit lg:w-full mb-8">
                            <motion.div
                                className="box"
                                initial={{ opacity: 0, scale: 0.5 }}
                                animate={{ opacity: 1, scale: 1 }}
                                transition={{
                                    duration: 0.3,
                                    delay: 0.3,
                                    ease: [0, 0.71, 0.2, 1.01],
                                    scale: {
                                        type: "spring",
                                        damping: 5,
                                        stiffness: 50,
                                        restDelta: 0.001,
                                    },
                                }}
                            >
                                
                                <Link href="https://play.google.com/store/apps/details?id=org.a2sv.adot_mobile" target="_blank">
                                    <button className="px-5 py-2 mx-auto rounded-full font-medium bg-white text-primary">
                                        {t("getApp")}
                                    </button>
                                </Link>
                            </motion.div>
                        </div>
                    </div>
                </motion.div>
                <motion.div
                    className="box col-span-1 hidden lg:flex"
                    initial={{ opacity: 0, scale: 0.5 }}
                    animate={{ opacity: 1, scale: 1 }}
                    transition={{
                        duration: 0.3,
                        delay: 0.2,
                        ease: [0, 0.71, 0.2, 1.01],
                        scale: {
                            type: "spring",
                            damping: 5,
                            stiffness: 50,
                            restDelta: 0.001,
                        },
                    }}
                >
                    <Image
                        src={logo}
                        width={500}
                        className="col-span-1 mx-auto"
                        alt=""
                    />
                </motion.div>
            </div>
        </main>
    );
}
