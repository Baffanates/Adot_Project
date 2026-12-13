// import { ProtectedRequest } from "app-request"
import asyncHandler from "../../../helpers/asyncHandler"
import adminReferenceRepo from "../repositories/adminReferenceRepo"
import { SuccessMsgResponse, SuccessResponse } from "../../../core/ApiResponse"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import { FileRequest } from "../../../middlewares/dashboard/bucket_image_upload"
import { ProtectedRequest } from "app-request"
import { ObjectId } from "mongodb"
import { BadRequestError } from "../../../core/ApiError"

export const addReference = asyncHandler(async( req: FileRequest, res) => {
    try{
        const document = req.document
        const thumbnail = req.thumbnailImage
        if (document) {
            req.body.document = document[0] 
          }
        if (thumbnail) {
        req.body.thumbnailImage = thumbnail[0]
        }
        const addedRef = await adminReferenceRepo.addReference({
            title: req.body.title,
            description: req.body.description,
            document: req.body.document,
            thumbnailImage : req.body.thumbnailImage
        })
        new SuccessResponse('New Reference Material Added', addedRef).send(res)
    }catch(error:any){
        handleErrorResponse(error, res)
    }
})

export const getAllReference = asyncHandler(async(req:ProtectedRequest, res) => {
    try{
        const references = await adminReferenceRepo.getAllReferences()
        new SuccessResponse('Reference found', references).send(res)
    }
    catch(error){
        handleErrorResponse(error, res)
    }
})
export const getReferencesById = asyncHandler(async(req:ProtectedRequest, res) => {
    try{
        const {id} = req.params
        const objectId = new ObjectId(id)
        const reference = await adminReferenceRepo.getReferencesById(objectId)
        if(!reference) throw new BadRequestError('Could not found reference with this id')
        new SuccessResponse('Reference found', reference).send(res)
    }
    catch(error){
        handleErrorResponse(error, res)
    }
})

export const updateReference = asyncHandler(async (req: FileRequest, res) => {
    try {
      const { id } = req.params
      const objectId = new ObjectId(id)
  
      const existingReference = await adminReferenceRepo.getReferencesById(objectId)
  
      if (existingReference == null) {
        throw new BadRequestError('Could not found the reference with this id')
      }
  
      const document = req.document
      const thumbnail = req.thumbnailImage
  
      if (document && document.length > 0) {
        req.body.document = document[0]
      }
  
      if (thumbnail && thumbnail.length > 0) {
        req.body.thumbnailImage = thumbnail[0]
      }
  
      if (req.body.document) {
        existingReference.document = req.body.document
      }
  
      if (req.body.thumbnailImage) {
        existingReference.thumbnailImage = req.body.thumbnailImage
      }
      if (req.body.title) existingReference.title = req.body.title
      if (req.body.description)  existingReference.description = req.body.description
  
      await adminReferenceRepo.updateInfo(objectId, existingReference)
      new SuccessResponse('Reference updated successfully', existingReference).send(res)
  
    } catch (error) {
      handleErrorResponse(error, res)
    }
  })
export const deleteReference = asyncHandler(async (req: ProtectedRequest, res) => {
try {
    const { id } = req.params
    const objectId = new ObjectId(id)

    const existingReference = await adminReferenceRepo.getReferencesById(objectId)

    if (existingReference == null) {
    throw new BadRequestError('Could not find the reference with this id')
    }
    await adminReferenceRepo.deleteReference(objectId)
    new SuccessMsgResponse('Reference deleted successfully', ).send(res)

} catch (error) {
    handleErrorResponse(error, res)
}
})