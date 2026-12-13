import Joi from 'joi'
const phoneNumberPattern = /^\+\d{12}$/
const emailPattern: RegExp = /^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/

export default {
    
    credential: Joi.object().keys({
        phoneNumber:Joi.string().optional()
        .regex(phoneNumberPattern),
        email:Joi.string().optional().regex(emailPattern).message('Please use valid email like adot@a2sv.org'),
        newPassword: Joi.string()
        
            .required()
            .min(4)
            .message(
                'Password must be at least 4 characters long'
            ),
    })
}