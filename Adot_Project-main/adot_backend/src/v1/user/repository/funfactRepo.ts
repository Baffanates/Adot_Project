import FunFact, { FunFactModel } from '../../admin/model/funfactModel'

async function findByPregnancyDay(pregnancyDay: number): Promise<FunFact | null> {
  return FunFactModel.findOne({ day: pregnancyDay })
    .select({ _id: 1, category: 1, trimester: 1, day: 1,  text: 1 })
    .lean()
    .exec()
}

export default {
  findByPregnancyDay,
}
