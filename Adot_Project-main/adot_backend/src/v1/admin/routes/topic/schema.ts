import Joi from 'joi'
import { JoiObjectId } from '../../../../helpers/validator'

export default {
  topic: Joi.object().keys({
    thumbnailImage: Joi.string().optional(),
    versions: Joi.array()
      .items(
        Joi.object().keys({
          language: Joi.string().required(),
          title: Joi.string().required().min(3).max(500),
          description: Joi.string().required().min(3).max(2000),
        })
      )
      .required(),
    category: JoiObjectId().required(),
    rank: Joi.number().required(),
  }),
  topicUpdate: Joi.object().keys({
    thumbnailImage: Joi.string().optional(),
    versions: Joi.array().items(
      Joi.object().keys({
        language: Joi.string().optional(),
        title: Joi.string().optional().min(3).max(500),
        description: Joi.string().optional().min(3).max(2000),
      })
    ),
    category: JoiObjectId().optional(),
    rank: Joi.number().optional(),
  }),
}
