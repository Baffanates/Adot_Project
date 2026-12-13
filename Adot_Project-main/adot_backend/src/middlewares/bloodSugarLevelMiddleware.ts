import { ProtectedRequest } from 'app-request'
import userRepo from '../v1/user/repository/userRepo'
import asyncHandler from '../helpers/asyncHandler'

const healthyPregnantWomanRanges: Record<number, { min: number; max: number }> = {
    1: { min: 70, max: 100 }, 
    2: { min: 70, max: 100 },
    3: { min: 70, max: 100 }

}

const diabeticPregnantWomanRanges: Record<number, { min: number; max: number }> = {
    1: { min: 70, max: 100 }, 
    2: { min: 70, max: 110 },
    3: { min: 70, max: 100 } 
}


const processBloodSugarData = asyncHandler(async (req:ProtectedRequest, res, next) => {
    try {
        const { bloodSugarLevel } = req.body
        const user  = await userRepo.findById(req.user._id)
        const isDiabetic = user?.isDiabetic
        const { trimester } = await userRepo.calculateWeekAndTrimester(req.user._id)

        let alertFlag = 'Normal' 

        const acceptableRanges = isDiabetic ? diabeticPregnantWomanRanges : healthyPregnantWomanRanges

        if (acceptableRanges[trimester]) {
            const { min, max } = acceptableRanges[trimester]
            if (bloodSugarLevel < min) {
                alertFlag = 'Low' 
            }
            else if (bloodSugarLevel > max){
                alertFlag = 'High' 
            }
        }
        const ranges = acceptableRanges[trimester]
        
        const bloodSugarData = {
            alertFlag,
            ranges
        }

        
        req.body.bloodSugarData = bloodSugarData

        next()
    } catch (error) {
        next(error)
    }
})

export default processBloodSugarData
