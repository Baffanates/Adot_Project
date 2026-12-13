import { ProtectedRequest } from 'app-request'
import userRepo from '../v1/user/repository/userRepo'
import weightRepo from '../v1/user/repository/weightRepo'
import asyncHandler from '../helpers/asyncHandler'

const weightGainRanges: Record<number, { min: number; max: number }> = {
    1: { min: 1, max: 2 },
    2: { min: 6, max: 8 },
    3: { min: 8, max: 10 },
}

const processWeightData = asyncHandler(async (req: ProtectedRequest, res, next) => {
    try {
        const { userId, weight } = req.body
        const trimesterData = await userRepo.calculateWeekAndTrimester(req.user._id)
        const trimester = trimesterData?.trimester || 1

        const user = await userRepo.findById(userId)
        const allWeight = (await weightRepo.findAllByUser(req.user._id)) ?? []
        let currentWeightChange = 0
        if (allWeight.length != 0) {
            const lastAddedWeight = allWeight[0]
            if (req.body.unit === 'kg'){
                currentWeightChange = parseFloat(((weight - lastAddedWeight.value_kg) / lastAddedWeight.value_kg).toFixed(2))
            }
            if (req.body.unit ==='lb'){
                currentWeightChange = parseFloat(((weight - lastAddedWeight.value_kg) / lastAddedWeight.value_kg).toFixed(2))
            }
            
        }
        switch (trimester) {
            case 1:
                if (user?.weightData) {
                    user.weightData.trimester1 += currentWeightChange
                }
                break
            case 2:
                if (user?.weightData) {
                    user.weightData.trimester2 += currentWeightChange
                }
                break
            case 3:
                if (user?.weightData) {
                    user.weightData.trimester3 += currentWeightChange
                }
                break
            default:
                break
        }


        let alertFlag = 'Normal'
        if (currentWeightChange < -0.05) {
            alertFlag = 'Low'
        }

        if (user) await userRepo.updateInfo(user)
        const ranges = weightGainRanges[trimester]

        const weightData = {
            trimester,
            alertFlag,
            ranges

        }

        req.body.weightData = weightData
        await next()
    } catch (error) {
        await next(error)
    }
})

export default processWeightData
