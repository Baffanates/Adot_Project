import Joi from 'joi'

export default {
  sample: Joi.object().keys({
    title: Joi.string().required().max(50),
    desc: Joi.string().required().max(50),
  }),
}
