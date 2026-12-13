import { ProtectedRequest, RoleRequest } from 'app-request'
import { BadRequestError, NotFoundError } from '../../../core/ApiError'
import { SuccessResponse } from '../../../core/ApiResponse'
import FunFactRepo from '../../admin/repository/adminFunfactRepo'
import asyncHandler from '../../../helpers/asyncHandler'
import userRepo from '../repository/userRepo'
import { handleErrorResponse } from '../../../helpers/errorHandle'

export const getCurrentPregnancyFunFact = asyncHandler(async (req: ProtectedRequest, res) => {
  try{
  const user = await userRepo.findPrivateProfileById(req.user._id)
  if (!user) throw new BadRequestError('User could not be found')
  if (!user || !user.lastManstrialCycle) {
    return new BadRequestError('User information or last menstrual cycle not available')
  }

  const pregnancyDay = calculatePregnancyDay(user.lastManstrialCycle)
  const funFact = await FunFactRepo.findByPregnancyDay(pregnancyDay)
  if (!funFact){
    throw new NotFoundError('Fun Fact not found')
  }
  new SuccessResponse('Fun Fact found', funFact).send(res)
}catch(error){
    handleErrorResponse(error, res)
  }
})

export const getFunFactByPregnancyDay = asyncHandler(async (req: RoleRequest, res) => {
  try{
  const { pregnancyDay } = req.params
  const parsedPregnancyDay = parseInt(pregnancyDay)
  const funFact = await FunFactRepo.findByPregnancyDay(parsedPregnancyDay)

  if (!funFact) {
    throw new NotFoundError('Fun Fact not found')
  }

  new SuccessResponse('Fun Fact found', funFact).send(res)
  }catch(error){
    handleErrorResponse(error, res)
  }
})

function calculatePregnancyDay(lastMenstrualCycle: Date): number {
  const currentDate = new Date()
  const gestationPeriod = 280
  const millisecondsPerDay = 24 * 60 * 60 * 1000

  const daysSinceLastMenstrualCycle =
    (currentDate.getTime() - lastMenstrualCycle.getTime()) / millisecondsPerDay

  const pregnancyDay = Math.round(gestationPeriod - daysSinceLastMenstrualCycle)

  return Math.max(1, Math.min(gestationPeriod, pregnancyDay))
}
