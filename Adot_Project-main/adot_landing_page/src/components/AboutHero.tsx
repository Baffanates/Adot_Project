"use client";

import Image from "next/image";
import lady from "../../public/about/lady.png";
import { motion } from "framer-motion";
import { useTranslations } from "next-intl";

export default function AboutHero() {
    const t = useTranslations("AboutHero");
    return (
        <main className="flex h-full flex-col mb-20 bg-primaryText">
            <div className="flex pt-20">
                <motion.div className="gap-8 mt-28 lg:pl-16 lg:w-[60%] w-full">
                    <div className="flex flex-col px-6 mb-8 justify-center lg:items-start items-center">
                        <motion.div
                            className="box"
                            whileInView={{ scale: [0.5, 1] }}
                            transition={{
                                duration: 0.5,
                                ease: [0, 0.71, 0.2, 1.01],
                                scale: {
                                    type: "spring",
                                    damping: 5,
                                    stiffness: 50,
                                    restDelta: 0.001,
                                },
                            }}
                        >
                            <h1 className="text-3xl lg:text-4xl xl:text-5xl text-center lg:text-left py-4 font-semibold text-white leading-normal">
                                {t("title")}
                            </h1>
                        </motion.div>
                        <motion.div
                            className="box"
                            whileInView={{ scale: [0.5, 1] }}
                            transition={{
                                duration: 0.5,
                                ease: [0, 0.71, 0.2, 1.01],
                                scale: {
                                    type: "spring",
                                    damping: 5,
                                    stiffness: 50,
                                    restDelta: 0.001,
                                },
                            }}
                        >
                            <p className="text-white leading-7 text-sm font-medium mb-6 px-10 lg:px-0 lg:pr-24 py-2 text-justify ">
                                {t("desc")}
                            </p>
                        </motion.div>
                    </div>
                </motion.div>
                <motion.div
                    className="box lg:flex hidden"
                    whileInView={{ scale: [0, 1] }}
                    transition={{ duration: 1.0, type: "spring", bounce: 0.5,    ease: [0, 0.71, 0.2, 1.01],}}
                >
                    <Image
                        src={lady}
                        width={400}
                        className="mx-auto flex z-10 mt-20 -mb-20"
                        alt=""
                    />
                </motion.div>
            </div>
        </main>
    );
}
