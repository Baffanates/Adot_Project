import { SuccessResponse } from '../../../core/ApiResponse'
import { ProtectedRequest, RoleRequest } from 'app-request'
import asyncHandler from '../../../helpers/asyncHandler'
import JournalRepo from '../repository/journalRepo'
import mongoose from 'mongoose' 
import { BadRequestError, NotFoundError } from '../../../core/ApiError'
import Journal from '../model/journalModel'
import journalRepo from '../repository/journalRepo'
import { handleErrorResponse } from '../../../helpers/errorHandle'
import toolUsersRepo from '../repository/toolUsersRepo'

// Create a new journal entry

export const createJournal = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const newJournal = await JournalRepo.create({
      title:req.body.title,
      userId:req.body.userId,
      voice:req.body.voice,
      imageArray:req.body.image,
      content:req.body.content,
      imageUrl:req.body.imageUrl,
      voiceUrl:req.body.voiceUrl
    } as unknown as Journal)
    const toolData = {userId: req.user._id, action: 'Create', toolName: 'Journal', createdAt: new Date(), updatedAt:new Date()}
    await toolUsersRepo.create(toolData)
    new SuccessResponse('Journal created successfully', newJournal ).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

export const SearchJournal = asyncHandler(async (req: ProtectedRequest, res) => {
  const query  = req.query.query as string

  if (!query || query === '') {
    throw new BadRequestError('No parameter passed')
  }
  try {
    const journals = await journalRepo.search(query, req.user._id)
    new SuccessResponse('Journals found', journals).send(res)

  } catch (error) {
    handleErrorResponse(error, res)
  }
})
export const fuzzySearchJournal = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const searchQuery = req.query.query as string
    if (!searchQuery || searchQuery === '') {
      throw new BadRequestError('No parameter passed')
    }
    const journals = await journalRepo.fuzzySearchJournal(searchQuery, req.user._id)
    if (!journals) {
      throw new BadRequestError('Journal not found')
    }
    new SuccessResponse('Journal found', journals).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})

// Get a journal entry by ID
export const getJournalById = asyncHandler(async (req: RoleRequest, res) => {
  try{
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const journal = await JournalRepo.findById(objectId)
  if (!journal) {
    throw new NotFoundError('Journal not found')
  }
  new SuccessResponse('Journal found', journal).send(res)
}catch(error){
  handleErrorResponse(error, res)
}})

export const updateJournal = asyncHandler(async (req: ProtectedRequest, res) => {
  try{
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)

  const journalExist = await journalRepo.findPrivateJournalById(objectId)

  if (!journalExist) {
    throw new NotFoundError('Journal not found')
  }
    
    
  if (req.body.imageArray) {
    journalExist.imageArray = Array.isArray(req.body.imageArray) ? req.body.imageArray : [req.body.imageArray]
  }
  
    if (req.body.image){
      journalExist.imageArray = journalExist.imageArray.concat(req.body.image)
    }
    

    if (req.body.title){
      journalExist.title = req.body.title
    }
    if (req.body.content){
      journalExist.content = req.body.content
    }
    if (req.body.imageUrl){
      journalExist.imageUrl = req.body.imageUrl
    }
    if (req.body.voiceUrl) {
      journalExist.voiceUrl = req.body.voiceUrl
    }

    await JournalRepo.updateInfo(journalExist)


    new SuccessResponse('Journal updated successfully', journalExist).send(res)
  }catch(error){
    handleErrorResponse(error, res)
  }}
)


// Delete a journal entry by ID
export const deleteJournal = asyncHandler(async (req: RoleRequest, res) => {
  try{
  const { id } = req.params
  const objectId = new mongoose.Types.ObjectId(id)
  const success = await JournalRepo.deleteById(objectId)
  if (!success) {
    throw new NotFoundError('Journal not found')
  }
  res.status(204).end()
}catch(error){
  handleErrorResponse(error, res)
}})

// Get all journal entries
export const getAllJournals = asyncHandler(async (req: ProtectedRequest, res) => {
  try{
    const userId = req.user._id
    const journals = await journalRepo.findAllByUser(userId)
    const toolData = {userId: req.user._id, action: 'Read', toolName: 'Journal', createdAt: new Date(), updatedAt:new Date()}
    await toolUsersRepo.create(toolData)
    new SuccessResponse('Journals found',journals).send(res)
 }catch (error){
  handleErrorResponse(error, res)
 }
})

export const deleteImageFromJournal = asyncHandler(async (req: ProtectedRequest, res) => {
  try {
    const { journalId, imageUrl } = req.body 
   
    const updatedJournal = await journalRepo.removeImage(journalId, imageUrl)

    if (!updatedJournal) {
      throw new NotFoundError('Journal or Image in the Journal not found')
    }

    new SuccessResponse('Image deleted from the journal', updatedJournal).send(res)
  } catch (error) {
    handleErrorResponse(error, res)
  }
})
