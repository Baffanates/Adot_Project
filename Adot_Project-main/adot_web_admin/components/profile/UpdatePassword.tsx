"use client";

import { FC, useEffect, useState } from "react";
import { signIn } from "next-auth/react";
import { toast, ToastContainer } from "react-toastify";
import "react-toastify/dist/ReactToastify.css";
import { useRouter } from "next/router";
import { Avatar, Button } from "@nextui-org/react";

import { zodResolver } from "@hookform/resolvers/zod";
import { SubmitHandler, useForm } from "react-hook-form";
import { AddUserFormData, AddUserSchema } from "@/types/form-data";
import { MdOutlineLock } from "react-icons/md";
import { useGetProfileQuery } from "@/api/user-api";
import { TbEdit } from "react-icons/tb";

interface UpdatePasswordProps {}

export const UpdatePassword: FC<UpdatePasswordProps> = ({}) => {
    const [loading, setLoading] = useState(false);
    const router = useRouter();
    const { data } = useGetProfileQuery();

    const {
        register,
        handleSubmit,
        formState: { errors },
    } = useForm<AddUserFormData>({
        mode: "onBlur",
        resolver: zodResolver(AddUserSchema),
    });

    const showSuccessMessage = () => {
        toast.success("You have successfully logged in!", {
            position: toast.POSITION.TOP_RIGHT,
        });
    };

    const showErrorMessage = () => {
        toast.error("Login failed. Please try again.", {
            position: toast.POSITION.TOP_RIGHT,
        });
    };

    const onSubmit: SubmitHandler<AddUserFormData> = async (data) => {
        setLoading(true);
        toast.dismiss();

        const { email } = data;

        const dataToSend = {
            email: email,
            redirect: false,
        };

        const res = await signIn("credentials", dataToSend);

        if (res && res.status == 200) {
            showSuccessMessage();
            setTimeout(() => {
                router.push("/");
            }, 500);
        } else {
            showErrorMessage();
        }

        setLoading(false);
    };

    return (
        <div className="">
            <ToastContainer />
            <div className="bg-primary pt-8 pl-20 h-28 rounded-2xl my-5">
                {data?.data.user.profileImage ? (
                    <div className="w-28 h-28">
                        <Avatar
                            src={data?.data.user.profileImage}
                            className="w-28 h-28 text-large"
                        />

                        <TbEdit className="h-8 w-8 rounded-full flex -mt-6 ml-auto text-primary border border-primary bg-lightPrimary relative z-10 p-1.5">
                            {" "}
                            <input
                                id="upload"
                                type="file"
                                className="hidden"
                                accept="image/*"
                            />
                        </TbEdit>
                    </div>
                ) : (
                    <Avatar
                        name={
                            data
                                ? data?.data.user.firstName[0] +
                                  data?.data.user.lastName[0]
                                : ""
                        }
                        className="w-28 h-28 text-large z-1"
                    />
                )}
            </div>
            <div className="rounded-2xl relative flex flex-col mt-14 w-1/2 bg-white border-1 outline-none focus:outline-none">
                {/*header*/}

                <div className="px-10 text-gray-500">
                    {/*body*/}
                    <form onSubmit={handleSubmit(onSubmit)}>
                        <div className="w-full h-full mt-6 mb-12">
                            <div className="w-full col-span-1 pr-8 mt-4 pl-4">
                                <span className="text-sm ml-2 mb-2 text-gray-400">
                                    Old Password
                                </span>
                                <div className="relative rounded-md mt-2">
                                    <div className="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
                                        <MdOutlineLock
                                            className="h-5 w-5 text-gray-400"
                                            aria-hidden="true"
                                        />
                                    </div>
                                    <input
                                        id="email"
                                        type="password"
                                        {...register("firstName")}
                                        className={`block w-full h-11 rounded-full py-1.5 ${
                                            errors.firstName
                                                ? "ring-1 ring-red-400"
                                                : ""
                                        } pl-10 text-gray-900 bg-[#F2F2F2] placeholder:text-gray-400 sm:text-sm sm:leading-6`}
                                        placeholder="********"
                                    />
                                </div>
                                {errors.firstName && (
                                    <span className="text-xs text-red-400 mt-1">
                                        {errors.firstName.message}
                                    </span>
                                )}
                            </div>

                            <div className="w-full col-span-1 pr-8 mt-4 pl-4">
                                <span className="text-sm ml-2 mb-2 text-gray-400">
                                    New Password
                                </span>
                                <div className="relative rounded-md mt-2">
                                    <div className="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
                                        <MdOutlineLock
                                            className="h-5 w-5 text-gray-400"
                                            aria-hidden="true"
                                        />
                                    </div>
                                    <input
                                        id="email"
                                        type="password"
                                        {...register("lastName")}
                                        className={`block w-full h-11 rounded-full py-1.5 ${
                                            errors.lastName
                                                ? "ring-1 ring-red-400"
                                                : ""
                                        } pl-10 text-gray-900 bg-[#F2F2F2] placeholder:text-gray-400 sm:text-sm sm:leading-6`}
                                        placeholder="********"
                                    />
                                </div>
                                {errors.lastName && (
                                    <span className="text-xs text-red-400 mt-1">
                                        {errors.lastName.message}
                                    </span>
                                )}
                            </div>
                            <div className="w-full col-span-1 pr-8 mt-4 pl-4">
                                <span className="text-sm ml-2 mb-2 text-gray-400">
                                    Confirm Password
                                </span>
                                <div className="relative rounded-md mt-2">
                                    <div className="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
                                        <MdOutlineLock
                                            className="h-5 w-5 text-gray-400"
                                            aria-hidden="true"
                                        />
                                    </div>
                                    <input
                                        id="email"
                                        type="password"
                                        {...register("email")}
                                        className={`block w-full h-11 rounded-full py-1.5 ${
                                            errors.email
                                                ? "ring-1 ring-red-400"
                                                : ""
                                        } pl-10 text-gray-900 bg-[#F2F2F2] placeholder:text-gray-400 sm:text-sm sm:leading-6`}
                                        placeholder="********"
                                    />
                                </div>
                                {errors.email && (
                                    <span className="text-xs text-red-400 mt-1">
                                        {errors.email.message}
                                    </span>
                                )}
                            </div>
                        </div>

                        {/*footer*/}
                        <div className="flex items-center col-span-2 mx-auto justify-end px-6 mb-6">
                            <Button
                                className="outline text-primary border-1 border-primary bg-white text-sm px-7 py-2 rounded-full outline-none focus:outline-none mr-5 mb-1 ease-linear transition-all duration-150"
                                type="button"
                            >
                                Cancel
                            </Button>
                            <Button
                                className="text-white bg-primary text-sm px-8 py-2 rounded-full outline-none focus:outline-none mr-1 mb-1 ease-linear transition-all duration-150"
                                type="submit"
                                isDisabled={Object.keys(errors).length > 0}
                                isLoading={loading}
                            >
                                Save
                            </Button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    );
};

export default UpdatePassword;
