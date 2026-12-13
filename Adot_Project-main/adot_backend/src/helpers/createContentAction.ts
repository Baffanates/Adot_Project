import { ObjectId } from "mongodb"
import ContentAction from "../v1/admin/model/contentActionsModel"
import contentActionRepo from "../v1/admin/repository/adminContentActionRepo"
export const createContentAction = async (userId: ObjectId,
    documentId: ObjectId,
    documentName: string,
    action: string,
    payload: string,
    isSuccess: boolean) => {
    await contentActionRepo.create({
        userId: userId,
        documentId: documentId,
        documentName: documentName,
        action: action,
        payload: payload,
        isSuccess: isSuccess,
    } as ContentAction)
}

