import React, { useState } from 'react'
import Image, { StaticImageData } from 'next/image'
import phone from '../../public/features/phone.png'
import FeatureCard from './FeatureCard'
import medical from "../../public/features/medical-report.png"
import { useTranslations } from 'next-intl'


interface Feature {
  imageSrc: StaticImageData;
  title: string;
  description: string;
}


const FeatureGrid: React.FC = () => {
  const [hoveredIndex, setHoveredIndex] = useState<number | null>(null);

  const t = useTranslations("Features");

  const features: Feature[] = [
    {
      imageSrc: medical,
      title: t("firstFeature"),
      description: t("firstFeatureDesc")
    },
    {
      imageSrc: medical,
      title: t("secondFeature"),
      description: t("secondFeatureDesc")
    },
    {
      imageSrc: medical,
      title: t("thirdFeature"),
      description: t("thirdFeatureDesc")
    },
    {
      imageSrc: medical,
      title: t("fourthFeature"),
      description: t("fourthFeatureDesc")
    },
    {
      imageSrc: medical,
      title: t("fifthFeature"),
      description: t("fifthFeatureDesc")
    },
    {
      imageSrc: medical,
      title: t("sixthFeature"),
      description: t("sixthFeatureDesc")
    }
  ]

  return (
    <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
      <Image src={phone} width={400} height={400} className="mx-auto" alt="Phone" />
      <div className="grid grid-cols-1 gap-4">
        <div className="grid grid-cols-3 gap-4">
          {features.slice(0, 3).map((feature, index) => (
            <FeatureCard
              key={index}
              imageSrc={feature.imageSrc}
              title={feature.title}
              description={feature.description}
              isHovered={hoveredIndex === index}
              setIsHovered={(hoverState) => setHoveredIndex(hoverState ? index : null)}
              pairedHovered={hoveredIndex === index + 3}
            />
          ))}
        </div>
        <div className="grid grid-cols-3 gap-4">
          {features.slice(3, 6).map((feature, index) => (
            <FeatureCard
              key={index + 3}
              imageSrc={feature.imageSrc}
              title={feature.title}
              description={feature.description}
              isHovered={hoveredIndex === index + 3}
              setIsHovered={(hoverState) => setHoveredIndex(hoverState ? index + 3 : null)}
              pairedHovered={hoveredIndex === index}
            />
          ))}
        </div>
      </div>
    </div>
  )
}

export default FeatureGrid
