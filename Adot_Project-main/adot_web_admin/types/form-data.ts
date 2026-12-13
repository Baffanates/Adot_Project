import { z } from "zod";

// Auth

export const ForgotPasswordSchema = z.object({
  email: z
    .string()
    .min(1, { message: "Email is required" })
    .email()
    .trim()
    .toLowerCase(),
});
export type ForgotPasswordFormData = z.infer<typeof ForgotPasswordSchema>;

// Signin Form Schema
export const LoginFormSchema = ForgotPasswordSchema.merge(
  z.object({
    password: z.string().min(1, { message: "Password is required" }).min(6),
  })
);
export type LoginFormData = z.infer<typeof LoginFormSchema>;

export const ResetPasswordSchema = z
  .object({
    password: z.string().nonempty("Password is required").min(6),
    confirmPassword: z.string().nonempty("Password is required").min(6),
    otp: z
      .string()
      .nonempty("OTP is required")
      .length(4, { message: "OTP must be 4 characters long" }),
  })
  .refine((data) => data.password === data.confirmPassword, {
    message: "Passwords don't match",
    path: ["confirmPassword"],
  });
export type ResetPasswordFormData = z.infer<typeof ResetPasswordSchema>;

export type ResetPasswordRequest = Omit<
  ResetPasswordFormData,
  "confirmPassword"
> & {
  email: string;
};

// Topics
const ACCEPTED_IMAGE_TYPES = [
  "image/jpeg",
  "image/jpg",
  "image/png",
  "image/webp",
];

export const AddInsightSchema = z.object({
  thumbnailImageFile: z.custom<FileList>().refine((files) => {
    return ACCEPTED_IMAGE_TYPES.includes(files?.[0]?.type);
  }, "Only .jpg, .jpeg, .png and .webp formats are supported."),
  description: z
    .string()
    .min(50, { message: "Description must be at least 50 characters" }),
  title: z
    .string()
    .min(6, { message: "Title is required" })
    .max(50, { message: "Title must be less than 50 characters" }),
  descriptionAmh: z
    .string()
    .min(50, { message: "Description (Amh) must be at least 50 characters" }),
  titleAmh: z
    .string()
    .min(6, { message: "Title (Amh) is required" })
    .max(50, { message: "Title (Amh) must be less than 50 characters" }),
  topic: z.string().min(2, { message: "Topic cannot be empty" }),
  rank: z.string().min(1, "Rank is required"),
});

export type AddInsightFormData = z.infer<typeof AddInsightSchema>;

export const EditInsightSchema = z.object({
  thumbnailImageFile: z.any().optional(),
  description: z
    .string()
    .min(50, { message: "Description must be at least 50 characters" }),
  title: z
    .string()
    .min(6, { message: "Title is required" })
    .max(50, { message: "Title must be less than 50 characters" }),
  descriptionAmh: z
    .string()
    .min(50, { message: "Description (Amh) must be at least 50 characters" }),
  titleAmh: z
    .string()
    .min(6, { message: "Title (Amh) is required" })
    .max(50, { message: "Title (Amh) must be less than 50 characters" }),
  topic: z.string().min(2, { message: "Topic cannot be empty" }),
  rank: z
  .string()
  .min(1, "Rank is required"),
});

export type EditInsightFormData = z.infer<typeof EditInsightSchema>;

export const AddTopicSchema = z.object({
  thumbnailImageFile: z.custom<FileList>().refine((files) => {
    return ACCEPTED_IMAGE_TYPES.includes(files?.[0]?.type);
  }, "Only .jpg, .jpeg, .png and .webp formats are supported."),
  description: z
    .string()
    .min(50, { message: "Description must be at least 50 characters" }),
  title: z
    .string()
    .min(1, { message: "Title is required" })
    .max(50, { message: "Title must be less than 50 characters" }),
  descriptionAmh: z
    .string()
    .min(50, { message: "Description (Amh) must be at least 50 characters" }),
  titleAmh: z
    .string()
    .min(1, { message: "Title (Amh) is required" })
    .max(50, { message: "Title (Amh) must be less than 50 characters" }),
  category: z.string().min(2, { message: "Category cannot be empty" }),
  rank: z.string().min(1, "Rank is required"),
});

export type AddTopicFormData = z.infer<typeof AddTopicSchema>;

export const EditTopicSchema = z.object({
  thumbnailImageFile: z.any().optional(),
  description: z
    .string()
    .min(50, { message: "Description must be at least 50 characters" }),
  title: z
    .string()
    .min(1, { message: "Title is required" })
    .max(50, { message: "Title must be less than 50 characters" }),
  descriptionAmh: z
    .string()
    .min(50, { message: "Description (Amh) must be at least 50 characters" }),
  titleAmh: z
    .string()
    .min(1, { message: "Title (Amh) is required" })
    .max(50, { message: "Title (Amh) must be less than 50 characters" }),
  category: z.string().min(2, { message: "Category cannot be empty" }),
  rank: z.string().min(1, "Rank is required"),
});

export type EditTopicFormData = z.infer<typeof EditTopicSchema>;

// User

export const AddUserSchema = z.object({
  firstName: z
    .string()
    .min(2, { message: "First name must be at least 2 characters" }),
  lastName: z
    .string()
    .min(2, { message: "Last name must be at least 2 characters" }),
  email: z.string().email({ message: "Invalid email address" }),
});

export type AddUserFormData = z.infer<typeof AddUserSchema>;

export const AddDoctorSchema = z.object({
  firstName: z
    .string()
    .min(2, { message: "First name must be at least 2 characters" }),
  lastName: z
    .string()
    .min(2, { message: "Last name must be at least 2 characters" }),
  email: z.string().email({ message: "Invalid email address" }),
  phoneNumber: z.string().min(10, "Insert your number with 09 or 07 format")
});

export type AddDoctorFormData = z.infer<typeof AddDoctorSchema>;

export const CategoryFormSchema = z.object({
  rank: z.string().min(1, "Rank is required"),
  title: z
    .string()
    .min(6, "Title must be at least 6 characters long")
    .max(50, "Title cannot exceed 50 characters"),
  titleAmh: z
    .string()
    .min(6, "Title (Amh) must be at least 6 characters long")
    .max(50, "Title (Amh) cannot exceed 50 characters"),
});

export type AddCategoryFormData = z.infer<typeof CategoryFormSchema>;

export const UpdateProfileSchema = z.object({
  firstName: z
    .string()
    .min(2, { message: "First name must be at least 2 characters" }),
  lastName: z
    .string()
    .min(2, { message: "Last name must be at least 2 characters" }),
  email: z.string().email({ message: "Invalid email address" }),
});

export type UpdateProfileFormData = z.infer<typeof UpdateProfileSchema>;
