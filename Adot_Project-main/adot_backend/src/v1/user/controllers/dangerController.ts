import { ProtectedRequest } from "app-request"
import asyncHandler from "../../../helpers/asyncHandler"
import { SuccessResponse } from "../../../core/ApiResponse"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import dangerRepo from "../repository/dangerRepo"
import Danger from "../model/dangerSignModel"

export const createDanger = asyncHandler(async (req: ProtectedRequest, res) => {

    try {
      const userId = req.user._id
      const questions = req.body.questions.map((question: any) => ({
        question: question.question,
        answer: question.answer || '',
      }))
      const createdDanger = await dangerRepo.create({
        questions: questions,
        userId: userId,
      } as unknown as Danger)
      
      new SuccessResponse('Danger created successfully', createdDanger).send(res)
    } catch (error: any) {
      handleErrorResponse(error, res)
    }
  })

  export const getAllDanger = asyncHandler(async (req: ProtectedRequest, res) => {
    try{
      const userId = req.user._id
      const journals = await dangerRepo.findAllByUser(userId)
      new SuccessResponse('Dangers found',journals).send(res)
   }catch (error){
    handleErrorResponse(error, res)
   }
  })
  