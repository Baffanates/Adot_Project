import React from "react";
import Image from "next/image";
import DownloadApp from "../../public/features/download-app.png";
import MobileFeature from "../../public/features/mobile-features.png";
import phone1 from "../../public/about/phone1.svg";
import phone2 from "../../public/about/phone2.svg";
import phone3 from "../../public/about/phone3.svg";
import PlayStore from "../../public/features/play-store.png";
import Adot from "../../public/features/adot.png";
import { Poppins, Ephesis } from "next/font/google";
import { useTranslations } from "next-intl";
import { motion } from "framer-motion";

const poppins = Poppins({
  subsets: ["latin"],
  weight: ["400", "600", "700"],
  style: ["normal", "italic"],
});
const ephesis = Ephesis({
  subsets: ["latin"],
  weight: ["400"],
  style: ["normal"],
});

function DownloadAdot() {
  const t = useTranslations("GetTheApp");
  return (
    <div className="relative w-full h-[28rem] mt-40 text-black">
      <Image
        src={DownloadApp}
        layout="fill"
        objectFit="cover"
        className="z-0"
        alt="Hero Image"
      />
      <div className="absolute inset-0 z-10 flex justify-between items-center mx-[5%]">
        <div className=" sm:w-full md:w-1/2 lg:w-1/3  px-8">
          <motion.div
            whileInView={{ x: [-80, 0], opacity: [0, 1] }}
            transition={{ duration: 1 }}
          >
            <div
              className={`text-white text-4xl mt-5 mb-4 items-center flex flex-wrap font-semibold`}
            >
              {t("download")}
              <span className={`ml-2 mr-4 text-6xl  ${ephesis.className}`}>
                {t("ltitle")}
              </span>
              <br />
              <span
                className={`mr-4 font-semibold leading-[57.6px] text-[48px] ${poppins.className}`}
              >
               {t("app")}
              </span>
              <span
                className={`mr-4 text-[#DE96C7] font-semibold leading-[57.6px] text-[48px] ${poppins.className}`}
              >
               {t("free")}
              </span>
            </div>
            <p
              className={`mr-4 text-white font-normal leading-[24px] text-[16px] ${poppins.className}`}
            >
              {t("subtitle")}
            </p>

            <Image
              src={PlayStore}
              className="mt-4"
              width={150}
              height={150}
              alt="Play store"
            />
          </motion.div>
        </div>
        <motion.div className="relative flex justify-center items-center">
          <motion.div
            className="relative z-10"
            animate={{ x: [0, -100, 0], y: [0, -20, 0] }}
            transition={{
              duration: 2,
              delay: 2,
              repeat: Infinity,
              repeatDelay: 2,
              ease: "easeInOut",
            }}
          >
            <Image
              src={phone1}
              className="hidden md:block mt-8"
              width={250}
              height={250}
              alt="Mobile Features"
            />
          </motion.div>
          <motion.div
            className="relative z-20 -mt-[15%] -ml-[10%]"
            animate={{ y: [0, -20, 0] }}
            transition={{
              duration: 2,
              delay: 2,
              repeat: Infinity,
              repeatDelay: 2,
              ease: "easeInOut",
            }}
          >
            <Image
              src={phone2}
              className="hidden md:block"
              width={240}
              height={240}
              alt="Mobile Features"
            />
          </motion.div>
          <motion.div
            className="relative z-30 -ml-[10%]"
            animate={{ x: [0, 100, 0], y: [0, -20, 0] }}
            transition={{
              duration: 2,
              delay: 2,
              repeat: Infinity,
              repeatDelay: 2,
              ease: "easeInOut",
            }}
          >
            <Image
              src={phone3}
              className="hidden md:block mt-2"
              width={260}
              height={250}
              alt="Mobile Features"
            />
          </motion.div>
        </motion.div>
      </div>
    </div>
  );
}

export default DownloadAdot;
