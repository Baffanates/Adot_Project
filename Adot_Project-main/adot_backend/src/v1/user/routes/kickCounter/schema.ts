import Joi from 'joi'

export default {
  kickCounter: Joi.object().keys({
    count: Joi.number().required(),
    date:Joi.date().optional(),
    userId:Joi.string().required()
  }),
  kickUpdate: Joi.object().keys({
    count: Joi.number().optional(),
    date:Joi.date().optional(),
    userId:Joi.string().optional()
  }),
}
