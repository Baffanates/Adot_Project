import React, { useState } from "react";
import { Feature } from "../../types/feature";
import { StaticImageData } from "next/image";
import Image from "next/image";
import { GoArrowUpRight } from "react-icons/go";

interface FeaturesMobileViewCardProps {
  title: string;
  desc: string;
  subtitle: string;
  image: StaticImageData;
  card: number;
}

const MobileViewFeatures: React.FC<{ features: Feature[] }> = ({
  features,
}) => {
  // Split the features into two columns
  const firstColumn = features.slice(0, 3);
  const secondColumn = features.slice(3, 6);

  return (
    <div className="md:hidden flex flex-row justify-center mx-auto px-2">
      <div className="flex flex-col gap-3 w-full md:w-1/2">
        {firstColumn.map((feature, index) => (
          <FeaturesMobileViewCard
            key={index}
            title={feature.title}
            desc={feature.description}
            subtitle={feature.subtitle}
            image={feature.imageSrc}
            card={feature.card}
          />
        ))}
      </div>
      <div className="flex flex-col gap-3 w-full md:w-1/2">
        {secondColumn.map((feature, index) => (
          <FeaturesMobileViewCard
            key={index}
            title={feature.title}
            desc={feature.description}
            subtitle={feature.subtitle}
            image={feature.imageSrc}
            card={feature.card}
          />
        ))}
      </div>
    </div>
  );
};

const FeaturesMobileViewCard: React.FC<FeaturesMobileViewCardProps> = ({
  title,
  desc,
  subtitle,
  image,
  card,
}) => {
  const [hovered, setHovered] = useState<Boolean>(false);
  return (
    <div
      className={`relative mx-auto ${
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
      } opacity-80 rounded-xl mb-4 lg:transition-all lg:duration-300 w-[94%] h-full flex flex-col justify-between`}
      onMouseEnter={() => setHovered(true)}
      onMouseLeave={() => setHovered(false)}
    >
      <div className="relative flex flex-col justify-between h-full">
        <div className="h-[3.4rem] mb-2">
          <Image
            className="flex lg:hidden mx-auto mt-2"
            src={image}
            width={
              card === 6 || card === 2 || card === 3 || card == 4 ? 60 : 50
            }
            height={
              card === 6 || card === 2 || card === 3 || card == 4 ? 60 : 50
            }
            alt={""}
          />
        </div>

        <div className="mx-4 my-2 flex-1 flex flex-col ">
          <div className="pb-2 opacity-100">
            <div className="flex justify-between">
              <p className="font-bold text-[0.7rem] text-white lg:transition-opacity lg:duration-300">
                {title}
              </p>
              <GoArrowUpRight color="white" />
            </div>
            <p className="font-light text-[0.4rem] text-white">
              {subtitle}
            </p>
          </div>

          <p
            className={`text-white text-[0.6rem] font-light opacity-100 ${
              hovered ? "visible" : "hidden"
            }`}
          >
            {desc}
          </p>
        </div>
      </div>
    </div>
  );
};

export default MobileViewFeatures;
