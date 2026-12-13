import axios from 'axios'
import { google } from 'googleapis'
import otpGenerator from 'otp-generator'

export const sendSMS = (phone: string, msg: string) => {
    axios({
        url: process.env.SMS_URL,
        method: "POST",
        data: {
            'msg': msg,
            'phone': phone,
            'token': process.env.SMS_TOKEN
        }
    })
        .then(response => {
            // eslint-disable-next-line no-console
            console.log(response.data.url)
        })
        .catch(error => {
            // eslint-disable-next-line no-console
            console.log(error)
        })
}

export const generateOTP = (length: number) => {
    const OTP = otpGenerator.generate(length, {
        digits: true,
        lowerCaseAlphabets: false,
        upperCaseAlphabets: false,
        specialChars: false
    })

    return OTP
}
export const generatePassword = (length: number) => {
  const OTP = otpGenerator.generate(length, {
      digits: true,
      lowerCaseAlphabets: false,
      upperCaseAlphabets: false,
      specialChars: false
  })

  return OTP
}
export async function sendEmail(email: string, msg: string): Promise<void> {
    const OAuth2 = google.auth.OAuth2
    
    const oauth2Client = new OAuth2(
      process.env.CLIENT_ID,
      process.env.CLIENT_SECRET,
      'https://developers.google.com/oauthplayground'
    )
  
  
    // Set the credentials obtained by running the OAuth2 flow
    const refreshToken = process.env.REFRESH_TOKEN
  
    oauth2Client.setCredentials({
      refresh_token: refreshToken
    })
  
    const gmail = google.gmail({
      version: 'v1',
      auth: oauth2Client
    })
  
    try {
    const body = 
    `
        <html>
          <body style="font-family: Arial, sans-serif;">
  
          <p>Hi there,</p>
            <p>
              <strong>This is your email verification code:</strong> <a href="${msg}" style="color: #007bff;">${msg}</a>
            </p>
  
            <p>
              Thank you for using our services.
            </p>
  
            <p>
              Best regards,<br/>
              Adot Team
            </p>
  
          </body>
        </html>`
  
      await gmail.users.messages.send({
        userId: 'me',
        requestBody: {
          raw: makeEmail(email, 'OTP Verification', body).toString('base64')
        }
      })
    } catch (error: any) {
      // eslint-disable-next-line no-console
      console.error('Error sending email:', error.message)
    }
  }
  
  export async function sendPassword(email: string, msg: string, name:string): Promise<void> {
    const OAuth2 = google.auth.OAuth2
    
    const oauth2Client = new OAuth2(
      process.env.CLIENT_ID,
      process.env.CLIENT_SECRET,
      'https://developers.google.com/oauthplayground'
    )
  
  
    const refreshToken = process.env.REFRESH_TOKEN
  
    oauth2Client.setCredentials({
      refresh_token: refreshToken
    })
  
    const gmail = google.gmail({
      version: 'v1',
      auth: oauth2Client
    })
  
    try {
    const body = 
    `
    <html>
      <body style="font-family: Arial, sans-serif;">
        <p>Hi ${name},</p>
        <p>
          <strong>Your doctor invited you to use Adot. Please use this password to login:</strong> 
          <a href="${msg}" style="color: #007bff;">${msg}</a>
        </p>
        <p>If you do not have the app downloaded, you can access it using this link: 
          <a href="https://play.google.com/store/apps/details?id=org.a2sv.adot_mobile" style="color: #007bff;">Adot App</a>
        </p>
        <p>Thank you for using our services.</p>
        <p>Best regards,<br/>Adot Team</p>
      </body>
    </html>`
  
      await gmail.users.messages.send({
        userId: 'me',
        requestBody: {
          raw: makeEmail(email, 'OTP Verification', body).toString('base64')
        }
      })
    } catch (error: any) {
      // eslint-disable-next-line no-console
      console.error('Error sending email:', error.message)
    }
  }
  
export function makeEmail(to: any, subject: any, body: any) {
  const boundary = 'boundary-string'
  const email = [
    `To: ${to}`,
    `Subject: ${subject}`,
    'MIME-Version: 1.0',
    `Content-Type: multipart/alternative; boundary=${boundary}`,
    '',
    `--${boundary}`,
    'Content-Type: text/plain; charset="UTF-8"',
    'Content-Transfer-Encoding: 7bit',
    '',
    'This is a plain text version.',
    '',
    `--${boundary}`,
    'Content-Type: text/html; charset="UTF-8"',
    'Content-Transfer-Encoding: 7bit',
    '',
    body,
    `--${boundary}--`
  ].join('\n')
  const encodedEmail = Buffer.from(email)
  return encodedEmail
}

