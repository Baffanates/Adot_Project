"use client";

import { motion } from "framer-motion";
import React, { FC } from "react";
import Slider from "react-slick";
import team from "../../data/team";
import TeamCard from "./TeamCard";
import { useTranslations } from "next-intl";
import { FaArrowLeft, FaArrowRight } from "react-icons/fa";
import { Swiper, SwiperSlide } from "swiper/react";
import { Pagination } from "swiper/modules";
import { Navigation } from 'swiper/modules';

import { EffectCards } from "swiper/modules";

// Import Swiper styles
import "swiper/css";
import "swiper/css/pagination";
import 'swiper/css/navigation';
// import 'swiper/css/effect-cards';

interface ArrowProps {
  className?: string;
  style?: any;
  onClick?: any;
}
const NextArrow: FC<ArrowProps> = ({ className, style, onClick }) => {
  return (
    <div
      className={`${className} bg-white `}
      // Customize color and other styles
      style={{ ...style, display: "block", color: "red" }}
      onClick={onClick}
    >
      <FaArrowRight color="C896BC" size={20} />
    </div>
  );
};

const PrevArrow: FC<ArrowProps> = ({ className, style, onClick }) => {
  return (
    <div className={`${className}`} onClick={onClick}>
      <FaArrowLeft color="C896BC" size={20} />
    </div>
  );
};

export default function Team() {
  const t = useTranslations("AdotTeam");
  const settings = {
    dots: true,
    infinite: true,
    speed: 500,
    slidesToShow: 3,
    slidesToScroll: 1,
    swipeToSlide: true,
    dotsClass: "slick-dots slick-thumb",
    centerMode: true,
    centerPadding: "0px",
    nextArrow: <NextArrow />,
    prevArrow: <PrevArrow />,
    responsive: [
      {
        breakpoint: 1024,
        settings: {
          slidesToShow: 3,
          slidesToScroll: 3,
          infinite: true,
          dots: true,
        },
      },
      {
        breakpoint: 992,
        settings: {
          slidesToShow: 2,
          slidesToScroll: 2,
        },
      },
      {
        breakpoint: 768,
        settings: {
          slidesToShow: 1,
          slidesToScroll: 2,
        },
      },
    ],
  };
  return (
    <main className="flex mb-16 w-full flex-col py-10 px-10">
      <motion.div className="text-4xl mt-20 flex lg:text-center font-semibold mx-auto text-primaryText leading-normal"
        whileInView={{ y: [50, 0], opacity: [0, 1] }}
        transition={{ duration: 0.75 }}
      >
        <div className="border-t-4 border-primaryText w-8 mx-2 mt-6" />
        {t("title")}
        <div className="border-t-4 border-primaryText w-8 mx-2 mt-6" />
      </motion.div>{" "}
      <motion.div
        className="box"
        whileInView={{ y: [50, 0], opacity: [0, 1] }}
        transition={{ duration: 0.75 }}
      >
        <p className="text-gray-400 w-full tracking-widest leading-10 px-[5%] text-md font-light mb-6 py-4 text-center">
          {t("desc")}
        </p>
        {/* <div className="flex justify-center">
                    <div id="team" className="w-[70%] ">
                        <Slider {...settings}>
                            {team.map((member, index) => (
                                <TeamCard key={index} member={member} />
                            ))}
                        </Slider>
                    </div>
                </div> */}
       <div className="flex justify-center">
        <div className="w-[98%] md:w-[80%] ">
          <Swiper
          navigation={true}
            spaceBetween={10}
            loop= {true}
            modules={[Pagination, Navigation]}
            
            pagination={{
              dynamicBullets: true,
              clickable: true,
            }}
            centeredSlides={true}
            slidesPerView={1}
            breakpoints={{
                768: {
                  slidesPerView: 1,
                  spaceBetween: 0,
                },
                992: {
                  slidesPerView: 2,
                  spaceBetween: 4,
                },
                1024: {
                  slidesPerView: 3,
                  spaceBetween: 10,
                },
              }}
          >
            {" "}
            {team.map((member, index) => (
              <SwiperSlide className="py-14 px-6">
                <TeamCard key={index} member={member} />
              </SwiperSlide>
            ))}
          </Swiper>
        </div>
        </div>
      </motion.div>
    </main>
  );
}
