"use client";
import React, { useState, FC, MouseEventHandler } from "react";
import hero from "../../public/hero/hero1.svg";
import hero2 from "../../public/hero/hero2.svg";
import Arrow from "../../public/common/arrow.png";
import AdotTitle from "../../public/common/adot-title.png";
import Image from "next/image";
import { FaArrowDown, FaArrowLeft, FaArrowRight } from "react-icons/fa";
import { Roboto, Domine, Poppins, Ephesis } from "next/font/google";
import LearnMore from "../../public/hero/learn-more.png";
import Link from "next/link";
import { AnimatePresence, motion } from "framer-motion";
import axios from "axios";
import { useTranslations } from "next-intl";
import Head from "next/head";

const roboto = Roboto({
  subsets: ["latin"],
  weight: ["400", "700"],
  style: ["normal", "italic"],
});

const ephesis = Ephesis({
  subsets: ["latin"],
  weight: ["400"],
  style: ["normal"],
});

const poppins = Poppins({
  subsets: ["latin"],
  weight: ["400", "700"],
  style: ["normal", "italic"],
});

const domine = Domine({
  subsets: ["latin"],
  weight: ["400", "700"], // Adjust according to your needs
  style: ["normal"], // Adjust according to your needs
});

function NewHero() {
  const [isLeft, setIsLeft] = useState(true);
  const [isRight, setIsRight] = useState(false);

  const [isLeftHover, setIsLeftHover] = useState(false);
  const [isRightHover, setIsRightHover] = useState(false);

  const handleLeftHover = () => {
    setIsLeftHover(!isLeftHover);
  };
  const handleRightHover = () => {
    setIsRightHover(!isRightHover);
  };
  const handleLeftClick = () => {
    setIsLeft(true);
    setIsRight(false);
    setIsRightHover(false);
  };

  const handleRightClick = () => {
    setIsRight(true);
    setIsLeft(false);
    setIsLeftHover(false);
  };

  return (
    <>
      <MobileView
        isLeft={isLeft}
        isright={isRight}
        handleLeftClick={handleLeftClick}
        handleRightClick={handleRightClick}
      />
      <WebView
        isLeft={isLeft}
        isRight={isRight}
        handleLeftClick={handleLeftClick}
        handleRightClick={handleRightClick}
        handleLeftHover={handleLeftHover}
        handleRightHover={handleRightHover}
        isLeftHover={isLeftHover}
        isRightHover={isRightHover}
      />
    </>
  );
}
interface WebViewProps {
  isLeft: boolean;
  isRight: boolean;
  isLeftHover: boolean;
  isRightHover: boolean;
  handleLeftHover: () => void;
  handleRightHover: () => void;
  handleLeftClick: () => void;
  handleRightClick: () => void;
}
const WebView: FC<WebViewProps> = ({
  isLeft,
  isRight,
  isLeftHover,
  isRightHover,
  handleLeftClick,
  handleLeftHover,
  handleRightClick,
  handleRightHover,
}) => {
  const t = useTranslations("Hero");
  const scrollToNextSection = () => {
    const nextSection = document.getElementById("features"); // Replace 'next-section' with the actual ID of the next section
    if (nextSection) {
      nextSection.scrollIntoView({ behavior: "smooth" });
    }
  };
  return (
    <div className="hidden md:block">
      <Head>
        <link
          href="https://fonts.googleapis.com/css2?family=Ephesis&display=swap"
          rel="stylesheet"
        />
      </Head>
      <div className="relative w-full h-screen">
        <Image
          src={isRight ? hero2 : hero}
          layout="fill"
          objectFit="cover"
          className="z-0"
          alt="Hero Image"
        />

        <div className="absolute inset-0 z-10 flex justify-between">
          <div
            className="relative w-1/2 p-8 flex flex-col pt-44 xl:pt-48"
            onMouseEnter={handleLeftHover}
            onMouseLeave={handleLeftHover}
          >
            <div
              className={`absolute inset-0 z-[-1] ${
                isLeft
                  ? "bg-gradient-to-r from-transparent via-[#9D5C8D] to-[#9D5C8D] opacity-60"
                  : isLeftHover
                  ? ""
                  : "bg-[#9D5C8D] opacity-30"
              }`}
            />

            {isLeft ? (
              <div className="animate-fade-in-up">
                <div>
                  <p className="text-heroTitle text-md tracking-[.6em] mb-4 font-bold ">
                    AFRICA TO SILICON VALLEY
                  </p>
                  <motion.div
                    whileInView={{ x: [50, 0], opacity: [0, 1] }}
                    transition={{ duration: 0.75 }}
                    className={`text-white text-4xl xl:text-6xl  mt-2 mb-4 items-center flex flex-wrap justify-start ${domine.className} `}
                  >
                    {" "}
                    <span
                      className={`mr-4 text-6xl xl:text-8xl mb-[6px] ${ephesis.className}`}
                    >
                      {t("title")}
                    </span>
                    <span className={`mr-4 mb-[6px]  ${domine.className}`}>
                      {t("your")}{" "}
                    </span>
                    <span className={`mr-4 mb-[6px] ${domine.className}`}>
                      {t("maternity")}
                    </span>
                    <span className={`mr-4 ${domine.className}`}>
                      {t("companion")}
                    </span>
                    <span></span>
                  </motion.div>

                  <p
                    className={`text-white xl:w-3/4 text-[16px] xl:text-[18px] mt-[5%] ${poppins.className}`}
                  >
                    {t("desc")}
                  </p>
                </div>
                <div className="flex mt-[8%] w-full">
                  <Link href="https://play.google.com/store/apps/details?id=org.a2sv.adot_mobile">
                    <button className="text-white border-2 font-semibold border-white mt-1 py-2 px-6 ml-15 rounded-md mr-6">
                      {t("getApp")}
                    </button>
                  </Link>
                  <Link href="https://www.youtube.com/watch?v=bQkO2Fiuwck&feature=youtu.be">
                    <button className="text-white flex justify-center items-center font-semibold border-white mx-10 rounded-md">
                      <Image
                        src={LearnMore}
                        className="mr-2"
                        width={40}
                        height={40}
                        alt="Adot Title"
                      />{" "}
                      {t("learn")}
                    </button>
                  </Link>
                </div>
              </div>
            ) : (
              <div className="my-auto mx-auto text-center animate-fade-in-down">
                <button
                  className="text-white mb-4 z-20 flex flex-col justify-center items-center "
                  onClick={handleLeftClick}
                >
                  <Image
                    src={Arrow}
                    className="mb-2"
                    width={40}
                    height={40}
                    alt="Adot Title"
                    
                  />
                  <p
                    className={`text-white text-4xl font-bold tracking-[.55em] uppercase ${domine.className}`}
                  >
                    {t("ltitle")}
                  </p>
                </button>
              </div>
            )}
          </div>
          <div className="absolute bottom-5 flex justify-center w-full hover:opacity-40 ">
            <button
              className="text-white mb-4 z-20"
              onClick={scrollToNextSection}
            >
              <Image
                src={Arrow}
                className=" rounded-full border-2 p-4 hover:opacity-50 "
                width={50}
                height={50}
                alt="Adot Title"
              />
            </button>
          </div>
          <div
            className={`relative w-1/2 px-20 flex flex-col ${
              isRight ? "pt-52" : "pt-28"
            }`}
            onMouseEnter={handleRightHover}
            onMouseLeave={handleRightHover}
          >
            <div
              className={`absolute inset-0 z-[-1] ${
                isRight
                  ? "bg-gradient-to-r from-[#9D5C8D] via-[#9D5C8D] to-transparent opacity-60"
                  : isRightHover
                  ? ""
                  : "bg-[#9D5C8D] opacity-30"
              }`}
            />

            {isRight ? (
              <div className="animate-fade-in-up ">
                <div>
                  <p
                    className={`text-heroTitle text-2xl mb-10 tracking-[.6em] ${roboto.className}`}
                  >
                    {t("belief")}
                  </p>
                  <p
                    className={`text-white mx-auto text-5xl mb-10 ${domine.className}`}
                  >
                    {t("quote")}
                  </p>
                  <Link href={"#footer"}>
                    {" "}
                    <button className="text-white border-2 font-semibold border-white py-2 px-6 rounded-md">
                      {t("contact")}
                    </button>
                  </Link>
                </div>
              </div>
            ) : (
              <motion.div
                className="mx-auto my-auto text-center animate-fade-in-down "
              
              >
                <button
                  className="text-white mb-4 z-20 flex flex-col justify-center items-center "
                  onClick={handleRightClick}
                >
                  <Image src={Arrow} width={40} height={40} alt="Adot Title" className="mb-2"/>
                  <p
                    className={`text-white text-[2rem] font-semi-bold uppercase  tracking-[.55em] ${domine.className}`}
                  >
                    {t("belief")}
                  </p>
                </button>
              </motion.div>
            )}
          </div>
        </div>
      </div>
    </div>
  );
};

interface ContactFormProps {
  t: (key: string) => string;
}

const ContactForm: React.FC = () => {
  const [formData, setFormData] = useState({
    name: "",
    email: "",
    message: "",
  });

  const handleChange = (
    e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>
  ) => {
    const { name, value } = e.target;
    setFormData({
      ...formData,
      [name]: value,
    });
  };

  const handleSubmit = async (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault();

    try {
      const response = await axios.post(
        "https://adot-backend-ij7jnmwh2q-zf.a.run.app/api/v1/admin/contact-us",
        formData
      );

      if (response.status !== 200) {
        throw new Error("Network response was not ok");
      }

      alert("Message sent successfully!");
      setFormData({
        name: "",
        email: "",
        message: "",
      });
    } catch (error) {
      console.error("There was a problem with your fetch operation:", error);
      alert("Failed to send message. Please try again later.");
    }
  };
  const t = useTranslations("Footer");

  return (
    <form className="rounded pt-4 mb-4" onSubmit={handleSubmit}>
      <div className="mb-4">
        <label className="block md:mx-0 w-fit text-white text-sm mb-2">
          {t("name")} *
        </label>
        <div className="flex">
          <input
            className="shadow max-w-96 xl:min-w-96 appearance-none w-full rounded-lg py-2 px-3 text-white bg-transparent border border-gray-400 leading-tight focus:outline-none focus:shadow-outline"
            type="text"
            name="name"
            value={formData.name}
            onChange={handleChange}
          />
        </div>
      </div>
      <div className="mb-4">
        <label className="block md:mx-0 w-fit text-white text-sm mb-2">
          {t("email")} *
        </label>
        <div className="flex">
          <input
            className="shadow max-w-96 placeholder:xl:min-w-96 appearance-none w-full rounded-lg py-2 px-3 text-white bg-transparent border border-gray-400 leading-tight focus:outline-none focus:shadow-outline"
            type="text"
            name="email"
            value={formData.email}
            onChange={handleChange}
          />
        </div>
      </div>
      <div className="mb-4">
        <label className="block md:mx-0 w-fit text-white text-sm mb-2">
          {t("message")} *
        </label>
        <div className="flex">
          <textarea
            className="shadow max-w-96 xl:min-w-96 appearance-none w-full rounded-lg py-2 px-3 text-white bg-transparent border border-gray-400 leading-tight focus:outline-none focus:shadow-outline"
            id="username"
            name="message"
            value={formData.message}
            onChange={handleChange}
            rows={3}
            placeholder="Message..."
          />
        </div>
      </div>
      <div className="flex justify-end mt-4">
        <button
          type="submit"
          className="text-white border-2 font-semibold border-white py-2 px-6 rounded-md"
        >
          {t("submit")}
        </button>
      </div>
    </form>
  );
};

interface LeftMobileViewProps {
  handleRightClick: MouseEventHandler<HTMLButtonElement>;
}
const LeftMobileView: FC<LeftMobileViewProps> = ({ handleRightClick }) => {
  const t = useTranslations("Hero");
  return (
    <div className="relative w-full h-screen">
      <Image
        src={hero}
        layout="fill"
        objectFit="cover"
        className="z-0"
        alt="Hero Image"
      />
      <div className="absolute inset-0 z-10 flex justify-between">
        <div className={`relative  p-4 flex flex-col pt-36`}>
          <div className={`absolute inset-0 z-[-1] `} />
          <div className="animate-fade-in-up flex">
            <div>
              <div>
                <p className="text-heroTitle text-md tracking-[.6em] font-bold ">
                  AFRICA TO SILICON VALLEY
                </p>
                <div
                  className={`text-white text-4xl mt-5 mb-10 items-center flex flex-wrap justify-start ${domine.className} `}
                >
                  {" "}
                  <span className="mr-2">{t("title")}</span>
                  <span className="mr-2">{t("your")} </span>
                  <span className="mr-2">{t("maternity")}</span>
                  <span>{t("companion")}</span>
                  <span></span>
                </div>

                <p className="text-white ">{t("desc")}</p>
              </div>
              <div className="flex  mt-14">
                <button className="text-white border-2 font-semibold border-white py-2 px-6 rounded-md mr-4">
                  {t("getApp")}
                </button>
                <Link href={"https://youtu.be/bQkO2Fiuwck"}>
                  <button className="text-white flex justify-center items-center font-semibold border-white rounded-md">
                    <Image
                      src={LearnMore}
                      className="mr-2"
                      width={40}
                      height={40}
                      alt="Adot Title"
                    />{" "}
                    {t("learn")}
                  </button>
                </Link>
              </div>
            </div>
          </div>
        </div>
      </div>
      <button
        className="absolute bottom-4 p-2 ml-4 text-white bg-black bg-opacity-50 rounded-full z-20"
        onClick={handleRightClick}
      >
        <FaArrowRight size={24} />
      </button>
    </div>
  );
};
interface RightMobileViewProps {
  handleLeftClick: MouseEventHandler<HTMLButtonElement>;
}
const RightMobileView: FC<RightMobileViewProps> = ({ handleLeftClick }) => {
  const t = useTranslations("Hero");
  return (
    <div className="relative w-full h-screen">
      <Image
        src={hero2}
        layout="fill"
        objectFit="cover"
        className="z-0"
        alt="Hero Image"
      />
      <div className="absolute inset-0 z-10 flex justify-between ">
        <div className={`relative  p-4 flex flex-col pt-32`}>
          <div className={`absolute inset-0 z-[-1]`} />
          <div className="animate-fade-in-up flex">
            <div className="ml-4">
              <p
                className={`text-heroTitle text-xl mb-6 tracking-[.6em] ${roboto.className}`}
              >
                {t("belief")}
              </p>
              <p
                className={`text-white mx-auto text-2xl mb-6 ${domine.className}`}
              >
                {t("quote")}
              </p>
              <div
                className={`text-heroTitle text-2xl tracking-[.1em] ${roboto.className}`}
              >
                {t("contact")}
              </div>

              <ContactForm />
            </div>
          </div>
        </div>
      </div>
      <button
        className="absolute bottom-4 p-2 ml-4 text-black bg-white bg-opacity-50 rounded-full z-20"
        onClick={handleLeftClick}
      >
        <FaArrowLeft size={24} />
      </button>
    </div>
  );
};
const carouselVariants = {
  hidden: (direction: number) => ({
    opacity: 0,
    x: direction > 0 ? 100 : -100,
  }),
  visible: {
    opacity: 1,
    x: 0,
    transition: { duration: 0.5 },
  },
  exit: (direction: number) => ({
    opacity: 0,
    x: direction > 0 ? -100 : 100,
    transition: { duration: 0.5 },
  }),
};
interface MobileViewProps {
  isLeft: boolean;
  isright: boolean;
  handleLeftClick: MouseEventHandler<HTMLButtonElement>;
  handleRightClick: MouseEventHandler<HTMLButtonElement>;
}
const MobileView: FC<MobileViewProps> = ({ isright }) => {
  const [isLeft, setIsLeft] = useState<boolean>(true);
  const [direction, setDirection] = useState<number>(0);

  const handleLeftClick = () => {
    setDirection(-1);
    setIsLeft(true);
  };

  const handleRightClick = () => {
    setDirection(1);
    setIsLeft(false);
  };
  return (
    <div className="block md:hidden relative w-full h-screen overflow-hidden bg-gray-100">
      <AnimatePresence custom={direction}>
        {isLeft ? (
          <motion.div
            key="left"
            custom={direction}
            variants={carouselVariants}
            initial="hidden"
            animate="visible"
            exit="exit"
            className="absolute inset-0 w-full h-full"
          >
            <LeftMobileView handleRightClick={handleRightClick} />
          </motion.div>
        ) : (
          <motion.div
            key="right"
            custom={direction}
            variants={carouselVariants}
            initial="hidden"
            animate="visible"
            exit="exit"
            className="absolute inset-0 w-full h-full"
          >
            <RightMobileView handleLeftClick={handleLeftClick} />
          </motion.div>
        )}
      </AnimatePresence>

      <div className="absolute bottom-4 w-full flex justify-center space-x-2">
        <div
          className={`w-3 h-3 rounded-full ${
            isLeft ? "bg-gray-400" : "bg-gray-700"
          }`}
        ></div>
        <div
          className={`w-3 h-3 rounded-full ${
            !isLeft ? "bg-gray-400" : "bg-black"
          }`}
        ></div>
      </div>
    </div>
  );
};

export default NewHero;
