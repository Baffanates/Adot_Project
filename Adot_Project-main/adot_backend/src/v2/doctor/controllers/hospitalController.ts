import {PublicRequest } from 'app-request'
import {SuccessResponse } from '../../../core/ApiResponse'
import asyncHandler from '../../../helpers/asyncHandler'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import hospitalRepo from '../repositories/hospitalRepo'

export const addHospital = asyncHandler(async( req: PublicRequest, res) => {
    try{
        const addedHospital = await hospitalRepo.addHospital({
            name: req.body.name,
            city: req.body.city,
            country: req.body.country
        })
        new SuccessResponse('New Hosptial Added', addedHospital).send(res)
    }catch(error:any){
        handleErrorResponse(error, res)
    }
})

export const getHospital = asyncHandler(async(req: PublicRequest, res) => {
    try{
        const keyword = req.query.keyword as string
        const foundHospitals = await hospitalRepo.getHospital(keyword)

        new SuccessResponse('Matching Hospitals', foundHospitals).send(res)
    }catch(error:any){
        handleErrorResponse(error, res)
    }
})