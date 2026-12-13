import { StaticImageData } from "next/image";

export type Feature={
    title :string;
    subtitle:string;
    description:string;
    imageSrc:StaticImageData;
    color:string;
    card:number;

}