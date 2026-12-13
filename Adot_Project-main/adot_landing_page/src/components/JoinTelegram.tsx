"use client";

import { motion } from "framer-motion";
import { useTranslations } from "next-intl";
import { Poppins } from "next/font/google";

import Link from "next/link";

const poppins = Poppins({
    subsets: ["latin"],
    weight: ["400", "500", "700"],
    style: ["normal", "italic"],
  });

export default function JoinTelegram() {
    const t = useTranslations("JoinTelegram");

    return (
        <main className="flex flex-col mt-24 h-[550px] bg-center bg-contain bg-no-repeat bg-[url(~/public/common/JoinTelegramBg.svg)]">
            <div className="flex flex-col lg:flex-row w-full h-[600px]">
                <motion.div className="flex flex-col lg:flex-row lg:w-[750px] md:[750px] lg:ml-20 py-12 lg:mt-0"
                whileInView={{ x: [-150, 0], opacity: [0, 1] }}
                transition={{ duration: 1}}
                >
                    <div className="mx-auto lg:mx-0 lg:w-[160px] lg:h-[130px] md:w-[160px] md:h-[80px] p-20 lg:p-8 bg-[url(~/public/common/telegram.png)] bg-no-repeat bg-cover"></div>
                    <div className="flex flex-col mt-4 md:mt-0 md:ml-6">
                        <p className={`px-8 mt-3 text-[#9D628E] font-medium leading-tight text-[22px] ${poppins.className}`}>
                            {t("Description")}
                        </p>
                        <Link href="https://t.me/adot_life" target="_blank">
                            <button className="w-[130px] text-large bg-white hover:bg-primary hover:text-white text-[#9D628E] border border-[#cc91bd] p-1.5 font-bold rounded-[100px] ml-8 shadow-md mt-4">
                                {t("link")}
                            </button>
                        </Link>
                    </div>
                </motion.div>

                <motion.div className="relative w-[500px]"
                       whileInView={{ x: [20, 0], opacity: [0, 1] }}
                       transition={{ duration: 1 }}
                >
                    <div className="absolute lg:left-[60px] lg:w-[230px] lg:h-[430px] bg-[url(~/public/common/JoinTelegram1.svg)] bg-cover"></div>
                    <div className="absolute lg:top-[70px] lg:left-[220px] lg:w-[230px] lg:h-[430px] bg-[url(~/public/common/JoinTelegram2.svg)] bg-cover z-10"></div>
                </motion.div>
            </div>
        </main>
    );
}
