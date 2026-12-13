"use client";

import { Card, CardHeader, CardBody } from "@nextui-org/react";
import Image from "next/image";
import why1 from "../../public/common/why-1.png";
import why2 from "../../public/common/why-2.png";
import why3 from "../../public/common/why-3.png";
import { useTranslations } from "next-intl";

export default function WhyAdot() {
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
        <main
            id="why-adot"
            className="flex mb-48 w-ful flex-col py-10 xl:px-20"
        >
            <div className="text-4xl flex lg:text-center font-semibold mx-auto mb-10 text-primaryText leading-normal">
                <div className="border-t-4 border-primaryText w-10 mx-4 mt-6" />
                {t("title")}
                <div className="border-t-4 border-primaryText w-10 mx-4 mt-6" />
            </div>
            <div className="flex overflow-x-auto no-scrollbar">
                <div className="flex mx-auto">
                    {reasons.map((reason, idx) => (
                        <Card
                            shadow="sm"
                            key={idx}
                            className="py-4 w-[282px] mx-6 border-none"
                        >
                            <CardHeader className="pb-0 pt-2 px-4 flex-col items-start">
                                <Image
                                    src={reason.img}
                                    className="mx-auto mt-5 w-14 h-14"
                                    alt=""
                                />
                                <h4 className="font-normal mx-auto mt-6 mb-2 text-large">
                                    {t(reason.title)}
                                </h4>
                                <p className="text-tiny mx-auto font-light my-4 text-gray-400 px-6 text-justify">
                                    {t(reason.subtitle)}
                                </p>
                            </CardHeader>
                            <CardBody className="overflow-visible py-2"></CardBody>
                        </Card>
                    ))}
                </div>
            </div>
        </main>
    );
}
