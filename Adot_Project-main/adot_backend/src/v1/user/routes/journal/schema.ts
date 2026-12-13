import Joi from 'joi'

export default {
  journal: Joi.object().keys({
    title: Joi.string().optional(),
    content: Joi.string().optional(),
    voice:Joi.string().optional(),
    userId:Joi.string().required(),
    image:Joi.string().optional(),
    imageUrl:Joi.string().optional(),
    voiceUrl:Joi.string().optional(),
    fileType:Joi.string().optional(),
  }),
  journalUpdate: Joi.object().keys({
    title: Joi.string().optional(),
    content: Joi.string().optional(),
    voice:Joi.string().optional(),
    image:Joi.string().optional(),
    fileType:Joi.string().optional(),
    imageUrl:Joi.string().optional(),
    voiceUrl:Joi.string().optional(),
  }),
}
