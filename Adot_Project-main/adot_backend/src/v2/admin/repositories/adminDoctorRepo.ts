import { Types } from "mongoose"
import Doctors, { DoctorModel } from "../../doctor/models/doctorModel"

const findFilteredAndSorted = async (
    options: FilterOptions1,
    pageNumber: number,
    limit: number
  ) => {
    const { sortBy, sortOrder, status, searchQuery } = options
    const skipValue = Math.max(0, limit * (pageNumber - 1))
  
    let query = DoctorModel.find()
  
    if (status && Array.isArray(status) && status.length > 0) {
      const statusFilters = status.map((s) => {
        switch (s) {
          case 'Archived':
            return { isActive: false }
          case 'Pending':
            return { isVerified: false, isActive: true }
          case 'Active':
            return { isActive: true, isVerified: true }
          default:
            return { isActive: true, isVerified: true }
        }
      })
      query = query.or(statusFilters)
    }
    
    if (searchQuery) {
      const searchFilter = [
        { firstName: { $regex: new RegExp(searchQuery.trim(), 'i') } },
        { lastName: { $regex: new RegExp(searchQuery.trim(), 'i') } },
        { title: { $regex: new RegExp(searchQuery.trim(), 'i') } },
        { bio: { $regex: new RegExp(searchQuery.trim(), 'i') } },
      ]
      query = query.and([{ $or: searchFilter }])
    }
  
    const users: Doctors[] = await query.lean().exec()
  
    if (sortBy === 'name') {
      users.sort((a, b) => {
        if (sortOrder === 'asc') {
          return a.firstName.localeCompare(b.firstName, undefined, { sensitivity: 'base' })
        } else {
          return b.firstName.localeCompare(a.firstName, undefined, { sensitivity: 'base' })
        }
      })
    } else if (sortBy === 'date') {
      users.sort((a, b) => (sortOrder === 'asc' ? a.createdAt.getTime() - b.createdAt.getTime() : b.createdAt.getTime() - a.createdAt.getTime()))
    }
    else if (sortBy === 'year'){
        users.sort((a,b) => (sortOrder === 'asc' ? a.yearOfExperince - b.yearOfExperince :b.yearOfExperince - a.yearOfExperince))
    }
    
    const paginated = users.slice(skipValue, skipValue + limit)
    const userCount = users.length
    return { users: paginated, count: userCount }
  }
  
  interface FilterOptions1 {
    sortBy?: 'name' | 'date' | 'year' ;
    sortOrder?: 'asc' | 'desc';
    status?: 'Pending' | 'Archived' | 'Active' | string[];
    searchQuery?: string
  }
  async function findById(id: Types.ObjectId): Promise<Doctors | null> {
    return DoctorModel.findOne({ _id: id })
      .lean()
      .exec()
  } 
  
  export default{
    findFilteredAndSorted,
    findById
  }