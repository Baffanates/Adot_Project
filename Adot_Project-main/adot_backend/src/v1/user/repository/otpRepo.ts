import Otp, { OtpModel } from '../model/otp'

async function findByPhone(phone: string): Promise<Otp | null> {
    return OtpModel.findOne({ phoneNumber: phone })
      .select(
        '+phoneNumber +otp',
      )
      .lean()
      .exec()
  }


  async function create(
    otp: Otp,
  ): Promise<{ otp: Otp; }> {
  
  const createdOtp = await OtpModel.create(otp)

  return {
    otp: { ...createdOtp.toObject() }
  }
}

async function update(existingOtp: Otp): Promise<Otp | null> {
  let updatedOtp = null
  if(existingOtp.phoneNumber){
   updatedOtp = await OtpModel.findOneAndUpdate(
    { phoneNumber: existingOtp.phoneNumber },
    { otpCode: existingOtp.otpCode },
    { new: true }
  )}
  else { updatedOtp = await OtpModel.findOneAndUpdate(
    { email: existingOtp.email },
    { otpCode: existingOtp.otpCode },
    { new: true }
  )}
  if (!updatedOtp) {
    return null
  }
  return updatedOtp.toObject()
}
async function findByOtp(otpCode: string): Promise<Otp | null> {
  return OtpModel.findOne({ otpCode: otpCode })
    .select(
      '+phoneNumber +otp',
    )
    .lean()
    .exec()
}
async function deleteOtp(phone:string):Promise<any>{
  return OtpModel.deleteOne({phoneNumber:phone})
}

async function findByEmail(email: string): Promise<Otp | null> {
  return await OtpModel.findOne({ email: email })
    .lean()
    .exec()
}

export default {
  findByPhone,
  create,
  update,
findByOtp,
deleteOtp,
findByEmail
}