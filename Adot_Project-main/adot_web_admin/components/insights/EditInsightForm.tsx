"use client";

import { FC, useState } from "react";

import Image from "next/image";
import { useGetAllTopicsQuery } from "../../api/topic-api";
import { Topic } from "@/types/topic";

import { toast, ToastContainer } from "react-toastify";
import "react-toastify/dist/ReactToastify.css";
import { useRouter } from "next/router";
import { Button, Select, SelectItem } from "@nextui-org/react";
import { Insight, InsightFormData } from "@/types/insight";
import { useEditInsightMutation } from "@/api/insight-api";
import { EditInsightFormData, EditInsightSchema } from "@/types/form-data";
import { zodResolver } from "@hookform/resolvers/zod";
import { useForm } from "react-hook-form";

interface EditInsightFormProps {
    insight: Insight;
}

export const EditInsightForm: FC<EditInsightFormProps> = ({ insight }) => {
    const { data, isFetching, isError, isSuccess } = useGetAllTopicsQuery();
    const [loading, setLoading] = useState(false);
    const router = useRouter();

    const {
        register,
        handleSubmit,
        getValues,
        formState: { errors },
    } = useForm<EditInsightFormData>({
        mode: "onBlur",
        resolver: zodResolver(EditInsightSchema),
    });

    const showSuccessMessage = () => {
        toast.success("You have successfully updated an insight!", {
            position: toast.POSITION.TOP_RIGHT,
        });
    };

    const showErrorMessage = () => {
        toast.error("Creation failed. Please try again.", {
            position: toast.POSITION.TOP_RIGHT,
        });
    };
    const strs = insight.thumbnailImage?.split("/");

    let topics: Topic[] = [];

    if (isSuccess) {
        topics = data.data;
    }
    const [insightData, setInsightData] = useState<InsightFormData>({
        thumbnailImageFile: undefined,
        topic: insight?.topic || "",
        rank: insight?.rank || 0,
        title: insight?.versions?.[0].title || "",
        description: insight?.versions?.[0].content || "",
        titleAmh: insight?.versions?.[1].title || "",
        descriptionAmh: insight?.versions?.[1].content || "",
        category: insight?.topic || "653a501efd4ad76e9b9e9b41",
        reference: ["Doctor"],
        stage: insight?.stage || 1,
        reviewer: "654dce5811de6889bc7d5bc6",
    });

    const [updateInsight] = useEditInsightMutation();
    const [previewUrl, setPreviewUrl] = useState<string | undefined>(
        insight?.thumbnailImage
    );
    const [fileName, setFileName] = useState<string | undefined>(
        strs[strs.length - 1]
    );

    const handleChange = (file?: File) => {
        if (!file) {
            return;
        }
        setFileName(file.name);
        setPreviewUrl(URL.createObjectURL(file));
    };

    const selectedTopic: Topic[] = topics.filter(
        (topic) => topic._id == insightData.topic
    );

    const removeImage = () => {
        setFileName(undefined);
        setPreviewUrl(undefined);
    };

    const editInsight = async (e: any) => {
        setLoading(true);

        if (!(insightData.thumbnailImageFile || previewUrl)) {
            return;
        }

        const dataToSend = new FormData();
        dataToSend.append("topic", insightData.topic);
        dataToSend.append("category", insightData.category);
        dataToSend.append("rank", insightData.rank.toString());
        if (insightData.thumbnailImageFile) {
            dataToSend.append("file", insightData.thumbnailImageFile);
        }
        dataToSend.append("stage", insightData.stage.toString());
        dataToSend.append("reviewer", insightData.reviewer.toString());
        for (const referenceValue of insightData.reference) {
            dataToSend.append("reference[]", referenceValue);
        }

        dataToSend.append("versions[0][content]", insightData.description);
        dataToSend.append("versions[0][language]", "English");
        dataToSend.append("versions[0][title]", insightData.title);

        dataToSend.append("versions[1][content]", insightData.descriptionAmh);
        dataToSend.append("versions[1][language]", "Amharic");
        dataToSend.append("versions[1][title]", insightData.titleAmh);
        const res: any = await updateInsight({
            data: dataToSend,
            id: insight._id,
        });

        if (res.data.statusCode == "200") {
            showSuccessMessage();
            setTimeout(() => {
                router.push("/insights");
            }, 2000);
        } else {
            showErrorMessage();
        }

        setLoading(false);
    };

    // Destructure data
    const { ...allData } = insightData;

    // Disable submit button until all fields are filled in
    const canSubmit = [...Object.values(allData)].every(Boolean);

    return (
        <div className="flex w-full text-sm text-secondary flex-col items-center sm:justify-center">
            <ToastContainer aria-hidden="true" />
            <div className="w-full rounded-md bg-white px-6 py6">
                <form
                    action=""
                    onSubmit={handleSubmit(editInsight)}
                  
                >
                     <div className="w-full mb-6 mt-2">
                        <label
                            htmlFor="fullName"
                            className="mb-2 block font-normal text-sm"
                        >
                            Rank
                            <span className="text-red-500">*</span>
                        </label>
                        <div className="flex flex-col items-start">
                            <input
                                type="number"
                                placeholder="Eg. 2"
                                className={`block w-1/4 ${
                                    errors.rank ? "ring-1 ring-red-400" : ""
                                } rounded-lg border border-gray-300 p-2.5 placeholder-gray-300 focus:border-gray-600  bg-gray-50 `}
                                {...register("rank")}
                                value={insightData.rank}
                                onChange={(e) => {
                                   
                                        setInsightData({
                                            ...insightData,
                                            rank: parseInt(e.target.value),
                                        });
                                }}
                            />
                        </div>
                        {errors.rank && (
                            <span className="text-xs text-red-400 ml-2 mt-1">
                                {errors.rank.message}
                            </span>
                        )}
                    </div>
                    <div   className="group grid grid-cols-2">
                    <div className="cols-span-1 mr-8">
                        <label
                            aria-hidden="true"
                            htmlFor="fullName"
                            className="mb-2 block"
                        >
                            Inisght title{" "}
                            <span className="text-red-500">*</span>
                        </label>
                        <div className="flex flex-col items-start">
                            <input
                                aria-hidden="true"
                                type="text"
                                {...register("title")}
                                placeholder="Please write the title of your insight in English here."
                                value={insightData.title}
                                className={`block w-full ${
                                    errors.title ? "ring-1 ring-red-400" : ""
                                } rounded-lg border border-gray-300 p-2.5 placeholder-gray-300 focus:border-gray-600  bg-gray-50 `}
                                required
                                onChange={(e) => {
                                    setInsightData({
                                        ...insightData,
                                        title: e.target.value,
                                    });
                                }}
                            />
                        </div>
                        {errors.title && (
                            <span className="text-xs text-red-400 ml-2 mt-1">
                                {errors.title.message}
                            </span>
                        )}
                    </div>

                    <div className={""}>
                        <label htmlFor="fullName" className="mb-2 block">
                            የግንዛቤ ርዕስ <span className="text-red-500">*</span>
                        </label>
                        <div className="flex flex-col items-start">
                            <input
                                type="text"
                                {...register("titleAmh")}
                                required
                                placeholder="እባክዎ የመደብ ርዕስ በአማርኛ እዚህ ይጻፉ።"
                                className={`block w-full ${
                                    errors.titleAmh ? "ring-1 ring-red-400" : ""
                                } rounded-lg border border-gray-300 p-2.5 placeholder-gray-300 focus:border-gray-600  bg-gray-50 `}
                                value={insightData.titleAmh}
                                onChange={(e) => {
                                    setInsightData({
                                        ...insightData,
                                        titleAmh: e.target.value,
                                    });
                                }}
                            />
                        </div>
                        {errors.titleAmh && (
                            <span className="text-xs text-red-400 ml-2 mt-1">
                                {errors.titleAmh.message}
                            </span>
                        )}
                    </div>

                    <div className="mt-4 mr-8">
                        <label htmlFor="email" className="mb-2 block">
                            Detail <span className="text-red-500">*</span>
                        </label>
                        <div className="flex flex-col items-start">
                            <textarea
                                id="datail"
                                {...register("description")}
                                placeholder="Details..."
                                rows={6}
                                className={`block w-full ${
                                    errors.description
                                        ? "ring-1 ring-red-400"
                                        : ""
                                } rounded-lg border border-gray-300 bg-gray-50 p-2.5 placeholder-gray-300`}
                                autoComplete="off"
                                required
                                onChange={(e) => {
                                    setInsightData({
                                        ...insightData,
                                        description: e.target.value,
                                    });
                                }}
                                value={insightData.description}
                            />
                        </div>
                        {errors.description && (
                            <span className="text-xs text-red-400 ml-2 mt-1">
                                {errors.description.message}
                            </span>
                        )}
                    </div>

                    <div className="mt-4">
                        <label htmlFor="email" className="mb-2 block">
                            ዝርዝር <span className="text-red-500">*</span>
                        </label>
                        <div className="flex flex-col items-start">
                            <textarea
                                id="detailAmh"
                                {...register("descriptionAmh")}
                                placeholder="ዝርዝሮችን እዚህ ይጻፉ።"
                                rows={6}
                                value={insightData.descriptionAmh}
                                className={`block w-full ${
                                    errors.descriptionAmh
                                        ? "ring-1 ring-red-400"
                                        : ""
                                } rounded-lg border border-gray-300 bg-gray-50 p-2.5 placeholder-gray-300`}
                                autoComplete="off"
                                required
                                onChange={(e) => {
                                    setInsightData({
                                        ...insightData,
                                        descriptionAmh: e.target.value,
                                    });
                                }}
                            />
                        </div>
                        {errors.descriptionAmh && (
                            <span className="text-xs text-red-400 ml-2 mt-1">
                                {errors.descriptionAmh.message}
                            </span>
                        )}
                    </div>

                    <div className="mt-6 col-span-2">
                        <label
                            aria-hidden="true"
                            htmlFor="email"
                            className="mt-2 block text-gray-700"
                        >
                            Upload insight photo{" "}
                            <span className="text-red-500">*</span>
                        </label>
                        <section
                            aria-hidden="true"
                            className="container w-full mx-auto items-center"
                        >
                            <div className="pb-6 pt-4">
                                <div
                                    id="image-preview"
                                    className={`w-full overflow-hidden mb-4 h-56 bg-gray-50  ${
                                        errors.thumbnailImageFile
                                            ? "border-dashed border-1 border-red-400"
                                            : "border-dashed border-2 border-gray-300"
                                    } rounded-lg items-center mx-auto text-center cursor-pointer`}
                                >
                                    {!previewUrl ? (
                                        <div className="m-6 my-10">
                                            <input
                                                aria-hidden="true"
                                                id="upload"
                                                type="file"
                                                {...register(
                                                    "thumbnailImageFile"
                                                )}
                                                onChange={(e) => {
                                                    const files =
                                                        e.target.files || [];

                                                    handleChange(files[0]);
                                                }}
                                                className="hidden"
                                                accept="image/*"
                                            />
                                            <label
                                                aria-hidden="true"
                                                htmlFor="upload"
                                                className="cursor-pointer"
                                            >
                                                <svg
                                                    xmlns="http://www.w3.org/2000/svg"
                                                    fill="none"
                                                    viewBox="0 0 24 24"
                                                    strokeWidth="1.5"
                                                    stroke="currentColor"
                                                    className="w-8 h-8 text-gray-700 mx-auto mb-4"
                                                >
                                                    <path
                                                        strokeLinecap="round"
                                                        strokeLinejoin="round"
                                                        d="M3 16.5v2.25A2.25 2.25 0 005.25 21h13.5A2.25 2.25 0 0021 18.75V16.5m-13.5-9L12 3m0 0l4.5 4.5M12 3v13.5"
                                                    />
                                                </svg>
                                                <h5
                                                    aria-hidden="true"
                                                    className="mb-2 text-xl font-medium tracking-tight text-gray-700"
                                                >
                                                    Choose a picture to upload 
                                                </h5>
                                                <p className="font-light text-sm text-gray-400 md:px-6">
                                                    <b className="text-gray-600">
                                                        JPG, PNG, or JPEG
                                                    </b>{" "}
                                                    format upto 2MB.
                                                </p>
                                            </label>
                                        </div>
                                    ) : (
                                        <Image
                                            aria-hidden="true"
                                            className="mx-auto mt-0.5"
                                            src={previewUrl}
                                            alt={""}
                                            width={400}
                                            height={150}
                                        />
                                    )}
                                </div>

                                {previewUrl && (
                                    <button
                                        aria-hidden="true"
                                        onClick={removeImage}
                                        className="flex justify-center w-fit items-center m-1 font-medium py-1 px-2 bg-white rounded-full text-primary border border-primary"
                                    >
                                        <div className="text-xs font-normal leading-none flex-initial">
                                            {fileName}
                                        </div>
                                        <div className="flex flex-auto flex-row-reverse">
                                            <div>
                                                <svg
                                                    xmlns="http://www.w3.org/2000/svg"
                                                    width="100%"
                                                    height="100%"
                                                    fill="none"
                                                    viewBox="0 0 24 24"
                                                    stroke="currentColor"
                                                    strokeWidth="2"
                                                    strokeLinecap="round"
                                                    strokeLinejoin="round"
                                                    className="feather feather-x cursor-pointer hover:text-indigo-400 rounded-full w-4 h-4 ml-2"
                                                >
                                                    <line
                                                        x1="18"
                                                        y1="6"
                                                        x2="6"
                                                        y2="18"
                                                    ></line>
                                                    <line
                                                        x1="6"
                                                        y1="6"
                                                        x2="18"
                                                        y2="18"
                                                    ></line>
                                                </svg>
                                            </div>
                                        </div>
                                    </button>
                                )}
                            </div>
                        </section>
                    </div>
                    <label
                        htmlFor="topics"
                        className="block mb-2 col-span-2 text-sm text-gray-900 dark:text-white"
                    >
                        Select a topic
                        <span className="text-red-500"> *</span>
                    </label>
                    <select
                        id="topics"
                        {...register("topic")}
                        placeholder={
                            selectedTopic.length > 0
                                ? selectedTopic[0]?.versions[0]?.title
                                : ""
                        }
                        className="bg-gray-50 border border-gray-300 text-gray-900 text-sm rounded-lg block w-full p-2.5 dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white"
                    >
                        {topics.map((topic: Topic) => (
                            <option
                                key={topic._id}
                                value={topic._id}
                                className="text-secondary"
                            >
                                {topic.versions[0].title}
                            </option>
                        ))}
                    </select>
                    {errors.topic && (
                        <span className="text-xs text-red-400 ml-2 mt-1">
                            {errors.topic.message}
                        </span>
                    )}

                    <div className="mt-4 ml-auto flex items-center col-span-2">
                        <Button
                            aria-hidden="true"
                            onClick={() => {
                                router.push("/insights");
                            }}
                            className="mt-2 mx-4 px-8 h-10.5 bg-white rounded-xl border-2 border-primary py-2.5 text-center font-medium text-primary"
                        >
                            Cancel
                        </Button>
                        <Button
                            aria-hidden="true"
                            type="submit"
                            className="mt-2 px-8 h-10.5 rounded-xl bg-primary py-3 text-center font-medium text-white"
                            isLoading={loading}
                        >
                            Update Inisght
                        </Button>
                    </div>
                    </div>
                </form>
                
            </div>
        </div>
    );
};
export default EditInsightForm;
