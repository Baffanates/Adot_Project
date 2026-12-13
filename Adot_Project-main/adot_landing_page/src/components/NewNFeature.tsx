
import React, { useState } from 'react'
import Image, { StaticImageData } from 'next/image'
import phone from '../../public/features/phone.png'
import medical from "../../public/features/medical-report.png"
import { AnimatePresence, motion } from 'framer-motion'


interface Feature {
  imageSrc: StaticImageData;
  title: string;
  description: string;
}

const features: Feature[] = [
  {
    imageSrc: medical,
    title: "Wellness Monitoring",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua."
  },
  {
    imageSrc: medical,
    title: "Feature 2",
    description: "Another feature description goes here."
  },
  {
    imageSrc: medical,
    title: "Feature 3",
    description: "Description for feature 3."
  },
  {
    imageSrc: medical,
    title: "Feature 4",
    description: "Description for feature 4."
  },
  {
    imageSrc: medical,
    title: "Feature 5",
    description: "Description for feature 5."
  },
  {
    imageSrc: medical,
    title: "Feature 6",
    description: "Description for feature 6."
  }
]
const FeatureCard: React.FC<Feature & { isHovered: boolean; setIsHovered: (hovered: boolean) => void; }> = ({ imageSrc, title, description, isHovered, setIsHovered }) => {
    return (
      <motion.div
        className="relative flex flex-col items-center p-4 bg-white rounded-lg shadow-md cursor-pointer"
        onMouseEnter={() => setIsHovered(true)}
        onMouseLeave={() => setIsHovered(false)}
        layout
      >
        <Image src={imageSrc} alt={title} width={100} height={100} />
        <h3 className="mt-4 text-xl font-bold">{title}</h3>
        <AnimatePresence>
          {isHovered && (
            <motion.p
              initial={{ opacity: 0, height: 0 }}
              animate={{ opacity: 1, height: 'auto' }}
              exit={{ opacity: 0, height: 0 }}
              className="mt-2 text-center"
            >
              {description}
            </motion.p>
          )}
        </AnimatePresence>
      </motion.div>
    );
  };
  
  const FeaturesSection: React.FC = () => {
    const [hoveredIndex, setHoveredIndex] = useState<number | null>(null);
  
    return (
      <div className="container mx-auto py-12">
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
          {features.slice(0, 3).map((feature, index) => (
            <motion.div key={index} layout>
              <FeatureCard
                {...feature}
                isHovered={hoveredIndex === index}
                setIsHovered={(hovered) => setHoveredIndex(hovered ? index : null)}
              />
            </motion.div>
          ))}
        </div>
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6 mt-6">
          {features.slice(3).map((feature, index) => (
            <motion.div key={index + 3} layout>
              <FeatureCard
                {...feature}
                isHovered={hoveredIndex === index + 3}
                setIsHovered={(hovered) => setHoveredIndex(hovered ? index + 3 : null)}
              />
            </motion.div>
          ))}
        </div>
      </div>
    );
  };
  
  export default FeaturesSection;