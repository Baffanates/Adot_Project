import Joi from 'joi'
import { JoiObjectId } from '../../../../helpers/validator'

export default {
  insight: Joi.object().keys({
    versions: Joi.array()
      .items(
        Joi.object().keys({
          language: Joi.string().optional(),
          title: Joi.string().optional().max(50),
          content: Joi.string().optional(),
        })
      )
      .optional(),
    thumbnailImage: Joi.string().optional(),
    topic: JoiObjectId().required(),
    category: JoiObjectId().required(),
    stage: Joi.number().required(),
    reference: Joi.array().items(Joi.string()).required(),
    reviewer: JoiObjectId().required(),
    rank: Joi.number().optional(),
    language: Joi.string().optional(),
    status: Joi.boolean().optional(),
  }),
  insightUpdate: Joi.object().keys({
    versions: Joi.array()
      .items(
        Joi.object().keys({
          language: Joi.string().optional(),
          title: Joi.string().optional(),
          content: Joi.string().optional(),
        })
      )
      .optional(),
    thumbnailImage: Joi.string().optional(),
    topic: JoiObjectId().optional(),
    category: JoiObjectId().optional(),
    stage: Joi.number().optional(),
    reference: Joi.array().items(Joi.string().optional()),
    reviewer: JoiObjectId().optional(),
    rank: Joi.number().optional(),
    language: Joi.string().optional(),
    status: Joi.boolean().optional(),
  }),
}
