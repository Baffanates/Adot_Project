import { useGetPopularCategoriesQuery } from "@/api/dashboard-api";
import { PopularCategory } from "@/types/category";
import { getNextSaturday, getPreviousSunday } from "@/utils/date-format";
import {
  Button,
  Pagination,
  Skeleton,
  SortDescriptor,
  Table,
  TableBody,
  TableCell,
  TableColumn,
  TableHeader,
  TableRow,
} from "@nextui-org/react";
import { useRouter } from "next/router";
import React, { Key, useCallback, useEffect, useMemo, useState } from "react";
import { DatePickerWithRange } from "../common/DatePickerRange";

interface CategoryTableProps {}

const CategoryPopularityTable: React.FC<CategoryTableProps> = () => {
  const tHeads = [
    { name: "Rank", uid: "rank", sortable: true },
    { name: "Category Title", uid: "title", sortable: true },
    { name: "Total View", uid: "views", sortable: true },
    { name: "Completion", uid: "completion", sortable: true },
    { name: "Popularity Level", uid: "popularity", sortable: true },
  ];

  const today = new Date();
  const [startDate, setstartdate] = useState<string>(getPreviousSunday(today));
  const [endDate, setenddate] = useState<string>(getNextSaturday(today));

  const [page, setPage] = useState(1);
  const [pages, setPages] = useState(1);
  const [categories, setCategories] = useState<PopularCategory[]>([]);
  const [loading, setLoading] = useState(true);
  const router = useRouter();

  const [sortDescriptor, setSortDescriptor] = useState<SortDescriptor>({
    column: "title",
    direction: "ascending",
  });

  const t: PopularCategory = {
    completionCount: 0,
    documentId: "",
    documentName: "",
    popularityLevel: 1,
    viewCount: 1,
    categories: {
      _id: "",
      versions: [],
      rank: 1,
      topics: [],
      createdAt: "",
      updatedAt: "",
      archived: false,
    },
  };

  const shimmers = [t, t, t, t, t];

  const {
    data: res,
    isSuccess,
    refetch,
  } = useGetPopularCategoriesQuery({
    page: page,
    limit: 5,
    sortBy: sortDescriptor.column,
    sortOrder: sortDescriptor.direction == "ascending" ? "asc" : "desc",
    isArchived: false,
    startDate: startDate,
    endDate: endDate,
  });
  useEffect(() => {
    if (!res) {
      return;
    }
    if (isSuccess) {
      setCategories(res.data.categories);
      if (res?.data?.count) setPages(Math.ceil(res.data.count / 5));
      setLoading(false);
    }
  }, [res, isSuccess]);

  const sortTable = useCallback(
    async (e: SortDescriptor) => {
      setLoading(true);
      setCategories([]);
      setSortDescriptor(e);
      await refetch();
      setLoading(false);
    },
    [refetch]
  );

  const renderCell = useCallback(
    (isCategory: boolean, category: PopularCategory, columnKey: Key) => {
      switch (columnKey) {
        case "rank":
          return (
            <>
              {isCategory ? (
                <div className="text-xs text-title ">
                  {category.categories.rank}
                </div>
              ) : (
                <Skeleton className="h-5 mb-2 w-8 rounded-xl" />
              )}
            </>
          );
        case "title":
          return (
            <>
              {isCategory ? (
                <div className="text-xs text-title font-light">
                  {category &&
                    category.categories.versions &&
                    category.categories.versions[0].title}
                  {category && category.categories.versions.length > 1 ? (
                    <div className="mt-2 text-xs">
                      {category.categories.versions[1].title}
                    </div>
                  ) : (
                    <div className="mt-2 text-xs">እርግዝና ትሪሚስተር</div>
                  )}
                </div>
              ) : (
                <div className="mr-32 w-full">
                  <Skeleton className="h-3 mb-2 w-4/5 rounded-full" />
                  <Skeleton className="h-3 my- w-3/5 rounded-full" />
                </div>
              )}
            </>
          );
        case "views":
          return (
            <>
              {isCategory ? (
                <div className="text-xs text-center">{category.viewCount}</div>
              ) : (
                <Skeleton className="h-4 w-3/5 mr-24 rounded-full" />
              )}
            </>
          );
        case "completion":
          return (
            <>
              {isCategory ? (
                <div className="text-xs text-center">
                  {category.completionCount}
                </div>
              ) : (
                <div className="w-full mr-16">
                  <Skeleton className="h-4 w-3/5 mr-24 rounded-full" />
                </div>
              )}
            </>
          );
        case "popularity":
          return (
            <>
              {isCategory ? (
                <div className="flex">
                  <div
                    className={`w-full ${
                      category.popularityLevel / 100 < 30
                        ? "bg-[#FBDCD5]"
                        : category.popularityLevel / 100 < 70
                        ? "bg-[#FBF0E4]"
                        : "bg-[#DEF5EB]"
                    } rounded-full h-1.5 dark:bg-gray-700`}
                  >
                    <div
                      className={`h-1.5 rounded-full ${
                        category.popularityLevel / 100 < 30
                          ? "bg-archive"
                          : category.popularityLevel / 100 < 70
                          ? "bg-warning"
                          : "bg-success"
                      }`}
                      style={{
                        width: `${category.popularityLevel / 100}%`,
                      }}
                    ></div>
                  </div>
                </div>
              ) : (
                <>
                  <div className="flex w-fit">
                    <Skeleton className="h-2 w-56 mr-5 rounded-lg" />
                  </div>
                </>
              )}
            </>
          );
        default:
          return <div></div>;
      }
    },
    []
  );
  const onNextPage = useCallback(async () => {
    setLoading(true);
    setCategories([]);
    if (page < pages) {
      setPage(page + 1);
    }
    await refetch();
    setLoading(false);
  }, [page, pages, refetch]);

  const onPageChange = useCallback(
    async (e: number) => {
      setLoading(true);
      setCategories([]);
      setPage(e);
      await refetch();
      setLoading(false);
    },
    [refetch]
  );

  const onPreviousPage = useCallback(async () => {
    setLoading(true);
    setCategories([]);
    if (page > 1) {
      setPage(page - 1);
    }
    await refetch();
    setLoading(false);
  }, [page, refetch]);

  useEffect(() => {
    refetch();
  }, [page, refetch, startDate, endDate]);

  const bottomContent = useMemo(() => {
    return (
      <div className="pt-4 bg-white rounded-2xl px-2 flex justify-between items-center">
        <span className="w-[30%] text-small text-default-400">
          {res?.data.count} categories in total
        </span>
        <Pagination
          isCompact
          showControls
          showShadow
          color="primary"
          page={page}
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
  }, [page, pages, onNextPage, onPageChange, onPreviousPage, res?.data.count]);

  const topContent = useMemo(() => {
    return (
      <div className="flex flex-col gap-4">
        <div className="flex justify-between gap-8 items-center">
          <span className="text-sm">Category Popularity Tracker</span>
          <div className="relative w-full max-w-[344px]">
            <div className="absolute inset-y-0 start-0 flex items-center ps-3 pointer-events-none">
              <svg
                className="w-4 h-4 text-gray-500 dark:text-gray-400"
                aria-hidden="true"
                xmlns="http://www.w3.org/2000/svg"
                fill="none"
                viewBox="0 0 20 20"
              >
                <path
                  stroke="currentColor"
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth="2"
                  d="m19 19-4-4m0-7A7 7 0 1 1 1 8a7 7 0 0 1 14 0Z"
                />
              </svg>
            </div>
            <input
              type="search"
              id="default-search"
              className="block w-full p-2 ps-10 text-sm text-gray-900 border border-gray-300 rounded-full bg-gray-50 focus:ring-blue-500 focus:border-blue-500 dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500"
              placeholder="Search categories..."
              required
            />
          </div>

          <div>
            <DatePickerWithRange
              setstartdate={setstartdate}
              setenddate={setenddate}
            />
          </div>
        </div>
      </div>
    );
  }, []);

  return (
    <div className="p-6 mt-4 bg-white rounded-2xl shadow-sm">
      <Table
        aria-label="Example table with custom cells, pagination and sorting"
        isHeaderSticky
        bottomContent={bottomContent}
        bottomContentPlacement="inside"
        sortDescriptor={sortDescriptor}
        onSortChange={(e) => sortTable(e)}
        topContent={topContent}
        topContentPlacement="inside"
        removeWrapper={true}
        className="text-secondary w-full h-full"
      >
        <TableHeader columns={tHeads}>
          {(column) => (
            <TableColumn
              key={column.uid}
              align={column.uid === "actions" ? "center" : "start"}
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
                  <TableCell>{renderCell(false, topic, columnKey)}</TableCell>
                )}
              </TableRow>
            ))}
          </TableBody>
        ) : (
          <TableBody emptyContent={"No categories have been viewed."}>
            {categories &&
              categories.map((category) => (
                <TableRow key={category.categories._id}>
                  {(columnKey) => (
                    <TableCell>
                      {renderCell(true, category, columnKey)}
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

export default CategoryPopularityTable;
