import Joi from 'joi'

export default {
    credential: Joi.object().keys({
        oldPassword: Joi.string().required(),
        newPassword: Joi.string()
            .required()
            .min(4)
            .message(
                'Password must be at least 4 characters long'
            ),
    })
}
