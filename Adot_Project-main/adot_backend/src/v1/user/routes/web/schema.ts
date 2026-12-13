import Joi from 'joi'
import { JoiObjectId } from '../../../../helpers/validator'

export default {
    insight: Joi.object().keys({
        title: Joi.string().required().max(50),
        content: Joi.string().required(),
        topic: Joi.string().required(),
        category: Joi.string().required(),
        stage: Joi.number().required(),  
        reference: Joi.array().items(Joi.string()),  
        reviewer: JoiObjectId(),
        status: Joi.boolean()
      }),
}