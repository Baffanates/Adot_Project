import Joi from 'joi'
import { JoiAuthBearer } from '../../../../helpers/validator'

const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/

export default {
  credential: Joi.object().keys({
    role: Joi.string().valid('Mother', 'Admin', 'ContentManager', 'SuperAdmin').required(),
    email: Joi.string()
      .required()
      .regex(emailPattern)
      .message('Valid format required (e.g., "adot@a2sv.org").'),
    password: Joi.string()
      .required()
      .regex(/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*])[A-Za-z\d!@#$%^&*]{8,}$/)
      .message(
        'Password must be at least 8 characters long and contain at least one lowercase letter, one uppercase letter, one number, and one special character (!@#$%^&*)'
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
    email: Joi.string()
      .required()
      .regex(emailPattern)
      .message('Valid format required (e.g., "adot@a2sv.org").'),
    role: Joi.string().valid('Content Manager', 'Admin', 'Super Admin').required(),
    profileImage: Joi.string().optional(),
    isVerified:Joi.boolean().optional()
  }),
}
