export type User = {
    _id: string,
    firstName: string,
    lastName: string,
    email: string,
    password: string,
    isActive: boolean,
    isVerified: boolean,
    role: string,
    createdAt: string,
    updatedAt: string,
    profileImage?: string
  }

  export type MobileUser = {
    _id: string,
    firstName: string,
    lastName: string,
    email: string,
    phoneNumber: string,
    isActive: boolean,
    lastActive: string,
    profileImage?: string,
  }

  export type MobileUsersTableFilters = {
    page: number
    limit: number
    sortBy: string
    sortOrder: string
    status: string
  }

  export type DashboardUsersTableFilters = MobileUsersTableFilters & {role: string}