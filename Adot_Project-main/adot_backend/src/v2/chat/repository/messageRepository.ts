import { Types } from 'mongoose'
import { Message, messageModel } from '../model/messageModel'

async function create(message: Message): Promise<Message> {
    const createdMessage = await messageModel.create(message)
    return createdMessage.toObject()
}

async function findLastMessage(conversationId: Types.ObjectId | any): Promise<Message | null> {
    return messageModel.findOne({ conversation: conversationId }).sort({ updatedAt: -1 }).lean().exec()
}
async function findAllGrouped(conversationId: Types.ObjectId | any, pageNumber: number, limit: number): Promise<Message[]> {
    const skipValue = Math.max(0, limit * (pageNumber - 1))
    return messageModel.aggregate([
        { $match: { conversation: conversationId } },
        { $sort: { updatedAt: -1 } },
        {
            $group: {
                _id: {
                    year: { $year: "$updatedAt" },
                    month: { $month: "$updatedAt" },
                    day: { $dayOfMonth: "$updatedAt" }
                },
                messages: { $push: "$$ROOT" }
            }
        },
        {
            $sort: {
                "_id.year": -1,
                "_id.month": -1,
                "_id.day": -1
            }
        },
        { $skip: skipValue },
        { $limit: limit }
    ]).exec()
}


async function findById(id: Types.ObjectId): Promise<Message | null> {
    return messageModel.findOne({ _id: id }).lean().exec()
}

async function update(id: Types.ObjectId, updatedMessage: Message): Promise<Message | null> {
    const updated = await messageModel.findByIdAndUpdate(id, updatedMessage, { new: true })
    return updated ? updated.toObject() : null
}

async function deleteById(id: Types.ObjectId): Promise<boolean> {
    const result = await messageModel.deleteOne({ _id: id })
    return result.deletedCount === 1
}   

export default {
    create,
    findLastMessage,
    findById,
    update,
    deleteById,
    findAllGrouped
}
