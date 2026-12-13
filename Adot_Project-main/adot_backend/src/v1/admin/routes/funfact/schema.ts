import Joi from 'joi'

export default {
  funFact: Joi.object().keys({
    category: Joi.object().pattern(/^[a-zA-Z]{2}$/, Joi.string()).required(),
    trimester: Joi.number().required(),
    day: Joi.number().required(),
    text: Joi.object().pattern(/^[a-zA-Z]{2}$/, Joi.string()).required(),
    createdAt: Joi.date().optional(),
    updatedAt: Joi.date().optional(),
  }),
}
