"use client";

import { motion } from "framer-motion";
import Image, { StaticImageData } from "next/image";
import { useTranslations } from "next-intl";
import phone from "../../public/about/phone.svg";
import medical from "../../public/features/medical-report.png";
import alarm from "../../public/features/alarm.png";
import book from "../../public/features/book.png";
import camera from "../../public/features/camera.png";
import faq from "../../public/features/faq.png";
import train from "../../public/features/train.png";
import FeatureCard from "./FeatureCard";
import FeaturePair from "./FeaturePair";
import MobileViewFeatures from "./MobilewViewFeatures";
import { Feature } from "../../types/feature";
import { Poppins } from "next/font/google";

const poppins = Poppins({
  subsets: ["latin"],
  display: "swap",
  variable: "--font-poppins",
  weight: ["100", "200", "300", "400", "500", "600", "700", "800", "900"],
});
export default function NewFeatures() {
  const t = useTranslations("Features");
  const features: Feature[] = [
    {
      imageSrc: medical,
      title: t("firstFeature"),
      subtitle: t("firstSub"),
      description: t("firstFeatureDesc"),
      color: "#5A4F84",
      card: 1,
    },
    {
      imageSrc: book,
      title: t("fourthFeature"),
      subtitle: t("fourthSub"),
      description: t("fourthFeatureDesc"),
      color: "#6F4A9D",
      card: 2,
    },
    {
      imageSrc: faq,
      title: t("secondFeature"),
      subtitle: t("secondSub"),
      description: t("secondFeatureDesc"),
      color: "#7E5194",
      card: 3,
    },
    {
      imageSrc: alarm,
      title: t("fifthFeature"),
      subtitle: t("fifthSub"),
      description: t("fifthFeatureDesc"),
      color: "#BA4F4F",
      card: 4,
    },
    {
      imageSrc: camera,
      title: t("thirdFeature"),
      subtitle: t("thirdSub"),
      description: t("thirdFeatureDesc"),
      color: "#9D4A86",
      card: 5,
    },
    {
      imageSrc: train,
      title: t("sixthFeature"),
      subtitle: t("sixthSub"),
      description: t("sixthFeatureDesc"),
      color: "#6055AA",
      card: 6,
    },
  ];

  return (
    <main
      id={`features" className="flex min-h-screen flex-col mt-24  ${poppins.className}`}
    >
      <div className="min-w-full ">
        <div className="flex flex-col justify-center items-center">
          <motion.div
            className="box my-4"
            whileInView={{ y: [50, 0], opacity: [0, 1] }}
            transition={{ duration: 1.0 }}
          >
            <h1 className="text-4xl flex lg:text-center w-full font-semibold text-primaryText leading-normal">
              <div className="border-t-4 hidden sm:flex border-primaryText w-10 mx-4 mt-6" />
              {t("title")}
              <div className="border-t-4 hidden sm:flex border-primaryText w-10 mx-4 mt-6" />
            </h1>
          </motion.div>
          <motion.div
            className="box"
            whileInView={{ y: [50, 0], opacity: [0, 1] }}
            transition={{ duration: 1.0 }}
          >
            <p className="text-subtitle w-full tracking-widest leading-10 px-1 sm:px-4 md:px-10 lg:px-12 xl:px-20 text-xl py-2 text-center">
              {t("desc")}
            </p>
          </motion.div>

          <div className=" lg:flex lg:gap-20 w-full justify-center mt-8">
            <motion.div
              whileInView={{ x: [-150, 0], rotate: [-90, 0], opacity: [0, 1] }}
              transition={{ duration: 0.8 }}
            >
              <Image
                src={phone}
                width={450}
                height={450}
                className="mx-auto"
                alt="Phone"
              />
            </motion.div>
            <MobileViewFeatures features={features} />
            <motion.div
              className="hidden flex-row md:flex items-center w-[60%] lg:w-[50%] md:justify-end lg:mx-0 md:mx-auto"
              whileInView={{ x: [150, 0], opacity: [0, 1] }}
              transition={{ duration: 0.8 }}
            >
              <FeaturePair top={features[0]} bottom={features[1]} />
              <FeaturePair top={features[2]} bottom={features[3]} />
              <FeaturePair top={features[4]} bottom={features[5]} />
            </motion.div>
          </div>
        </div>
      </div>
    </main>
  );
}
interface CustomImageProps {
  src: StaticImageData;
  width: number;
  height: number;
}

const CustomImage: React.FC<CustomImageProps> = ({ src, width, height }) => {
  return (
    <Image
      src={src}
      width={width}
      height={height}
      className="mx-auto"
      alt="Phone"
    />
  );
};
