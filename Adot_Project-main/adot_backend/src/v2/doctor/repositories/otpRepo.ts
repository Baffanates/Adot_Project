import Otp, { OtpModel } from '../../../v1/user/model/otp'


async function create(
    otp: Otp,
  ): Promise<{ otp: Otp; }> {
  
  const createdOtp = await OtpModel.create(otp)

  return {
    otp: { ...createdOtp.toObject() }
  }
}

async function update(existingOtp: Otp): Promise<Otp | null> {

const updatedOtp = await OtpModel.findOneAndUpdate(
    { email: existingOtp.email },
    { otpCode: existingOtp.otpCode },
    { new: true }
  )
  if (! updatedOtp) return null
  return updatedOtp.toObject()
}
async function findByOtp(otpCode: string): Promise<Otp | null> {
  return await OtpModel.findOne({ otpCode: otpCode })
    .lean()
    .exec()
}
async function deleteOtp(phone:string):Promise<any>{
  return await OtpModel.deleteOne({phoneNumber:phone})
}

async function findByEmail(email: string): Promise<Otp | null> {
  return await OtpModel.findOne({ email: email })
    .lean()
    .exec()
}

export default {
  create,
  update,
findByOtp,
deleteOtp,
findByEmail
}