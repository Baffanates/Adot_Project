"use client";

import Image from "next/image";
import blue from "../../public/about/blue.png";
import { useTranslations } from "next-intl";
import { motion } from "framer-motion";

export default function Partners() {
    const t = useTranslations("Partners");

    return (
        <main className="flex mb-36 w-full flex-col py-10 lg:px-20">
            <div className="text-4xl mt-10 w-fit flex lg:text-center font-semibold mx-auto text-primaryText leading-normal">
                <div className="border-t-4 hidden sm:flex border-primaryText w-10 mx-4 mt-6" />
                {t("title")}
                <div className="border-t-4 hidden sm:flex border-primaryText w-10 mx-4 mt-6" />
            </div>{" "}
            <motion.div className="lg:flex w-full items-center mt-16 mx-0"
            whileInView={{ x: [200, 0], opacity: [0, 1] }}
            transition={{ duration: 0.75 }}
            >
                
                <Image src={blue} width={350} className="mx-4 md:mx-auto" alt="" />

                <div className="px-10 md:px-16 pt-10 lg:pt-0">
                    <span className="text-lg w-fit lg:mx-0 mx-auto flex text-center text-gray-500">
                        {t("blueHealth")}
                    </span>
                    <p className="lg:block flex lg:text-left text-center pt-4 text-gray-400 leading-7">
                        {t("desc")}
                    </p>
                </div>
            
            </motion.div>
        </main>
    );
}
