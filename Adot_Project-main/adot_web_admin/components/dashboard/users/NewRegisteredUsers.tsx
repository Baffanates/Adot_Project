import { FC, useState } from "react";
import LineChart from "../charts/LineChart";
import {
    formatDateShortYear,
    getNextSaturday,
    getPreviousSunday,
} from "@/utils/date-format";
import { useGetDailyRegisteredUsersQuery } from "@/api/dashboard-api";
import { DatePickerWithRange } from "../common/DatePickerRange";
import PercentageIndicator from "../common/PercentageIndicator";

interface ChartProps {
    chartHeight?: string;
}

const NewRegisteredUsers: FC<ChartProps> = ({ chartHeight }) => {
    const today = new Date();

    const [startDate, setstartdate] = useState<string>(
        getPreviousSunday(today)
    );
    const [endDate, setenddate] = useState<string>(getNextSaturday(today));
    const { data, isSuccess } = useGetDailyRegisteredUsersQuery({
        startDate,
        endDate,
    });
    const lineChartDataTotalSpent = [
        {
            name: "Users",
            data: [] as number[],
            color: "#AE709F",
        },
    ];

    const lineChartOptionsTotalSpent = {
        legend: {
            show: false,
        },

        chart: {
            type: "line",

            toolbar: {
                show: false,
            },
        },

        dataLabels: {
            enabled: false,
        },
        stroke: {
            curve: "smooth",
        },

        tooltip: {
            style: {
                fontSize: "12px",
                fontFamily: undefined,
                backgroundColor: "#000000",
            },
            onDatasetHover: {
                style: {
                    fontSize: "12px",
                    fontFamily: undefined,
                },
            },
            y: {
                formatter: (val: number, opts: any) => {
                    return String(val);
                },
            },
            theme: "dark",
        },

        grid: {
            show: false,
        },
        xaxis: {
            axisBorder: {
                show: false,
            },
            axisTicks: {
                show: false,
            },
            labels: {
                style: {
                    colors: "#A3AED0",
                    fontSize: "12px",
                    fontWeight: "500",
                },
            },
            tickAmount: 8,
            type: "text",
            range: undefined,
            categories: [] as string[],
        },

        yaxis: {
            show: false,
        },
    };

    if (isSuccess) {
        const idArray: string[] = data?.data?.registeredUsersStats.map(
            (item: StatsItem) => formatDateShortYear(new Date(item._id))
        );
        const countArray: number[] = data?.data?.registeredUsersStats.map(
            (item: StatsItem) => item.count
        );
        lineChartDataTotalSpent[0].data = countArray;
        lineChartOptionsTotalSpent.xaxis.categories = idArray;
    }
    return (
        <div
            className={`!z-5 relative flex flex-col rounded-[20px] bg-white bg-clip-border shadow-3xl dark:!bg-navy-800 dark:text-white !p-[20px] text-center`}
        >
            <div className="h-full w-full sm:flex-wrap lg:flex-nowrap 2xl:overflow-hidden">
                <div className="flex">
                    <div className="w-full">
                        <p className="text-xl font-bold text-left text-gray-700">
                            {data?.data.totalRegisteredUsersAdded}
                        </p>
                        <div className="flex flex-col items-start">
                            <p className="mt-2 text-sm text-gray-600">
                                New Registered Users
                            </p>
                            <PercentageIndicator
                                percentage={data?.data.percentageGrowth || 0}
                            />
                        </div>
                    </div>
                    <DatePickerWithRange
                        setstartdate={setstartdate}
                        setenddate={setenddate}
                    />
                </div>
                <div className={`${chartHeight} w-full`}>
                    <LineChart
                        chartOptions={lineChartOptionsTotalSpent}
                        chartData={lineChartDataTotalSpent}
                    />
                </div>
            </div>
        </div>
    );
};

export default NewRegisteredUsers;
