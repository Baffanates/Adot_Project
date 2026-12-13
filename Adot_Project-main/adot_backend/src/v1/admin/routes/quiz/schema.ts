import Joi from 'joi'
import { JoiObjectId } from '../../../../helpers/validator'

export default {
    quizCategory: Joi.object().keys({
        titles: Joi.object().pattern(Joi.string(), Joi.string()).required(),
        imageUrl: Joi.string().allow('').optional(),
        createdAt: Joi.date().optional(),
        updatedAt: Joi.date().optional(),
    }),
    quizCategoryUpdate: Joi.object().keys({
        titles: Joi.object().pattern(Joi.string(), Joi.string()).optional(),
        imageUrl: Joi.string().allow('').optional(),
        createdAt: Joi.date().optional(),
        updatedAt: Joi.date().optional(),
    }),
    questionAdded: Joi.object().keys({
        question: Joi.object().pattern(Joi.string(), Joi.string()).required(),
        choices: Joi.object().keys({
            choiceA: Joi.object().pattern(Joi.string(), Joi.string()).required(),
            choiceB: Joi.object().pattern(Joi.string(), Joi.string()).required(),
            choiceC: Joi.object().pattern(Joi.string(), Joi.string()).optional(),
            choiceD: Joi.object().pattern(Joi.string(), Joi.string()).optional(),
        }).required(),
        explanation: Joi.object().pattern(Joi.string(), Joi.string()).required(),
        explanationImage: Joi.string().optional(),
        answer: Joi.string().required(),
        relatedCategory: JoiObjectId().required(),
        createdAt: Joi.date().optional(),
        updatedAt: Joi.date().optional(),
    }),
    questionUpdated: Joi.object().keys({
        question: Joi.object().pattern(Joi.string(), Joi.string()).optional(),
        choices: Joi.object().keys({
            choiceA: Joi.object().pattern(Joi.string(), Joi.string()).optional(),
            choiceB: Joi.object().pattern(Joi.string(), Joi.string()).optional(),
            choiceC: Joi.object().pattern(Joi.string(), Joi.string()).optional(),
            choiceD: Joi.object().pattern(Joi.string(), Joi.string()).optional(),
        }).optional(),
        explanation: Joi.object().pattern(Joi.string(), Joi.string()).optional(),
        explanationImage: Joi.string().optional(),
        answer: Joi.string().optional(),
        relatedCategory: JoiObjectId().optional(),
        createdAt: Joi.date().optional(),
        updatedAt: Joi.date().optional(),
    })
}
