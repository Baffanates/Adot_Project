import DataURIParser from "datauri/parser"
import { Request, Response, NextFunction } from "express"
import cloudinary from "../config/cloudinary"

const parser = new DataURIParser()
const audioFormats = [""]

const resourceType = (fileFormat:string)=>{
    let fileResourceType = "image"
    if (audioFormats.includes(fileFormat)) { fileResourceType = "audio"}
    return fileResourceType
}

export const upload = async(req: Request, res: Response, next: NextFunction, file:any, isValidFormat:any) => {
    const fileFormat = file.mimetype.split('/')[1] 
    const { base64 } = parser.format(fileFormat,file.data)

    if (!isValidFormat(fileFormat)) {
      throw new Error(`Invalid image format sent!`)
    }

    const fileType:string = resourceType(fileFormat)

    const result =  await cloudinary.uploader.upload(`data:${fileType}/${fileFormat};base64,${base64}`, { folder: "Images", resource_type: `auto`})

    return `${result.secure_url}`
}