"use client";

import React, { useState, useEffect } from "react";
import Image from "next/image";
import AdotWhite from "../../public/common/adot-logo-white.png";
import Adot from "../../public/common/adot-logo.png";
import Link from "next/link";
import { AnimatePresence, motion } from "framer-motion";
import { Popover } from "@headlessui/react";
import { useRouter } from "next/navigation";
import { usePathname } from "next/navigation";
import { LanguageSwitcher } from "./LanguageSwitcher";
import { useTranslations } from "next-intl";
import { IoIosMenu } from "react-icons/io";
import { IoChevronUp } from "react-icons/io5";

interface Links {
    name: string;
    link: string;
}

interface MobileLinkProps {
    href: string;
    content: string;
}

const links: Links[] = [
    { name: "home", link: "/" },
    { name: "features", link: "/#features" },
    { name: "whyAdot", link: "/#why-adot" },
    { name: "faq", link: "/#faq" },
    { name: "about", link: "/about" },
];

function MobileNavLink({ href, content }: MobileLinkProps) {
    return (
        <Popover.Button
            as={Link}
            href={href}
            className="block leading-7 tracking-tight text-sm font-medium text-gray-900"
        >
            {content}
        </Popover.Button>
    );
}

const WhiteNavbar: React.FC = () => {
    const router = useRouter();
    const pathname = usePathname();
    const paths = pathname.split("/");
    const t = useTranslations("Navbar");
    const map = new Map();

    map.set("en", 0);
    map.set("am", 0);
    map.set("about", 4);

    const [activeTab, setActiveTab] = useState(
        map.get(paths[paths.length - 1])
    );

    const changeLink = (i: number, link: string) => {
        setActiveTab(i);

        if (i == 4) router.push(link);
        else router.push(link);
    };

    const [scrolled, setScrolled] = useState(false);

    useEffect(() => {
        const handleScroll = () => {
            if (window.scrollY > 50) {
                setScrolled(true);
            } else {
                setScrolled(false);
            }
        };

        window.addEventListener("scroll", handleScroll);

        return () => {
            window.removeEventListener("scroll", handleScroll);
        };
    }, []);

    return (
        <header className={`sticky top-3 md:top-8 z-50 duration-100 ${scrolled ? 'mx-5 lg:mx-32' : 'mx-5'}`}>
            <nav className={`absolute top-0 left-0 w-full transition-colors duration-50 ${scrolled ? 'rounded-lg shadow-lg md:h-[65px] bg-primary backdrop-filter backdrop-blur-lg backdrop-brightness-75' : 'bg-transparent'}`}>
                <div className="relative z-50 flex items-center justify-between py-4 mx-auto px-4 sm:px-6 lg:px-10">
                    <div className={`relative flex items-center justify-between w-full duration-50 ${scrolled ? 'px-5 h-[30px]' : 'px-0'}`}>
                        <Link href={"/"}>
                            <Image
                                className="relative py-4"
                                src={AdotWhite}
                                alt="Adot Logo"
                                width={80}
                                height={30}
                                priority
                            />
                        </Link>
                        <div className="hidden lg-md:flex lg:gap-4 xl:gap-10">
                            {links.map(({ name, link }, index) => (
                                <button
                                    key={name}
                                    className="relative group perspective-1000 rounded-lg px-4 py-2 text-sm font-medium text-gray-500 transition-colors delay-150 hover:delay-0"
                                    onClick={() => changeLink(index, link)}
                                >
                                    {activeTab === index ? (
                                        <span className="relative font-medium z-10 text-white border-b-4 rounded-sm pb-1 border-white">
                                            {t(name)}
                                        </span>
                                    ) : (
                                        <span className="relative font-normal z-10 text-white group-hover:border-b-4 transition-colors group-hover:pb-1 group-hover:border-white group-hover:border-opacity-50">
                                            {t(name)}
                                        </span>
                                    )}
                                    
                                </button>
                            ))}
                        </div>
                        
                        <motion.div
                            className="box hidden sm:flex"
                            initial={{ opacity: 0, scale: 0.5 }}
                            animate={{ opacity: 1, scale: 1 }}
                        >
                            <LanguageSwitcher style={"text-white bg-transparent"}/>
                            <Link href="https://play.google.com/store/apps/details?id=org.a2sv.adot_mobile" target="_blank">
                                <button className="px-5 py-2 flex text-sm rounded-full font-medium bg-white text-primary">
                                    {t("getApp")}
                                </button>
                            </Link>
                               
                        </motion.div>
                    </div>
                    <div className="flex items-center justify-end gap-6 ml-2">
                        <Popover className="lg-md:hidden">
                            {({ open }) => (
                                <>
                                    <Popover.Button
                                        className="relative z-10 -m-2 inline-flex items-center rounded-lg stroke-gray-900 p-2 hover:bg-gray-200/50 hover:stroke-gray-600 active:stroke-gray-900 [&:not(:focus-visible)]:focus:outline-none"
                                        aria-label="Toggle site navigation"
                                    >
                                        {({ open }) =>
                                            open ? (
                                                <IoChevronUp className="h-6 w-6" />
                                            ) : (
                                                <IoIosMenu className="h-6 w-6 text-white" />
                                                // <ChevronUpIcon className="h-6 w-6 text-white" />
                                            )
                                        }
                                    </Popover.Button>
                                    <AnimatePresence initial={false}>
                                        {open && (
                                            <>
                                                <Popover.Overlay
                                                    static
                                                    as={motion.div}
                                                    initial={{ opacity: 0 }}
                                                    animate={{ opacity: 1 }}
                                                    exit={{ opacity: 0 }}
                                                    className="fixed inset-0 z-0 bg-gray-300/60 backdrop-blur"
                                                />
                                                <Popover.Panel
                                                    static
                                                    as={motion.div}
                                                    initial={{
                                                        opacity: 0,
                                                        y: -32,
                                                    }}
                                                    animate={{
                                                        opacity: 1,
                                                        y: 0,
                                                    }}
                                                    exit={{
                                                        opacity: 0,
                                                        y: -32,
                                                        transition: {
                                                            duration: 0.2,
                                                        },
                                                    }}
                                                    className="absolute inset-x-0 top-0 z-0 origin-top rounded-b-2xl bg-gray-50 px-6 pb-6 shadow-2xl shadow-gray-900/20"
                                                >
                                                    <Link href={"/"}>
                                                        <Image
                                                            className="relative pt-14"
                                                            src={Adot}
                                                            alt="Adot Logo"
                                                            width={150}
                                                            height={37}
                                                            priority
                                                        />
                                                    </Link>

                                                    <div className="space-y-4 pt-8 pb-4">
                                                        {links.map(
                                                            (
                                                                { name, link },
                                                                index
                                                            ) => (
                                                                <MobileNavLink
                                                                    key={name}
                                                                    href={link}
                                                                    content={t(
                                                                        name
                                                                    )}
                                                                />
                                                            )
                                                        )}
                                                        <LanguageSwitcher
                                                            style={
                                                                "text-white bg-primary"
                                                            }
                                                        />
                                                    </div>
                                                </Popover.Panel>
                                            </>
                                        )}
                                    </AnimatePresence>
                                </>
                            )}
                        </Popover>
                    </div>
                </div>
            </nav>
        </header>
    );
};

export default WhiteNavbar;
