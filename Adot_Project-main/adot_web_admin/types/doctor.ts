export type Doctor = {
    _id: string,
    firstName: string,
    lastName: string,
    email: string,
    phoneNumber: string,
    password: string,
    isActive: boolean,
    isVerified: boolean,
    role: string,
    createdAt: string,
    updatedAt: string,
    profileImage?: string
}