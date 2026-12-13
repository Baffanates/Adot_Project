import React, { Key, useCallback, useEffect, useMemo, useState } from "react";
import {
    useArchiveCategoryMutation,
    useGetAllCategoriesQuery,
    useGetSortedCategoriesQuery,
    useUnarchiveCategoryMutation,
} from "@/api/category-api";
import { Category } from "@/types/category";
import { Doctor } from "@/types/doctor";
import {
    Avatar,
    Button,
    Dropdown,
    DropdownItem,
    DropdownMenu,
    DropdownTrigger,
    Pagination,
    Skeleton,
    Table,
    TableBody,
    TableCell,
    TableColumn,
    TableHeader,
    TableRow,
} from "@nextui-org/react";
import { useRouter } from "next/router";

interface DoctorTableProps {
    setOpen: Function;
    setSelectedDoctor: Function;
    loading: boolean;
    setLoading: Function;
    setDoctors: Function;
    refetch: Function;
    pages: number;
    doctorFilters: {
        page: number;
        limit: number;
        sortBy: string;
        sortOrder: string;
    };
    setDoctorFilters: Function;
    count: number;
    doctors: Doctor[];
    onPageChange: Function;
    onPreviousPage: any;
    onNextPage: any;
    sortTable: Function;
}

const DoctorTable: React.FC<DoctorTableProps> = ({
    setOpen,
    setSelectedDoctor,
    loading,
    doctorFilters,
    pages,
    count,
    doctors,
    onPageChange,
    onPreviousPage,
    onNextPage,
    sortTable,
    refetch,
}) => {
    const [archiveCategory] = useArchiveCategoryMutation();
    const [unarchiveCategory] = useUnarchiveCategoryMutation();

    const handleEditCategory = useCallback(
        (category: Category) => {
            setSelectedDoctor(category);
            setOpen(true);
        },
        [setOpen, setSelectedDoctor]
    );

    const handleArchiveCategory = (id: string) => {
        archiveCategory({ id });
        refetch();
    }

    const handleUnArchiveCategory = (id: string) => {
            unarchiveCategory({ id });
            refetch();
    }   
    const tHeads = [
        { name: "Name", uid: "name", sortable: true },
        { name: "Email", uid: "email", sortable: true },
        { name: "Actions", uid: "actions", sortable: false },
    ];

    const router = useRouter();

    const t: any = {
        _id: "",
        firstName:"",
        lastName:"",
        email:"",
        createdAt: "",
        updatedAt: "",
    };

    const shimmers = [t, t, t, t, t];

    const formatDate = (dateString: string) => {
        const options: Intl.DateTimeFormatOptions = {
            month: "short",
            day: "numeric",
            year: "numeric",
        };
        const dateObject = new Date(dateString);
        return dateObject.toLocaleDateString("en-US", options);
    };

    const formatTime = (dateString: string) => {
        const options: Intl.DateTimeFormatOptions = {
            hour: "numeric",
            minute: "numeric",
            hour12: false,
        };
        const dateObject = new Date(dateString);
        const time = dateObject.toLocaleDateString("en-US", options).split(",");
        return time[1];
    };

    const renderCell = useCallback(
        (isDoctor: boolean, doctor: Doctor, columnKey: Key) => {
            switch (columnKey) {
                case "name":
                    return (
                        <>
                            {isDoctor ? (
                            <div className="text-xs text-title font-light">
                                {doctor && doctor.firstName} {doctor && doctor.lastName}
                            </div>
                        ) : (
                            <div className="mr-32 w-full">
                                <Skeleton className="h-3 mb-2 w-4/5 rounded-full" />
                            </div>
                        )}
                        </>
                    );
                case "image":
                    return (
                        <>
                            {isDoctor ? (
                                <>
                                    {doctor.profileImage ? (
                                        <div className="bg-gray-200 rounded-full w-fit h-fit">
                                            <Avatar
                                                src={doctor.profileImage}
                                                alt="Profile"
                                                className="w-10 h-10 rounded-full"
                                            />
                                        </div>
                                    ) : (
                                        <Avatar name={doctor.firstName[0]} />
                                    )}
                                </>
                            ) : (
                                <Skeleton className="h-10 w-10 rounded-full" />
                            )}
                        </>
                );
                case "email":
                    return (
                        <>
                            {isDoctor ? (
                                <div className="text-xs text-title font-light">
                                    {doctor && doctor.email}
                                </div>
                            ) : (
                                <div className="mr-32 w-full">
                                    <Skeleton className="h-3 mb-2 w-4/5 rounded-full" />
                                </div>
                            )}
                        </>
                );
                default:
                    return <div></div>;
            }
        },
        [handleArchiveCategory,handleUnArchiveCategory, handleEditCategory, router]
    );

    const bottomContent = useMemo(() => {
        return (
            <div className="pt-4 bg-white rounded-2xl px-2 flex justify-between items-center">
                <span className="w-[30%] text-small text-default-400">
                    {count} doctors in total
                </span>
                <Pagination
                    isCompact
                    showControls
                    showShadow
                    color="primary"
                    page={doctorFilters.page}
                    total={pages}
                    onChange={(e) => onPageChange(e)}
                />
                <div className="hidden sm:flex w-[30%] justify-end gap-2">
                    <Button
                        isDisabled={pages === 1}
                        size="sm"
                        variant="flat"
                        onPress={onPreviousPage}
                    >
                        Previous
                    </Button>
                    <Button
                        isDisabled={pages === 1}
                        size="sm"
                        variant="flat"
                        onPress={onNextPage}
                    >
                        Next
                    </Button>
                </div>
            </div>
        );
    }, [
        doctorFilters,
        pages,
        onNextPage,
        onPageChange,
        onPreviousPage,
        count,
    ]);

    return (
        <div className="p-6 bg-white rounded-2xl shadow-sm">
            <Table
                aria-label="Example table with custom cells, pagination and sorting"
                isHeaderSticky
                bottomContent={bottomContent}
                bottomContentPlacement="inside"
                sortDescriptor={{
                    column: doctorFilters.sortBy,
                    direction:
                        doctorFilters.sortOrder == "asc"
                            ? "ascending"
                            : "descending",
                }}
                onSortChange={(e) => sortTable(e)}
                topContentPlacement="outside"
                removeWrapper={true}
                className="text-secondary w-full h-full"
            >
                <TableHeader columns={tHeads}>
                    {(column) => (
                        <TableColumn
                            key={column.uid}
                            align={
                                column.uid === "actions" ? "center" : "start"
                            }
                            allowsSorting={column.sortable}
                        >
                            {column.name}
                        </TableColumn>
                    )}
                </TableHeader>

                {loading ? (
                    <TableBody>
                        {shimmers.map((topic, i) => (
                            <TableRow key={i}>
                                {(columnKey) => (
                                    <TableCell>
                                        {renderCell(false, topic, columnKey)}
                                    </TableCell>
                                )}
                            </TableRow>
                        ))}
                    </TableBody>
                ) : (
                    <TableBody>
                        {doctors.map((doctor: Doctor) => (
                            <TableRow key={doctor._id}>
                                {(columnKey) => (
                                    <TableCell>
                                        {renderCell(true, doctor, columnKey)}
                                    </TableCell>
                                )}
                            </TableRow>
                        ))}
                    </TableBody>
                )}
            </Table>
        </div>
    );
};

export default DoctorTable;
