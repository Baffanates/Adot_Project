"use client";

import logo from "../../public/common/home-mobile.png";
import { motion } from "framer-motion";
import { useTranslations } from "next-intl";
import Link from "next/link";

export default function GetTheApp() {
    const t = useTranslations("GetTheApp");

    return (
        <main className="flex h-64 mb-36 w-full flex-col bg-[url(~/public/common/CTA-bg.png)] bg-[position:left_top] bg-no-repeat bg-cover py-10 px-3 xs:px-6 md:px-20">
            <div className="flex flex-col mb-8 justify-center lg:items-start items-center row-start-2 lg:row-start-1">
                <motion.div
                    className="box mx-auto"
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
                    <h1 className="text-lg sm:text-2xl md:text-3xl lg:text-4xl text-center py-4 font-semibold text-white leading-normal">
                        {t("title")}
                    </h1>
                </motion.div>

                <div className="py-2 w-full mb-8 mt-7">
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
                            <button className="flex px-5 py-2 rounded-full font-medium bg-primary text-white mx-auto">
                                {t("getApp")}
                            </button>
                        </Link>
                    </motion.div>
                </div>
            </div>
        </main>
    );
}
