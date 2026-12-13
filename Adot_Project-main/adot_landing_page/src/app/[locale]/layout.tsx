"use client";

import "../globals.css";
import { Inter } from "next/font/google";
import "slick-carousel/slick/slick.css";
import "slick-carousel/slick/slick-theme.css";
import { Poppins } from "next/font/google";
import { NextUIProvider } from "@nextui-org/react";
import "../globals.css";
import dynamic from "next/dynamic";
import { locales } from "@/config";
import { AbstractIntlMessages, NextIntlClientProvider } from "next-intl";
import { ReactNode, useEffect, useState } from "react";
import notFound from "./not-found";

const inter = Inter({ subsets: ["latin"] });

const poppins = Poppins({
    subsets: ["latin"],
    display: "swap",
    variable: "--font-poppins",
    weight: ["100", "200", "300", "400", "500", "600", "700", "800", "900"],
});

type Props = {
    children: ReactNode;
    params: { locale: string };
};

function RootLayout({ children, params: { locale } }: Props) {
    const [messages, setMessages] = useState<AbstractIntlMessages | undefined>(
        undefined
    );

    if (!locales.includes(locale as any)) notFound();

    useEffect(() => {
        setMessages({});
        import(`../../../messages/${locale}.json`)
            .then((module) => {
                setMessages(module.default);
            })
            .catch(() => {
                notFound();
            });
    }, [locale]);
    return (
        <html lang={locale}>
            <body className={inter.className}>
                {messages !== undefined && messages !== null && (
                    <NextIntlClientProvider
                        locale={locale}
                        messages={messages}
                        timeZone="Africa/Addis_Ababa"
                    >
                        <NextUIProvider>
                            <div className="bg-defaultBg">
                                <main className={poppins.className}>
                                    {children}
                                </main>
                            </div>
                        </NextUIProvider>
                    </NextIntlClientProvider>
                )}
            </body>
        </html>
    );
}

export default dynamic(() => Promise.resolve(RootLayout), {
    ssr: false,
});
