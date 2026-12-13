import React from 'react'
import Image from 'next/image'
import { motion } from 'framer-motion'
import { StaticImageData } from 'next/image'

interface FeatureCardProps {
  imageSrc: StaticImageData;
  title: string;
  description: string;
  isHovered: boolean;
  setIsHovered: (hoverState: boolean) => void;
  pairedHovered: boolean;
}

const FeatureCard: React.FC<FeatureCardProps> = ({ imageSrc, title, description, isHovered, setIsHovered, pairedHovered }) => {
  return (
    <motion.div
      className="relative bg-[#7F779F] p-2 rounded-xl"
      onMouseEnter={() => setIsHovered(true)}
      onMouseLeave={() => setIsHovered(false)}
      animate={{ height: isHovered ? 'auto' : '100' }}
      transition={{ duration: 0.3 }}
    >
      <motion.div
        className="flex flex-col items-center"
        animate={{ scale: isHovered ? 0.9 : 1 }}
        transition={{ duration: 0.3 }}
      >
        <Image src={imageSrc} width={100} height={100} className="mx-auto" alt="" />
        {!pairedHovered && (
          <>
            <p className="text-xs text-white mt-2">Weight, Blood Pressure & Sugar Level</p>
            <p className="font-bold text-white">{title}</p>
          </>
        )}
      </motion.div>
      <motion.p
        initial={{ opacity: 0, height: 0 }}
        animate={{ opacity: isHovered ? 1 : 0, height: isHovered ? 'auto' : 0 }}
        transition={{ duration: 0.3 }}
        className="text-white mt-2"
      >
        {description}
      </motion.p>
      {pairedHovered && (
        <motion.div
          initial={{ opacity: 1 }}
          animate={{ opacity: pairedHovered ? 1 : 0 }}
          transition={{ duration: 0.3 }}
          className="absolute inset-0 flex rounded-xl items-center justify-center bg-[#7F779F]"
        >
          <Image src={imageSrc} width={100} height={100} className="mx-auto" alt="" />
        </motion.div>
      )}
    </motion.div>
  )
}

export default FeatureCard
