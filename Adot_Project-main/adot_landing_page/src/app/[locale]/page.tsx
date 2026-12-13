"use client";

import Hero from "@/components/Hero";
import WhiteNavbar from "@/components/Navbar";
import Features from "@/components/Features";
import GetTheApp from "@/components/GetTheApp";
import FAQ from "@/components/FAQ";
import WhyAdot from "@/components/WhyAdot";
import Footer from "@/components/Footer";
import NewHero from "@/components/NewHero";
import JoinTelegram from "@/components/JoinTelegram";
import NewWhyAdot from "@/components/NewWhyAdot";
import DownloadAdot from "@/components/DownloadAdot";
import NewFeatures from "@/components/NewFeatures";
import NewFooter from "@/components/NewFooter";
import FeaturesSection from "@/components/NewNFeature";


function Home() {
    return (
        <div>
            <WhiteNavbar />
            <NewHero />

            {/* <FeaturesSection/> */}
            
            <NewFeatures />
            <DownloadAdot/>
            <NewWhyAdot />

            {/* <GetTheApp /> */}
            {/* <WhyAdot /> */}
         
            <JoinTelegram /> 
            <FAQ />
            <NewFooter />
        </div>
    );
}

export default Home;