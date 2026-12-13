import { ObjectId, Types } from 'mongoose'
import Journal, { JournalModel} from '../model/journalModel'

async function create(journal: Journal): Promise<Journal> {
  const createdJournal = await JournalModel.create(journal)
  return createdJournal.toObject()
}

async function findById(id: Types.ObjectId): Promise<Journal | null> {
  return JournalModel.findOne({ _id: id }).lean().exec()
}

async function update(id: Types.ObjectId, updatedJournal: Journal): Promise<Journal | null> {
  const updated = await JournalModel.findByIdAndUpdate(id, updatedJournal, { new: true })
  return updated ? updated.toObject() : null
}
async function updateInfo(journal: Journal): Promise<any> {
  return JournalModel.updateOne({ _id: journal._id }, { $set: { ...journal } })
    .lean()
    .exec()
}
async function deleteById(id: Types.ObjectId): Promise<boolean> {
  const result = await JournalModel.deleteOne({ _id: id })
  return result.deletedCount === 1
}

async function findPrivateJournalById(
  id: Types.ObjectId,
): Promise<Journal | null> {
  return JournalModel.findOne({ _id: id })
    .lean<Journal>()
    .exec()
}
async function getAll(): Promise<Journal[]> {
  return await JournalModel.find({}).lean().exec()
}

async function findAllByUser(id:Types.ObjectId): Promise<Journal[]> {
  return findDetailedJournal({userId: id})
}

async function findDetailedJournal(
  query: Record<string, unknown>,
): Promise<Journal[]> {
  return JournalModel.find(query)
    .lean()
    .exec()
}
async function search(query: any, userId: ObjectId) {
  return JournalModel.find({ $text: { $search: query }, userId:userId })
    .lean()
    .exec()
}

async function removeImage(journalId: Types.ObjectId, imageUrl: string): Promise<Journal | null> {
  const journal = await JournalModel.findOne({ _id: journalId })
  if (!journal) {
    return null
  }
  const imageIndex = journal.imageArray.indexOf(imageUrl)

  if (imageIndex === -1) {
    return null 
  }
  journal.imageArray.splice(imageIndex, 1)

  const updatedJournal = await journal.save()

  return updatedJournal.toObject()
}


async function fuzzySearchJournal(query: string, userId: Types.ObjectId): Promise<Journal[]> {
  
  try {
    return JournalModel.find({
      $and: [
        { $or: [
          { 'title': { $regex: new RegExp(query, 'i') } },
          { 'content': { $regex: new RegExp(query, 'i') } },
        ]},
        { 'userId': userId }
      ]
    })
  } catch (error) {
    throw new Error('Error fetching journals')
  }
}


export default {
  create,
  findById,
  update,
  deleteById,
  getAll,
  findPrivateJournalById,
  updateInfo,
  findAllByUser,
  search,
  removeImage,
  fuzzySearchJournal
}
