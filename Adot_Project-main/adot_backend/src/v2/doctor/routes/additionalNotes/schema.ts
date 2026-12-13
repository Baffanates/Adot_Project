import Joi from 'joi'

export default {
    add: Joi.object({
        note: Joi.string().required(),
        title: Joi.string().required(),
    }),
    update: Joi.object({
        note: Joi.string().optional(),
        title: Joi.string().optional(),
    }),
}