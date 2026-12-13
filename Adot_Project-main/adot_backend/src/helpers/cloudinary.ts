import cloudinary from '../config/cloudinary'

export const uploadToCloudinary = async function (file: Express.Multer.File, folder: string) {
    return new Promise((resolve, reject) => {
      cloudinary.uploader.upload(file.path, { folder, use_filename: true }, (error, result) => {
        if (error) {
          reject(error)
        } else {
          resolve(result)
        }
      })
    })
  }