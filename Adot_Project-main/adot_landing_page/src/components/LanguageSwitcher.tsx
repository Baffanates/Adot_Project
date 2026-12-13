import { useState } from "react";
import {
    Button,
    Dropdown,
    DropdownItem,
    DropdownMenu,
    DropdownTrigger,
} from "@nextui-org/react";
import { useRouter } from "../../node_modules/next/navigation";
import { usePathname } from "next/navigation";

interface LanguageSwitcherProps {
    style?: string;
}

export const LanguageSwitcher: React.FC<LanguageSwitcherProps> = ({
    style,
}) => {
    const router = useRouter();
    const pathname = usePathname();
    let paths = pathname.split("/");

    const map = new Map();

    map.set("en", 0);
    map.set("am", 1);

    const options = [
        { name: "En", url: "en" },
        { name: "አማ", url: "am" },
    ];
    const [selected, setSelected] = useState(options[map.get(paths[1])]);

    const changeValue = (option: any) => {
        setSelected(option);
        paths[1] = option.url;
        router.push(paths.join("/"));
    };

    return (
        <Dropdown closeOnSelect={true} className="mr-2 ">
            <DropdownTrigger>
                <Button
                    className={style}
                    radius="full"
                    size="sm"
                >
                    {selected.name}{" "}
                    <svg
                        xmlns="http://www.w3.org/2000/svg"
                        fill="none"
                        viewBox="0 0 24 24"
                        strokeWidth={1.5}
                        stroke="currentColor"
                        className="w-4 h-4"
                    >
                        <path
                            strokeLinecap="round"
                            strokeLinejoin="round"
                            d="m19.5 8.25-7.5 7.5-7.5-7.5"
                        />
                    </svg>
                </Button>
            </DropdownTrigger>
            <DropdownMenu
                className="text-secondary"
                aria-label="Static Actions"
            >
                {options.map((option) => (
                    <DropdownItem
                        onClick={() => changeValue(option)}
                        key={option.name}
                    >
                        {option.name}
                    </DropdownItem>
                ))}
            </DropdownMenu>
        </Dropdown>
    );
};
