import React from "react";
import medical from "../../public/features/medical-report.png";
import phone from "../../public/features/phone.png";
import Image from "next/image";

function FeatureNewCard() {
  return (
    <div className="relative bg-[#7F779F] p-2 rounded-xl mb-4 mr-4">
      <div>
        <Image
          src={medical}
          width={100}
          height={100}
          className="mx-auto"
          alt=""
        />

        <p className="font-bold text-white text-center">Wellness Monitoring</p>
      </div>

      <p className="text-white mt-2 p-4">
        Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod
        tempor incididunt ut labore et dolore magna aliqua.
      </p>
    </div>
  );
}

export default FeatureNewCard;
