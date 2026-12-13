import { SignOptions, VerifyOptions, sign, verify } from 'jsonwebtoken'
import { BadTokenError, InternalError, TokenExpiredError } from './ApiError'
import Logger from './logger'

export class JwtPayload {
  aud: string
  sub: string
  iss: string
  iat: number
  exp: number
  prm: string
  constructor(
    issuer: string,
    audience: string,
    subject: string,
    param: string,
    validity: number,
  ) {
    this.iss = issuer
    this.aud = audience
    this.sub = subject
    this.iat = Math.floor(Date.now() / 1000)
    this.exp = this.iat + validity
    this.prm = param
  }
}

async function encode(payload: JwtPayload): Promise<string> {
  const secret = process.env.JWT_SECRET // Use your secret key environment variable
  if (!secret) throw new InternalError('Token generation failure')

  const signOptions: SignOptions = { algorithm: 'HS256' }

  return new Promise((resolve, reject) => {
    sign({ ...payload }, secret, signOptions, (error, encoded) => {
      if (error) {
        reject(error)
      } else {
        resolve(encoded as string)
      }
    })
  })
}


async function validate(token: string): Promise<JwtPayload> {
  const secret = process.env.JWT_SECRET // Use your secret key environment variable
  const verifyOptions: VerifyOptions = { algorithms: ['HS256'] }

  if (!secret) {
    return Promise.reject(new InternalError('Token generation failure'))
  }

  return new Promise((resolve, reject) => {
    verify(token, secret, verifyOptions, (error, decoded) => {
      if (error) {
        Logger.debug(error)
        if (error.name === 'TokenExpiredError') {
          reject(new TokenExpiredError())
        } else {
          reject(new BadTokenError())
        }
      } else {
        resolve(decoded as JwtPayload)
      }
    })
  })
}


async function decode(token: string): Promise<JwtPayload> {
  const secret = process.env.JWT_SECRET // Use your secret key environment variable
  const verifyOptions: VerifyOptions = { algorithms: ['HS256'], ignoreExpiration: true }

  if (!secret) {
    return Promise.reject(new InternalError('Token generation failure'))
  }

  return new Promise((resolve, reject) => {
    verify(token, secret, verifyOptions, (error, decoded) => {
      if (error) {
        Logger.debug(error)
        reject(new BadTokenError())
      } else {
        resolve(decoded as JwtPayload)
      }
    })
  })
}

export default {
  encode,
  validate,
  decode,
}