"use client";

import Image from "next/image";
import why1 from "../../public/common/why-1.png";
import why2 from "../../public/common/why-2.png";
import why3 from "../../public/common/why-3.png";
import { useTranslations } from "next-intl";
import { motion } from "framer-motion";

export default function NewWhyAdot() {
    const t = useTranslations("WhyAdot");

    const reasons = [
        {
            title: "first",
            subtitle: "firstDesc",
            img: why1,
        },
        {
            title: "second",
            subtitle: "secondDesc",
            img: why2,
        },
        {
            title: "third",
            subtitle: "thirdDesc",
            img: why3,
        },
    ];

    return (
        <motion.div
        whileInView={{ y: [200, 0], opacity: [0, 1] }}
                        transition={{ duration: 0.75 }}
        >
        <main
            id="why-adot"
            className="flex w-full mt-32 flex-col py-10 xl:px-20"
        >
            <div className="text-4xl flex text-center font-semibold mx-auto mb-10 text-primaryText leading-normal">
                <div className="lg:border-t-4 border-primaryText w-10 mx-4 mt-6" />
                    {t("title")}
                <div className="lg:border-t-4 border-primaryText w-10 mx-4 mt-6" />
            </div>
            
            <p className="text-subtitle w-full tracking-widest leading-10 px-4 sm:px-18 md:px-20 lg:px-24 xl:px-36 text-lg font-light mb-6 py-4 text-center">
                {t("description")}
            </p>
            
            <div className="grid grid-rows-3 grid-cols-2 md:grid-rows-2 md:grid-cols-3 lg:pl-20 sm:px-4 lg:gap-4 sm:gap-2">
                <div className="flex flex-col m-2 sm:m-4 p-2 px-4 space-x-2">
                    <div className="sm:p-2 p-1">
                        <svg xmlns="http://www.w3.org/2000/svg" width="42" height="42" fill="currentColor" className="bi bi-camera text-[#AD6E9D]" viewBox="0 0 16 16">
                            <path d="M15 12a1 1 0 0 1-1 1H2a1 1 0 0 1-1-1V6a1 1 0 0 1 1-1h1.172a3 3 0 0 0 2.12-.879l.83-.828A1 1 0 0 1 6.827 3h2.344a1 1 0 0 1 .707.293l.828.828A3 3 0 0 0 12.828 5H14a1 1 0 0 1 1 1zM2 4a2 2 0 0 0-2 2v6a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V6a2 2 0 0 0-2-2h-1.172a2 2 0 0 1-1.414-.586l-.828-.828A2 2 0 0 0 9.172 2H6.828a2 2 0 0 0-1.414.586l-.828.828A2 2 0 0 1 3.172 4z"/>
                            <path d="M8 11a2.5 2.5 0 1 1 0-5 2.5 2.5 0 0 1 0 5m0 1a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7M3 6.5a.5.5 0 1 1-1 0 .5.5 0 0 1 1 0"/>
                        </svg>
                    </div>
                    <div>
                        <h2 className="sm:text-lg text-[17px] font-semibold text-[#635961]">{t("firstReason")}</h2>
                        <p className="text-sm text-[#AD6E9D]">{t("firstSubtitle")}</p>
                    </div>
                </div>

                <div className="flex flex-col m-2 sm:m-4 p-2 px-4 space-x-2">
                    <div className="sm:p-2 p-1">
                        <svg xmlns="http://www.w3.org/2000/svg" width="42" height="42" fill="currentColor" className="bi bi-patch-question text-[#AD6E9D]" viewBox="0 0 16 16">
                            <path d="M8.05 9.6c.336 0 .504-.24.554-.627.04-.534.198-.815.847-1.26.673-.475 1.049-1.09 1.049-1.986 0-1.325-.92-2.227-2.262-2.227-1.02 0-1.792.492-2.1 1.29A1.7 1.7 0 0 0 6 5.48c0 .393.203.64.545.64.272 0 .455-.147.564-.51.158-.592.525-.915 1.074-.915.61 0 1.03.446 1.03 1.084 0 .563-.208.885-.822 1.325-.619.433-.926.914-.926 1.64v.111c0 .428.208.745.585.745"/>
                            <path d="m10.273 2.513-.921-.944.715-.698.622.637.89-.011a2.89 2.89 0 0 1 2.924 2.924l-.01.89.636.622a2.89 2.89 0 0 1 0 4.134l-.637.622.011.89a2.89 2.89 0 0 1-2.924 2.924l-.89-.01-.622.636a2.89 2.89 0 0 1-4.134 0l-.622-.637-.89.011a2.89 2.89 0 0 1-2.924-2.924l.01-.89-.636-.622a2.89 2.89 0 0 1 0-4.134l.637-.622-.011-.89a2.89 2.89 0 0 1 2.924-2.924l.89.01.622-.636a2.89 2.89 0 0 1 4.134 0l-.715.698a1.89 1.89 0 0 0-2.704 0l-.92.944-1.32-.016a1.89 1.89 0 0 0-1.911 1.912l.016 1.318-.944.921a1.89 1.89 0 0 0 0 2.704l.944.92-.016 1.32a1.89 1.89 0 0 0 1.912 1.911l1.318-.016.921.944a1.89 1.89 0 0 0 2.704 0l.92-.944 1.32.016a1.89 1.89 0 0 0 1.911-1.912l-.016-1.318.944-.921a1.89 1.89 0 0 0 0-2.704l-.944-.92.016-1.32a1.89 1.89 0 0 0-1.912-1.911z"/>
                            <path d="M7.001 11a1 1 0 1 1 2 0 1 1 0 0 1-2 0"/>
                        </svg>
                    </div>
                    <div>
                        <h2 className="lg:text-lg md:text-lg sm:text-lg text-[17px] font-semibold text-[#635961]">{t("secondReason")}</h2>
                        <p className="text-sm text-[#AD6E9D]">{t("secondSubtitle")}</p>
                    </div>
                </div>

                <div className="flex flex-col m-2 sm:m-4 p-2 px-4 space-x-2">
                    <div className="sm:p-2 p-1">
                        <svg xmlns="http://www.w3.org/2000/svg" width="42" height="42" fill="currentColor" className="bi bi-heart-pulse text-[#AD6E9D]" viewBox="0 0 16 16">
                            <path d="m8 2.748-.717-.737C5.6.281 2.514.878 1.4 3.053.918 3.995.78 5.323 1.508 7H.43c-2.128-5.697 4.165-8.83 7.394-5.857q.09.083.176.171a3 3 0 0 1 .176-.17c3.23-2.974 9.522.159 7.394 5.856h-1.078c.728-1.677.59-3.005.108-3.947C13.486.878 10.4.28 8.717 2.01zM2.212 10h1.315C4.593 11.183 6.05 12.458 8 13.795c1.949-1.337 3.407-2.612 4.473-3.795h1.315c-1.265 1.566-3.14 3.25-5.788 5-2.648-1.75-4.523-3.434-5.788-5"/>
                            <path d="M10.464 3.314a.5.5 0 0 0-.945.049L7.921 8.956 6.464 5.314a.5.5 0 0 0-.88-.091L3.732 8H.5a.5.5 0 0 0 0 1H4a.5.5 0 0 0 .416-.223l1.473-2.209 1.647 4.118a.5.5 0 0 0 .945-.049l1.598-5.593 1.457 3.642A.5.5 0 0 0 12 9h3.5a.5.5 0 0 0 0-1h-3.162z"/>
                        </svg>
                    </div>
                    <div>
                        <h2 className="lg:text-lg md:text-lg sm:text-lg text-[17px] font-semibold text-[#635961]">{t("thridReason")}</h2>
                        <p className="text-sm text-[#AD6E9D]">{t("thridSubtitle")}</p>
                    </div>
                </div>

                <div className="flex flex-col m-2 sm:m-4 p-2 px-4 space-x-2">
                    <div className="sm:p-2 p-1">
                        <svg xmlns="http://www.w3.org/2000/svg" width="42" height="42" fill="currentColor" className="bi bi-chat text-[#AD6E9D]" viewBox="0 0 16 16">
                            <path d="M2.678 11.894a1 1 0 0 1 .287.801 11 11 0 0 1-.398 2c1.395-.323 2.247-.697 2.634-.893a1 1 0 0 1 .71-.074A8 8 0 0 0 8 14c3.996 0 7-2.807 7-6s-3.004-6-7-6-7 2.808-7 6c0 1.468.617 2.83 1.678 3.894m-.493 3.905a22 22 0 0 1-.713.129c-.2.032-.352-.176-.273-.362a10 10 0 0 0 .244-.637l.003-.01c.248-.72.45-1.548.524-2.319C.743 11.37 0 9.76 0 8c0-3.866 3.582-7 8-7s8 3.134 8 7-3.582 7-8 7a9 9 0 0 1-2.347-.306c-.52.263-1.639.742-3.468 1.105"/>
                        </svg>
                    </div>
                    <div>
                        <h2 className="lg:text-lg md:text-lg sm:text-lg text-[17px] font-semibold text-[#635961]">{t("fourthReason")}</h2>
                        <p className="text-sm text-[#AD6E9D]">{t("fourthSubtitle")}</p>
                    </div>
                </div>

                <div className="flex flex-col m-2 sm:m-4 p-2 px-4 space-x-2">
                    <div className="sm:p-2 p-1">
                        <svg xmlns="http://www.w3.org/2000/svg" width="42" height="42" fill="currentColor" className="bi bi-lightning text-[#AD6E9D]" viewBox="0 0 16 16">
                            <path d="M5.52.359A.5.5 0 0 1 6 0h4a.5.5 0 0 1 .474.658L8.694 6H12.5a.5.5 0 0 1 .395.807l-7 9a.5.5 0 0 1-.873-.454L6.823 9.5H3.5a.5.5 0 0 1-.48-.641zM6.374 1 4.168 8.5H7.5a.5.5 0 0 1 .478.647L6.78 13.04 11.478 7H8a.5.5 0 0 1-.474-.658L9.306 1z"/>
                        </svg>
                    </div>
                    <div>
                        <h2 className="lg:text-lg md:text-lg sm:text-lg text-[17px] font-semibold text-[#635961]">{t("fifthReason")}</h2>
                        <p className="text-sm text-[#AD6E9D]">{t("fifthSubtitle")}</p>
                    </div>
                </div>

                <div className="flex flex-col m-2 sm:m-4 p-2 px-4 space-x-2">
                    <div className="sm:p-2 p-1">
                        <svg xmlns="http://www.w3.org/2000/svg" width="42" height="42" fill="currentColor" className="bi bi-check-circle text-[#AD6E9D]" viewBox="0 0 16 16">
                            <path d="M8 15A7 7 0 1 1 8 1a7 7 0 0 1 0 14m0 1A8 8 0 1 0 8 0a8 8 0 0 0 0 16"/>
                            <path d="m10.97 4.97-.02.022-3.473 4.425-2.093-2.094a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-1.071-1.05"/>
                        </svg>
                    </div>
                    <div>
                        <h2 className="lg:text-lg md:text-lg sm:text-lg text-[17px] font-semibold text-[#635961]">{t("sixthReason")}</h2>
                        <p className="text-sm text-[#AD6E9D]">{t("sixthSubtitle")}</p>
                    </div>
                </div>
            </div>
        </main>
        </motion.div>
    );
}