import type { Config } from 'tailwindcss'
import {nextui} from "@nextui-org/react";
import Hero from '@/components/Hero';

const config: Config = {
  content: [
    './src/pages/**/*.{js,ts,jsx,tsx,mdx}',
    './src/components/**/*.{js,ts,jsx,tsx,mdx}',
    './src/app/**/*.{js,ts,jsx,tsx,mdx}',
    "./node_modules/@nextui-org/theme/dist/**/*.{js,ts,jsx,tsx}"
  ],
  safelist: ['animate-fade-in-up', 'animate-fade-in-down'],
  theme: {
    extend: {
      colors: {
        primary: '#AE709F',
        success: '#4CD964',
        secondary: '#333333',
        title: '#333333',
        tableTitle:'#808080',
        subtitle: '#666666',
        bgTile: '#F9F9F9',
        archive:'#FF3B30',
        lightPrimary: '#FFF7FD',
        defaultBg: '#F9F4F8',
        primaryText: '#AD6E9D',
        secondaryText20:'#B1ACB0',
        secondaryText60:'#635961',
        heroTitle:"#CCDAFF",
      },
      backgroundImage: {
        'gradient-radial': 'radial-gradient(var(--tw-gradient-stops))',
        'gradient-conic':
          'conic-gradient(from 180deg at 50% 50%, var(--tw-gradient-stops))',
      },
      screens:{
        'lg-md':'1200px',
      }
    },
  },
  plugins: [nextui()],
}
export default config
