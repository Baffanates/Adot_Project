import Joi from 'joi'

export default{
    add: Joi.object({
        patient: Joi.string().required(),
        HIV: Joi.boolean().optional().default(null),
        VDRL: Joi.boolean().optional().default(null),
        HBSAG: Joi.boolean().optional().default(null),
        Pelvimetry: Joi.boolean().optional().default(null),
        abortion:Joi.boolean().optional().default(null),
        numberOfAbortion: Joi.number().optional().default(null),
        SVD: Joi.number().optional().default(null),
        CS: Joi.number().optional().default(null),
        additionalNote: Joi.string().allow('').optional().default(null),
    })
}