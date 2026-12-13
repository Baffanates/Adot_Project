import { model, Schema} from 'mongoose'

export const DOCUMENT_NAME = 'Hospital'
export const COLLECTION_NAME = 'hospitals'

export default interface hosptial {
    name: string,
    city?:string,
    country?:string,
    updatedAt?: Date
    createdAt?: Date
}

const hospitalSchema = new Schema<hosptial>({
    name: {
        type: Schema.Types.String,
        required: true
    },
    city: {
        type: Schema.Types.String,
        required: false
    },
    country: {
        type: Schema.Types.String,
        required: false
    },
},
    {
        timestamps: {
            createdAt: 'createdAt',
            updatedAt: 'updatedAt'
        }

    })

export const HospitalModel = model<hosptial>(DOCUMENT_NAME, hospitalSchema, COLLECTION_NAME)