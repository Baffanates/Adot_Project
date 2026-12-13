"use client";

import { Member } from "../../types/adot-team";
import React, { FC } from "react";
import { FaLinkedin } from "react-icons/fa";
import { useTranslations } from "next-intl";

interface AdotMemberProps {
    member: Member;
}

const TeamCard: FC<AdotMemberProps> = ({ member }) => {
    const { name, title, description, image } = member;
    const t = useTranslations("TeamCard");
    
    return (
        <div className="flex justify-center">
            <div className=" max-w-[300px] min-w-[150px] mx-6 bg-red rounded-2xl shadow-lg">
                <img
                    className="w-full h-48 object-cover object-top rounded-t-2xl"
                    src={image}
                    alt={`${name}'s Image`}
                />
                <div className="px-6 py-4 sm-[300px] lg:h-[200px] overflow-y-auto">
                    <div className="font-semibold text-lg text-secondaryText60">
                        {t(`${name}`)}
                    </div>
                    <div className="text-xs text-secondaryText20">{t(`${title}`)}</div>
                    <p className="text-gray-400 text-sm font-light mt-4">
                        {t(`${description}`)}
                    </p>
                </div>
                <div className="pl-2 pb-2">
                    <a
                        href={`https://www.linkedin.com/in/${name
                            .toLowerCase()
                            .replace(/\s/g, "-")}`}
                        target="_blank"
                        rel="noopener noreferrer"
                    >
                        <FaLinkedin className="text-primary text-2xl cursor-pointer" />
                    </a>
                </div>
            </div>
        </div>
    );
};

export default TeamCard;
