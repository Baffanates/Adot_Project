import asyncHandler from "../../../helpers/asyncHandler"
import referenceRepo from "../repositories/referenceRepo"
import {  SuccessResponse } from "../../../core/ApiResponse"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import { ProtectedRequest } from "app-request"
import { ObjectId } from "mongodb"
import { BadRequestError } from "../../../core/ApiError"

export const getAllReference = asyncHandler(async(req:ProtectedRequest, res) => {
    try{
        const references = await referenceRepo.getAllReferences()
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
        const reference = await referenceRepo.getReferencesById(objectId)
        if(!reference) throw new BadRequestError('Could not found reference with this id')
        new SuccessResponse('Reference found', reference).send(res)
    }
    catch(error){
        handleErrorResponse(error, res)
    }
})
