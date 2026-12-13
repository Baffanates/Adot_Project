import { Storage } from '@google-cloud/storage'

const storage = new Storage({
  keyFilename: process.env.GCS_KEYFILE_PATH,
  projectId: process.env.GCS_PROJECT_ID,
})

const bucketName = process.env.GCS_BUCKET_NAME
const bucket = storage.bucket(bucketName!)

export { bucket }
