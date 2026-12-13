import React, { useState } from "react";
import FeatureNewCard from "./FeatureNewCard";
import Image, { StaticImageData } from "next/image";
import arrow from "../../public/features/arrow.png";
import { Feature } from "../../types/feature";
import { GoArrowUpRight } from "react-icons/go";
import FeaturesMobileView from "./MobilewViewFeatures";
import { Poppins } from "next/font/google";

const poppins = Poppins({
  subsets: ["latin"],
  display: "swap",
  variable: "--font-poppins",
  weight: ["100", "200", "300", "400", "500", "600", "700", "800", "900"],
});

interface FeaturePairProps {
  top: Feature;
  bottom: Feature;
}

const FeaturePair: React.FC<FeaturePairProps> = ({ top, bottom }) => {
  const [hoveredIndex, setHoveredIndex] = useState<number | null>(null);

  return (
    <div className="flex flex-col lg:w-64 w-[80rem] justify-center items-center lg:mx-auto">
      <FeatureCard
        title={top.title}
        desc={top.description}
        hoveredIndex={hoveredIndex}
        image={top.imageSrc}
        card={top.card}
        subtitle={top.subtitle}
        setHoveredIndex={setHoveredIndex}
        index={0}
        nIndex={1}
        color={top.color}
      />

      <FeatureCard
        title={bottom.title}
        card={bottom.card}
        desc={bottom.description}
        hoveredIndex={hoveredIndex}
        image={bottom.imageSrc}
        subtitle={bottom.subtitle}
        setHoveredIndex={setHoveredIndex}
        index={1}
        nIndex={0}
        color={bottom.color}
      />
    </div>
  );
};
interface FeatureCardProps {
  title: string;
  desc: string;
  subtitle: string;
  image: StaticImageData;
  index: number;
  nIndex: number;
  card: number;
  hoveredIndex: number | null;
  setHoveredIndex: (index: number | null) => void;
  color: string;
}

const FeatureCard: React.FC<FeatureCardProps> = ({
  title,
  desc,
  subtitle,
  image,
  index,
  nIndex,
  hoveredIndex,
  setHoveredIndex,
  card,
  color,
}) => {
  return (
    <div
      className={`relative lg:w-[93%] w-[90%] ${
        card === 1
          ? "bg-[#5A4F84]"
          : card === 2
          ? "bg-[#6F4A9D]"
          : card === 3
          ? "bg-[#7E5194]"
          : card === 4
          ? "bg-[#BA4F4F]"
          : card === 5
          ? "bg-[#9D4A86]"
          : "bg-[#6055AA]"
      } opacity-80 ${poppins.className} ${hoveredIndex === nIndex ?"p-2 md:p-[0.2rem]":"p-2"} rounded-xl mb-4 mr-4 md:transition-all md:duration-300 ${
        hoveredIndex === index
          ? "xl:h-60 h-[17rem]"
          : hoveredIndex === nIndex
          ? "md:h-[7rem]"
          : "h-48 xl:h-44"
      }`}
      onMouseEnter={() => setHoveredIndex(index)}
      onMouseLeave={() => setHoveredIndex(null)}
    >
      <div className="relative">
        <div className="h-20 xl:h-24">
        <Image
          src={image}
          width={card===6 || card === 2 || card === 3?95:card===1?65:75}
          height={card===6 || card === 2 || card === 3?95:card===1?65:75}
     
          className={`flex xl:hidden mx-auto my-auto transition-transform duration-500 ${
            hoveredIndex === nIndex ? "md:transform lg:-translate-x-8  " : ""
          }`}
          alt=""
        />
         <Image
          src={image}
          width={card===6 || card === 2 || card === 3?120:card===1?90:100}
          height={card===6 || card === 2 || card === 3?120:card===1?90:100}
     
          className={`hidden xl:flex mx-auto my-auto transition-transform duration-500 ${
            hoveredIndex === nIndex ? "md:transform lg:-translate-x-8  " : ""
          }`}
          alt=""
        />
        </div>
        {hoveredIndex === nIndex && (
          <div className="hidden md:flex absolute top-0 right-0 h-full  items-center pr-4">
              <GoArrowUpRight color="white" size={24} />
          </div>
        )}
        <div
          className={`px-2 pb-2 ${
            hoveredIndex !== nIndex ? "opacity-100" : "opacity-100 md:opacity-0 h-0"
          } ${hoveredIndex === index ? "md:mt-4 mt-6" : "mt-6"}`}
        >
          <p className="font-light text-[0.4rem] text-white">{subtitle}</p>
          <div className="flex justify-between">
            <p className="font-bold text-[0.82rem] text-white lg:transition-opacity md:duration-300">
              {title}
            </p>
            <GoArrowUpRight color="white" />
          </div>
        </div>
      </div>
      <p
        className={`text-white pb-2 px-2 text-[0.6rem] font-light lg:transition-opacity md:duration-300 ${
          hoveredIndex === index ? "opacity-100" : "opacity-100 md:opacity-0 h-0"
        }`}
      >
        {desc}
      </p>
    </div>
  );
};
export default FeaturePair;
