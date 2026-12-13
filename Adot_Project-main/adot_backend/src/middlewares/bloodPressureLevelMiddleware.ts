import { ProtectedRequest } from 'app-request'
import userRepo from '../v1/user/repository/userRepo'
import asyncHandler from '../helpers/asyncHandler'
    
const healthyPregnantWomanRanges: Record<number, { systolic: { min: number; max: number }; diastolic: { min: number; max: number } }> = {
    1: { systolic: { min: 90, max: 130 }, diastolic: { min: 60, max: 90 } }, 
    2: { systolic: { min: 90, max: 130 }, diastolic: { min: 60, max: 90 } },
    3: { systolic: { min: 90, max: 130 }, diastolic: { min: 60, max: 90 } } 
}


const processBloodPressureData = asyncHandler(async (req:ProtectedRequest, res, next) => {
    try {
        const { systolicPressure, diastolicPressure} = req.body
        const {trimester} = await userRepo.calculateWeekAndTrimester(req.user._id)
        let alertFlag = 'Normal'

        const acceptableRanges = healthyPregnantWomanRanges
        
        if (acceptableRanges[trimester]) {
            const { systolic, diastolic } = acceptableRanges[trimester]
            if (systolic.min > systolicPressure || diastolic.min > diastolicPressure ) {
                alertFlag = 'Low' 
            }

            else if (systolicPressure > systolic.max || diastolicPressure > diastolic.max){
                alertFlag = 'High'
            }
        }
        const ranges = acceptableRanges[trimester]
        const bloodPressureData = {
            alertFlag,
            ranges,
        }
        req.body.bloodPressureData = bloodPressureData
        next()
    } catch (error) {
        next(error)
    }
})

export default processBloodPressureData
