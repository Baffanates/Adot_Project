import { Request, Response, NextFunction } from "express"
import { Storage } from "@google-cloud/storage"
import path from "path"
import { SecretManagerServiceClient } from "@google-cloud/secret-manager"

export interface FileRequest extends Request {
  updatedMenuImages?: string[];
  document?: string[];
  thumbnailImage?: string[];
  files?: {
    [fieldname: string]: Express.Multer.File[];
  };
}

let keyFilenameContent: string | undefined;

(async () => {
  try {
    if (process.env.NODE_ENV_ADOT === "production") {
      const client = new SecretManagerServiceClient()
      const secretName = `projects/${process.env.GCS_PROJECT_ID}/secrets/Adot_Storage_Bucket/versions/latest`
      const [version] = await client.accessSecretVersion({ name: secretName })
      keyFilenameContent = version.payload?.data?.toString()
    } else if (
      process.env.NODE_ENV_ADOT === "development" ||
      process.env.NODE_ENV_ADOT === "test"
    ) {
      keyFilenameContent = "./coredev-automations-3ca02ccec330.json"
    }
  } catch (error) {
    // eslint-disable-next-line no-console
    console.error("Failed to fetch secret:", error)
  }
})()

const storage = new Storage({
  keyFilename: keyFilenameContent,
})

const bucketName = "adot_bucket"
const bucket = storage.bucket(bucketName)

export async function uploadReferenceFiles(
  req: FileRequest,
  res: Response,
  next: NextFunction
) {
  if (!req.files) {
    return next()
  }

  const thumbnailImage = req.files["thumbnailImage"] as Express.Multer.File[] | undefined
  const document = req.files["document"] as Express.Multer.File[] | undefined

  if (!document) {
    return next()
  }

  const publicUrlsDoc: string[] = []
  const publicUrlsThumbnail: string[] = []

  try {
    for (const file of document) {
      const uniqueFileName = Date.now() + path.extname(file.originalname)
      const destination = `Adot/reference/doc/${uniqueFileName}`
      const [gcsFile] = await bucket.upload(file.path, { destination })
      const publicUrl = `https://storage.googleapis.com/${bucketName}/${gcsFile.name}`
      publicUrlsDoc.push(publicUrl)
    }

    if (thumbnailImage) {
      for (const file of thumbnailImage) {
        const uniqueFileName = Date.now() + path.extname(file.originalname)
        const destination = `Adot/reference/thumbnail/${uniqueFileName}`
        const [gcsFile] = await bucket.upload(file.path, { destination })
        const publicUrl = `https://storage.googleapis.com/${bucketName}/${gcsFile.name}`
        publicUrlsThumbnail.push(publicUrl)
      }
    }

    req.document = publicUrlsDoc
    req.thumbnailImage = publicUrlsThumbnail

    next()
  } catch (error) {
    next(error)
  }
}
