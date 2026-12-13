import { NextFunction, Request, Response } from 'express'
import { upload } from './service'

const imageFormats = [".jpg", ".jpeg", ".png", "jpg", "jpeg", "png", "octet-stream",".mp3",".wav", ".mpeg", "mp3","wav", "mpeg", '.png' ,'.pdf' ]
interface FileRequest extends Request{
  files: any;
}
const isValidFormat = (fileFormat:any) => {
  let isValidFile = false
  for(let i=0; i < imageFormats.length; i++){
    if(fileFormat === imageFormats[i]){
      isValidFile = true
      break
    }
  }
  return isValidFile
}
export default async function uploader (req:FileRequest, res:Response, next:NextFunction) {
    try {
      const pictureFiles = req.files
      if (!req.files){
        return next()
      }
      
      const multiplePicturePromise = []
      for (let i=0; pictureFiles.image && i<pictureFiles.image.length; i++){
          const image = await upload(req,res,next,pictureFiles.image[i],isValidFormat)
          multiplePicturePromise.push(image)
      }
     
      if (pictureFiles.image && !pictureFiles.image.length){
          const image = await upload(req,res,next,pictureFiles.image,isValidFormat)
          multiplePicturePromise.push(image)
      }


      //If there is avatar sent add the avatar to body
      if (pictureFiles.avatar && !pictureFiles.avatar.length){
          const avatar = await upload(req,res,next,pictureFiles.avatar,isValidFormat)
          req.body.avatar = avatar
      }

      if (pictureFiles.voice && !pictureFiles.voice.length){
        const voice = await upload(req,res,next,pictureFiles.voice,isValidFormat)
        req.body.voice = voice
      }

      //if multiple images are need in the following c
      req.body.image = multiplePicturePromise
      next()
      return
    } catch (err) {
      next(err)
      return
    }
  }
