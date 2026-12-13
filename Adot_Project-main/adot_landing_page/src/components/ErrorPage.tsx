"use client";

import Image from "next/image";
import Link from "next/link";
import React from "react";
import { BsArrowLeftShort } from "react-icons/bs";

interface ErrorPageProps {
    imageName?: string;
    title?: string;
    description?: string;
    className?: string;
    showBackButton?: boolean;
}

const ErrorPage: React.FC<ErrorPageProps> = ({
    imageName = "server-down.svg",
    title = "Something went wrong",
    description,
    className,
    showBackButton,
}) => {
    return (
        <div
            className={`fixed bg-primary/10 w-full h-full flex flex-col items-center justify-center ${className}`}
        >
            <Image
                src={`/assets/errors/${imageName}`}
                alt={title}
                width={250}
                height={100}
            />
            <h5 className="mt-2 text-gray-900 font-epilogue">{title}</h5>
            <h6 className="text-gray-700">{description}</h6>
            {showBackButton && (
                <Link href="/">
                    <button
                        color="indigo"
                        className="bg-primary flex gap-1 items-center mt-3 shadow-none"
                    >
                        <BsArrowLeftShort size={25} />
                        Return to Home
                    </button>
                </Link>
            )}
        </div>
    );
};

export default ErrorPage;
