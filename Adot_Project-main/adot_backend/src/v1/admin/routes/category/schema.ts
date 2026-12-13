import Joi from 'joi'

export default {
  category: Joi.object().keys({
    versions: Joi.array().items(
      Joi.object().keys({
        language: Joi.string().required(),
        title: Joi.string().required().max(50),
        desc: Joi.string().optional().max(50),
      })
    ),
    rank:Joi.number().required()
  }),
  categoryUpdate: Joi.object().keys({
    versions: Joi.array().items(
      Joi.object().keys({
        language: Joi.string().optional(),
        title: Joi.string().optional().max(50),
        desc: Joi.string().optional().max(50),
      })
    ),
    rank:Joi.number().optional()
  }),
}
