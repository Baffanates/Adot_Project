"use client";

import Image from "next/image";
import { IconType } from "react-icons/lib";
import { GrInstagram } from "react-icons/gr";
import { FaTelegram } from "react-icons/fa";
import { SiGmail } from "react-icons/si";
import Link from "next/link";
import a2svlogo from "../../public/common/a2svlogo.png";
import { useTranslations } from "next-intl";
import { useState } from "react";
import axios from 'axios';

interface SocialMediaProps {
    socialMediaItem: {
        id: number;
        link: string;
        Icon: IconType;
    };
}

const SocialMediaLink: React.FC<SocialMediaProps> = ({
    socialMediaItem: { id, link, Icon },
}) => {
    return (
        <>
            <Link
                href={link}
                target="_blank"
                className="bg-white mr-2 sm:mr-8 p-1.5 rounded-lg"
            >
                <Icon size={"32px"} className="opacty-40 text-primaryText" />
            </Link>
        </>
    );
};

export default function Footer() {
    const t = useTranslations("Footer");
    const socialMedias = [
        {
            id: 0,
            link: "https://www.instagram.com/adot.life/?hl=en",
            Icon: GrInstagram,
        },
        {
            id: 1,
            link: "https://t.me/+g9OmqcWHngVmMjE8",
            Icon: FaTelegram,
        },
        {
            id: 2,
            link: "mailto:contact-adot@a2sv.org",
            Icon: SiGmail,
        },
    ];

    const [formData, setFormData] = useState({
        name: "",
        email: "",
        message: ""
    });

    const handleChange = (e:any) => {
        const { name, value } = e.target;
        setFormData({
            ...formData,
            [name]: value
        });
    };

    const handleSubmit = async (e:any) => {
        e.preventDefault();
        
        try {
            const response = await axios.post("https://adot-backend-ij7jnmwh2q-zf.a.run.app/api/v1/admin/contact-us", formData);

            if (response.status !== 200) {
                throw new Error("Network response was not ok");
            }
    
            alert("Message sent successfully!");
            setFormData({
                name: "",
                email: "",
                message: ""
            });
        } catch (error) {
            console.error("There was a problem with your fetch operation:", error);
            alert("Failed to send message. Please try again later.");
        }
    };

    return (
        <main className="flex h-fit md:h-[500px] bg-primaryTex flex-col bg-no-repeat md:bg-defaultBg bg-primaryText md:bg-[url(~/public/common/footer-bg-1.png),_url(../../public/common/footer-bg-2.png)] md:bg-[bottom_left,_bottom_right] md:bg-[position:right_bottom_-90px,_left_0px_bottom_-130px,_left_0px_bottom_0px] md:bg-[length:4100px,_1440px]">
            <div className="md:grid md:grid-cols-2 lg:mx-10 px-4 lg:px-10">
                <div className="w-full md:mt-36 pt-12">
                    <div className="text-4xl w-fit flex lg:text-center font-semibold mx-auto mb-7 text-white leading-normal">
                        <div className="border-t-4 hidden sm:flex border-white w-10 mx-4 mt-6" />
                        <span className="flex">{t("contactUs")}</span>
                        <div className="border-t-4 hidden sm:flex border-white w-10 mx-4 mt-6" />
                    </div>
                    <p className="text-white flex w-full md:pl-12 lg:pl-28 md:pr-10 px-3 text-center text-md font-light">
                        {t("subtitle")}
                    </p>
                    <div className="flex md:pl-28 py-6 w-fit mx-auto md:mx-0 justify-start">
                        {socialMedias.map((socialItem, i) => (
                            <SocialMediaLink
                                key={i}
                                socialMediaItem={socialItem}
                            />
                        ))}
                    </div>
                </div>
                <div className="md:mt-16 px-4 md:ml-24 lg:ml-36 xl:ml-auto pt-6">
                    <form id="f" className="rounded pt-6 mb-4 " onSubmit={handleSubmit}>
                        <div className="mb-4">
                            <label className="block mx-auto md:mx-0 w-fit text-white text-sm mb-2">
                                {t("name")} *
                            </label>
                            <div className="flex">
                                <input
                                    className="shadow max-w-96 mx-auto xl:min-w-96 appearance-none w-full rounded-lg py-2 px-3 text-gray-700 leading-tight focus:outline-none focus:shadow-outline"
                                    type="text"
                                    name="name"
                                    value={formData.name}
                                    onChange={handleChange}
                                    placeholder="Jane Doe"
                                />
                            </div>
                        </div>
                        <div className="mb-4">
                            <label className="block mx-auto md:mx-0 w-fit text-white text-sm mb-2">
                                {t("email")} *
                            </label>
                            <div className="flex">
                                <input
                                    className="shadow max-w-96 mx-auto xl:min-w-96 appearance-none w-full rounded-lg py-2 px-3 text-gray-700 leading-tight focus:outline-none focus:shadow-outline"
                                    type="text"
                                    name="email"
                                    value={formData.email}
                                    onChange={handleChange}
                                    placeholder="jane@example.com"
                                />
                            </div>
                        </div>
                        <div className="mb-4">
                            <label className="block mx-auto md:mx-0 w-fit text-white text-sm mb-2">
                                {t("message")} *
                            </label>
                            <div className="flex">
                                <textarea
                                    className="shadow max-w-96 mx-auto xl:min-w-96 appearance-none w-full rounded-lg py-2 px-3 text-gray-700 leading-tight focus:outline-none focus:shadow-outline"
                                    id="username"
                                    name="message"
                                    value={formData.message}
                                    onChange={handleChange}
                                    rows={3}
                                    placeholder="Message..."
                                />
                            </div>
                        </div>
                        <div className="flex">
                            <button type="submit" className="py-2 px-6 md:mx-0 mx-auto bg-white text-primary rounded-full">
                                {t("submit")}
                            </button>
                        </div>
                    </form>
                </div>
            </div>
            <div className="flex just ify-between pt-3 text-white font-light text-sm border-t-1 px-6 sm:px-20 border-gray-300 w-full">
                <div className="flex text-center md:mx-0">
                    ©2024, All rights reserved
                </div>

                <div className="flex text-center mx-auto md:mx-0 md:ml-auto bg-slate-20">
                    Powered By
                    <Link href="https://a2sv.org" target="_blank">
                        <Image
                            src={a2svlogo}
                            width={100}
                            className="mx-4"
                            alt=""
                        />
                    </Link>
                </div>
            </div>
        </main>
    );
}
