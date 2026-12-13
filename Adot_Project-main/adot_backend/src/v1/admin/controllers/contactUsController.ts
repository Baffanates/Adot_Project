import { google } from "googleapis"
import {makeEmail} from '../../../helpers/otp' 
import asyncHandler from "../../../helpers/asyncHandler"
import { PublicRequest } from "app-request"
import { handleErrorResponse } from "../../../helpers/errorHandle"
import { SuccessResponse } from "../../../core/ApiResponse"
export const sendEmailContact = asyncHandler(async (req: PublicRequest, res) => {
    try {
      const senderName: string = req.body.name || ''
      const senderEmail: string = req.body.email || ''
      const msg: string = req.body.message || ''
  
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
  
      const body = `
        <html>
          <body style="font-family: Arial, sans-serif;">
            <p>Hi Adot,</p>
            <p>
              <strong>Name:</strong> ${senderName}
            </p>
            <p>
              <strong>Email:</strong> ${senderEmail}
            </p>
            <p>
              <strong>Message:</strong> ${msg}
            </p>
            <p>
              Thank you.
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
          raw: makeEmail('contact-adot@a2sv.org', 'Contact Us - Message from ' + senderName, body).toString('base64')
        }
      })
  
      new SuccessResponse('Email sent successfully',{}).send(res)
    } catch (error: any) {
      handleErrorResponse(error, res)
    }
  })
  
  