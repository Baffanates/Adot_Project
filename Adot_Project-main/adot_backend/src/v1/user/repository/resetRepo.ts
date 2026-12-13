import Token, { TokenModel } from '../model/resetModel'

  async function create(
    email: string,
    resetToken: string,
    expirationTime: Date,
  ): Promise<{ token: Token; }> {
    const createdToken = await TokenModel.create({
              email,
              resetToken,
              expirationTime,
            })

  return {
    token: { ...createdToken.toObject() }
  }
}

async function checkTokenValidity(resetToken: string): Promise<Token | null> {
  return TokenModel.findOne({ resetToken: resetToken })
    .select(
      '+resetToken +email',
    )
    .lean()
    .exec()
}

async function deleteByToken(token: string): Promise<boolean> {
  const result = await TokenModel.deleteOne({ resetToken: token })
  return result.deletedCount === 1
}

async function findByEmail(email: string): Promise<Token | null> {
  return TokenModel.findOne({ email: email })
    .select(
      '+email',
    )
    .lean()
    .exec()
}

export default {
  create,
  checkTokenValidity,
  deleteByToken,
  findByEmail
}