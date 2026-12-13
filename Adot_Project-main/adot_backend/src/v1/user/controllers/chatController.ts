import { Response } from 'express'
import OpenAI from 'openai'
import { prompt } from '../../../helpers/chatPromps'
import { SuccessResponse } from '../../../core/ApiResponse'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import { ProtectedRequest } from 'app-request'
import toolUsersRepo from '../repository/toolUsersRepo'

export const userChat = async (req: ProtectedRequest, res: Response) => {
  try {
      const { userQuestion, chatHistoryObj } = req.body

      const openai = new OpenAI({
        apiKey: process.env.OPENAI_API_KEY,
      })
    
      const firstHistory = prompt()

      const messages: {role: 'system' | 'user' | 'assistant', content: string}[] = []

      if (firstHistory) {
        messages.push({ role: 'system', content: firstHistory[0]})
      }

      for (const [user_text, assistant_text] of chatHistoryObj) {
        messages.push({ role: "user", content: user_text })
        messages.push({ role: "assistant", content: assistant_text })
      }

      messages.push({ role: "user", content: userQuestion })


      const maxTokens = 1000 

      const completion = await openai.chat.completions.create({
          model: "gpt-3.5-turbo",
          messages: messages,
          max_tokens: maxTokens,
      })

      const completion_text = completion.choices[0].message.content
    
        const incomingDate = Date.now()
        const dateObject = new Date(incomingDate)

        const formattedDate = new Date(
          dateObject.getFullYear(),
          dateObject.getMonth(),
          dateObject.getDate()
        )


        const userId = req.user._id

        const existingChat = await toolUsersRepo.findToolUserByDateAndUserId(formattedDate,userId)
        
        if (!existingChat){

          const toolData = {userId: userId, action: 'Create', toolName: 'Chat', createdAt: dateObject, updatedAt:dateObject}
          await toolUsersRepo.create(toolData)
        }
      
      chatHistoryObj.push([userQuestion, completion_text])

      new SuccessResponse("User chat response successful!", { chatHistoryObj }).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
}
