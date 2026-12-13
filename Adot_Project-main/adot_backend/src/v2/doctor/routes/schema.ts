import Joi from 'joi'
import { JoiAuthBearer } from '../../../helpers/validator'

const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
const phoneNumberPattern = /^\+\d{12}$/

export default {
  credential: Joi.object().keys({
    email: Joi.string()
      .required()
      .regex(emailPattern)
      .message('Valid format required (e.g., "adot@a2sv.org").'),
    password: Joi.string()
      .required().min(3)
      .message(
        'Password must be at least 4 characters long.'
      ),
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
    phoneNumber: Joi.string().optional().regex(phoneNumberPattern).message('Valid format required (e.g., +251912121212)'),
    email: Joi.string()
      .required()
      .regex(emailPattern)
      .message('Valid format required (e.g., "adot@a2sv.org").'),
    profileImage: Joi.string().optional(),
    isVerified:Joi.boolean().optional()
  }),
  addHospital: Joi.object().keys({
    name: Joi.string().required(),
    city: Joi.string().optional(),
    country: Joi.string().optional()
  })
}
