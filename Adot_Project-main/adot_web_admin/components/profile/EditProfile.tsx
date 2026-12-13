"use client";

import { FC, useEffect, useState } from "react";
import { HiOutlineMail } from "react-icons/hi";
import { useSession } from "next-auth/react";
import { toast, ToastContainer } from "react-toastify";
import "react-toastify/dist/ReactToastify.css";
import { Avatar, Button, Skeleton } from "@nextui-org/react";
import { User } from "../../types/user";

import { zodResolver } from "@hookform/resolvers/zod";
import { SubmitHandler, useForm } from "react-hook-form";
import { UpdateProfileFormData, UpdateProfileSchema } from "@/types/form-data";
import { LuUser2 } from "react-icons/lu";
import { useGetProfileQuery, useUpdateProfileMutation } from "@/api/user-api";
import { TbEdit } from "react-icons/tb";

interface EditProfileProps {}

export const EditProfile: FC<EditProfileProps> = ({}) => {
    const [loading, setLoading] = useState(false);
    const { data, isSuccess } = useGetProfileQuery();

    useEffect(() => {
        if (isSuccess) {
            setUser(data.data.user);
        }
    }, [data, isSuccess]);

    const [user, setUser] = useState<
        Pick<User, "firstName" | "lastName" | "email" | "profileImage">
    >({
        firstName: "",
        lastName: "",
        email: "",
        profileImage: "",
    });

    const {
        register,
        handleSubmit,
        formState: { errors },
    } = useForm<UpdateProfileFormData>({
        mode: "onBlur",
        resolver: zodResolver(UpdateProfileSchema),
    });

    const showSuccessMessage = () => {
        toast.success("You have successfully updated!", {
            position: toast.POSITION.TOP_RIGHT,
        });
    };

    const showErrorMessage = () => {
        toast.error("Update failed. Please try again.", {
            position: toast.POSITION.TOP_RIGHT,
        });
    };

    const [updateTopic] = useUpdateProfileMutation();

    const onSubmit: SubmitHandler<UpdateProfileFormData> = async (data) => {
        setLoading(true);
        toast.dismiss();

        const { firstName, lastName, email } = data;

        const res: any = await updateTopic({ data });

        if (res && res.data.statusCode == 200) {
            showSuccessMessage();
        } else {
            showErrorMessage();
        }

        setLoading(false);
    };

    return (
        <div className="">
            <ToastContainer />
            <div className="bg-primary pt-8 pl-20 h-28 rounded-2xl my-5">
                {isSuccess ? (
                    <>
                        {user.profileImage ? (
                            <div className="w-28 h-28">
                                <Avatar
                                    src={user.profileImage}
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
                                name={user.firstName[0] + user.lastName[0]}
                                className="w-28 h-28 text-large z-1"
                            />
                        )}
                    </>
                ) : (
                    <Skeleton className="w-28 h-28 rounded-full text-large z-1" />
                )}
            </div>
            <div className="rounded-2xl relative flex flex-col mt-14 w-full bg-white border-1 outline-none focus:outline-none">
                {/*header*/}

                <div className="px-10 text-gray-500">
                    {/*body*/}
                    <form onSubmit={handleSubmit(onSubmit)}>
                        <div className="w-full grid grid-cols-2 h-full mt-6 mb-12">
                            <div className="col-span-1">
                                <div className="w-full pr-8 mt-4 pl-4">
                                    <span className="text-sm ml-2 mb-2 text-gray-400">
                                        First name
                                    </span>
                                    <div className="relative rounded-md mt-2">
                                        <div className="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
                                            <LuUser2
                                                className="h-5 w-5 text-gray-400"
                                                aria-hidden="true"
                                            />
                                        </div>
                                        <input
                                            id="firstName"
                                            type="text"
                                            {...register("firstName")}
                                            className={`block w-full h-11 rounded-full py-1.5 ${
                                                errors.firstName
                                                    ? "ring-1 ring-red-400"
                                                    : ""
                                            } pl-10 text-gray-900 bg-[#F2F2F2] placeholder:text-gray-400 sm:text-sm sm:leading-6`}
                                            defaultValue={user.firstName}
                                        />
                                    </div>
                                    {errors.firstName && (
                                        <span className="text-xs text-red-400 mt-1">
                                            {errors.firstName.message}
                                        </span>
                                    )}
                                </div>

                                <div className="w-full pr-8 mt-4 pl-4">
                                    <span className="text-sm ml-2 mb-2 text-gray-400">
                                        Last name
                                    </span>
                                    <div className="relative rounded-md mt-2">
                                        <div className="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
                                            <LuUser2
                                                className="h-5 w-5 text-gray-400"
                                                aria-hidden="true"
                                            />
                                        </div>
                                        <input
                                            id="lastName"
                                            type="text"
                                            {...register("lastName")}
                                            className={`block w-full h-11 rounded-full py-1.5 ${
                                                errors.lastName
                                                    ? "ring-1 ring-red-400"
                                                    : ""
                                            } pl-10 text-gray-800 bg-[#F2F2F2] placeholder:text-gray-400 sm:text-sm sm:leading-6`}
                                            defaultValue={user.lastName}
                                        />
                                    </div>
                                    {errors.lastName && (
                                        <span className="text-xs text-red-400 mt-1">
                                            {errors.lastName.message}
                                        </span>
                                    )}
                                </div>
                                <div className="w-ful pr-8 mt-4 pl-4">
                                    <span className="text-sm ml-2 mb-2 text-gray-400">
                                        Email
                                    </span>
                                    <div className="relative rounded-md mt-2">
                                        <div className="pointer-events-none absolute inset-y-0 left-0 flex items-center pl-3">
                                            <HiOutlineMail
                                                className="h-5 w-5 text-gray-400"
                                                aria-hidden="true"
                                            />
                                        </div>
                                        <input
                                            id="email"
                                            type="email"
                                            {...register("email")}
                                            className={`block w-full h-11 rounded-full py-1.5 ${
                                                errors.email
                                                    ? "ring-1 ring-red-400"
                                                    : ""
                                            } pl-10 text-gray-900 bg-[#F2F2F2] placeholder:text-gray-400 sm:text-sm sm:leading-6`}
                                            defaultValue={user.email}
                                        />
                                    </div>
                                    {errors.email && (
                                        <span className="text-xs text-red-400 mt-1">
                                            {errors.email.message}
                                        </span>
                                    )}
                                </div>
                            </div>
                            <div className="w-full col-span-1 text-sm pr-8 mt-4 pl-4">
                                <span className="text-sm ml-2 mb-2 text-gray-400">
                                    Bio
                                </span>
                                <textarea
                                    id="descriptionAmh"
                                    placeholder="Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore Loadipiscing elit, sed do eiusmod tempor incididunt ut labore "
                                    rows={11}
                                    className={`block w-full rounded-2xl border-gray-300 mt-2 bg-[#F2F2F2] placeholder:p-3 p-2.5 placeholder-gray-400`}
                                    autoComplete="off"
                                />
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

export default EditProfile;
