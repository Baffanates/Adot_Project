import AboutHero from "@/components/AboutHero";
import Team from "@/components/AdotTeam";
import Footer from "@/components/Footer";
import WhiteNavbar from "@/components/Navbar";
import NewFooter from "@/components/NewFooter";
import OurMission from "@/components/OurMission";
import Partners from "@/components/OurPartners";
import OurVision from "@/components/OurVision";

function About() {
    return (
        <div>
            <WhiteNavbar />
            <AboutHero />
            <OurMission />
            <OurVision />
            <Team />
            <Partners />
            <NewFooter />
        </div>
    );
}

export default About;
