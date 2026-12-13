import Joi from 'joi'
import { JoiAuthBearer } from '../../../../helpers/validator'

const emailPattern: RegExp = /^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/
const phoneNumberPattern = /^\+\d{12}$/

export default {
  credential: Joi.object().keys({
    phoneNumber: Joi.string()
      .optional()
      .regex(phoneNumberPattern)
      .message('Valid format required (e.g., "+251912121212").'),
    password: Joi.string()
      .required()
      .min(4)
      .message(
        'Password must be at least 4 characters long'
      ),
      email: Joi.string()
      .optional()
      .regex(emailPattern)
      .message('Valid format required (e.g., "adot@a2sv.org or adot@gmail.com").'),
      deviceToken: Joi.string(),
  }),
  refreshToken: Joi.object().keys({
    refreshToken: Joi.string().required().min(1),
  }),
  auth: Joi.object()
    .keys({
      authorization: JoiAuthBearer().required(),
    })
    .unknown(true),
  signup: Joi.object().keys({
    firstName: Joi.string().required().min(3),
    lastName: Joi.string().required().min(3),
    email: Joi.string()
      .optional()
      .regex(emailPattern)
      .message('Valid format required (e.g., "adot@a2sv.org or adot@gmail.com").'),
    dateOfBirth: Joi.number().optional(),
    age: Joi.number().optional(),
    numofchildren: Joi.number().optional(),
    phoneNumber: Joi.string()
      .optional()
      .regex(phoneNumberPattern)
      .message('Valid format required (e.g., "+251912121212").'),
    password: Joi.string()
      .required()
      .min(4)
      .message(
        'Password must be at least 4 characters long'
      ),
    profileImage: Joi.string().optional(),
    isVerified:Joi.boolean().optional(),
    gestationalAge:Joi.number().optional(),
    firstUltrasoundDate:Joi.date().optional(),
    isDelivered:Joi.boolean().optional(),
    deliveryDate:Joi.date().optional(),
    deliveryLocation:Joi.string().optional(),
    deliveryType: Joi.string().optional(),
    deliveryComplications:Joi.string().optional(),
    condition:Joi.string().optional(),    
  }),
}
