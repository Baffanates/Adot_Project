import Joi from 'joi'
import { JoiObjectId } from '../../../../helpers/validator'

export default {
  userId: Joi.object().keys({
    id: JoiObjectId().required(),
  }),
  profile: Joi.object().keys({
    firstName: Joi.string().min(1).max(50).optional(),
    lastName: Joi.string().min(1).max(50).optional(),
    phoneNumber:Joi.string().min(1).max(14).optional(),
    email:Joi.string().min(1).max(50).optional(),
    profileImage: Joi.string(),
    savedInsightId:Joi.string().optional(),
    bloodType:Joi.string().optional(),
    lastManstrialCycle: Joi.date().optional(),
    gestationalAge: Joi.number().optional(),
    dueDate:Joi.date().optional(),
    trimester: Joi.number().optional(),
    firstUltrasoundDate:Joi.date().optional(),
    weekOfPregnancy:Joi.date().optional()
  }),
}