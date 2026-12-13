import hospital, {HospitalModel} from '../models/hospitalModel'

async function addHospital(hospital: hospital): Promise<hospital>{
    const hopsitalInstance = await HospitalModel.create(hospital)
    return hopsitalInstance
}

async function getHospital(keyword: string): Promise<hospital[]> {
    let query = HospitalModel.find()
    if (keyword.trim() !== '') {
        const regex = new RegExp(keyword, 'i')
        query = query.find({ name: { $regex: regex } })
    }
    const matchingHospital = await query.lean().exec()
    return matchingHospital
}


export default {
    addHospital,
    getHospital
}
