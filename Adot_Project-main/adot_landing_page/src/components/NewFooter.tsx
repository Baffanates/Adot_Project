"use client";

import Image from "next/image";
import { IconType } from "react-icons/lib";
import { GrInstagram } from "react-icons/gr";
import { FaTelegram } from "react-icons/fa";
import { SiGmail } from "react-icons/si";
import { FaLinkedinIn } from "react-icons/fa";
import { FaTwitter } from "react-icons/fa6";
import Link from "next/link";
import a2svlogo from "../../public/common/a2svlogo.png";
import { useTranslations } from "next-intl";
import { useState } from "react";
import axios from "axios";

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
        <Icon size={"32px"} className="text-[#bd77aa] hover:text-[#803d6f]" />
      </Link>
    </>
  );
};

export default function NewFooter() {
  const t = useTranslations("Footer");
  const socialMedias = [
    {
      id: 0,
      link: "mailto:contact-adot@a2sv.org",
      Icon: SiGmail,
    },
    {
      id: 1,
      link: "https://www.linkedin.com/company/adot-life/",
      Icon: FaLinkedinIn,
    },
    {
      id: 2,
      link: "https://instagram.com/_adot_pt?igshid=OGQ5ZDc2ODk2ZA==",
      Icon: GrInstagram,
    },
    {
      id: 3,
      link: "https://t.me/+g9OmqcWHngVmMjE8",
      Icon: FaTelegram,
    },
  ];

  const [formData, setFormData] = useState({
    name: "",
    email: "",
    message: "",
  });

  const handleChange = (e: any) => {
    const { name, value } = e.target;
    setFormData({
      ...formData,
      [name]: value,
    });
  };

  const handleSubmit = async (e: any) => {
    e.preventDefault();

    try {
      const response = await axios.post(
        "https://adot-backend-ij7jnmwh2q-zf.a.run.app/api/v1/admin/contact-us",
        formData
      );

      if (response.status !== 200) {
        throw new Error("Network response was not ok");
      }

      alert("Message sent successfully!");
      setFormData({
        name: "",
        email: "",
        message: "",
      });
    } catch (error) {
      console.error("There was a problem with your fetch operation:", error);
      alert("Failed to send message. Please try again later.");
    }
  };

  return (
    <main className="flex h-fit flex-col bg-no-repeat bg-cover md:bg-[url(~/public/common/Footer.png)] md:bg-white bg-[#AE709F] mt-16">
      <div className="md:flex mx-auto md:flex-row-reverse sm:flex-col lg:mx-10 lg:px-10">
        <div className="mx-auto lg:w-full md:mt-40 lg:ml-20 pt-12 lg:order-2">
          <div className="text-3xl w-fit lg:px-10 flex lg:text-center font-semibold mx-auto mt-10 mb-5 text-white leading-normal">
            <div className="border-t-4 hidden sm:flex sm:border-primary md:border-white md:w-14 w-7 mx-4 mt-6" />
            <span className="flex">{t("contactUs")}</span>
            <div className="border-t-4 hidden sm:flex sm:border-primary md:border-white md:w-14 w-7 mx-4 mt-6" />
          </div>
          <p className="text-white flex w-full md:pl-12 lg:pl-[11rem] md:pr-10 px-3 text-center md:text-sm sm:text-xl font-light leading-normal">
            {t("subtitle")}
          </p>
          <div className="flex md:pl-5 py-6 w-fit mx-auto md:mx-15 justify-start">
            {socialMedias.map((socialItem, i) => (
              <SocialMediaLink key={i} socialMediaItem={socialItem} />
            ))}
          </div>
        </div>
        <div className="md:mt-16 mx-auto lg:ml-36 xl:ml-auto pt-10 lg:order-1">
          <form
            className="justify-center rounded md:pt-16 lg:pt-8 mx-auto md:m-2 sm:w-80 w-full px-4"
            onSubmit={handleSubmit}
          >
            <div className="mb-4 mx-auto">
              <label className="block md:mx-0 w-fit text-white text-sm mb-2">
                {t("name")} *
              </label>
              <div className="flex">
                <input
                  className="shadow max-w-96 xl:min-w-96 appearance-none w-full rounded-[5px] py-2 px-3 text-sm text-gray-700 leading-tight focus:outline-none focus:shadow-outline"
                  type="text"
                  name="name"
                  value={formData.name}
                  onChange={handleChange}
                  placeholder=""
                />
              </div>
            </div>
            <div className="mb-4 mx-auto">
              <label className="block md:mx-0 w-fit text-white text-sm mb-2">
                {t("email")} *
              </label>
              <div className="flex">
                <input
                  className="shadow max-w-96 xl:min-w-96 appearance-none w-full rounded-[5px] py-2 px-3 text-sm text-gray-700 leading-tight focus:outline-none focus:shadow-outline"
                  type="text"
                  name="email"
                  value={formData.email}
                  onChange={handleChange}
                  placeholder=""
                />
              </div>
            </div>
            <div className="mb-4 mx-auto">
              <label className="block md:mx-0 w-fit text-white text-sm mb-2">
                {t("message")} *
              </label>
              <div className="flex">
                <textarea
                  className="shadow max-w-96 xl:min-w-96 appearance-none w-full rounded-[5px] py-2 px-3 text-sm text-gray-700 leading-tight focus:outline-none focus:shadow-outline"
                  id="username"
                  name="message"
                  value={formData.message}
                  onChange={handleChange}
                  rows={3}
                  placeholder=""
                />
              </div>
            </div>
            <div className="flex">
              <button
                type="submit"
                className="mt-3 md:mt-0 py-2 px-6 md:mx-0 mb-2 bg-white text-primary hover:text-[#803d6f] sm:border sm:border-[#803d6f] font-semibold rounded-full"
              >
                {t("submit")}
              </button>
            </div>
          </form>
        </div>
      </div>
      <div className="flex justify-between py-5 text-white font-light text-sm border-t-1 px-4 sm:px-20 border-gray-300 w-full">
        <div className="flex text-center md:mx-0">
          ©2024, All rights reserved
        </div>

        <div className="flex text-center ml-auto md:mx-0 md:ml-auto bg-slate-20">
          Powered By
          <Link href="https://a2sv.org" target="_blank">
            <Image src={a2svlogo} width={100} className="mx-2" alt="" />
          </Link>
        </div>
      </div>
    </main>
  );
}
