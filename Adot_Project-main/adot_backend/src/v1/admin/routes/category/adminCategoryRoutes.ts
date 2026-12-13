import express from 'express'
import schema from './schema'
import validator from '../../../../helpers/validator'
import {createCategory,getAllCategoriesWithTopics, getCategoryById,  fuzzySearchCategories, getActiveCategoriesByDate,getActiveCategoriesByRank, getActiveCategoriesByTitle, updateCategory, deleteCategory,archiveCategory, unarchiveCategory,getArchivedCategoriesByDate, getArchivedCategoriesByRank, getArchivedCategoriesByTitle, getSortedCategories, allActive } from '../../controllers/adminCategoryController'
 import { isDashboardUser } from '../../../../middlewares/dashboard/authorization'

const adminCategoryRouter = express.Router()

adminCategoryRouter.get('/v1/admin/categories/search', isDashboardUser, fuzzySearchCategories)
adminCategoryRouter.post('/v1/admin/categories/create', validator(schema.category), isDashboardUser, createCategory)
adminCategoryRouter.get('/v1/admin/categories/:id', isDashboardUser, getCategoryById)
adminCategoryRouter.put('/v1/admin/categories/:id', validator(schema.categoryUpdate), isDashboardUser, updateCategory)
adminCategoryRouter.delete('/v1/admin/categories/:id', isDashboardUser, deleteCategory)
adminCategoryRouter.get('/v1/admin/categories',isDashboardUser, getAllCategoriesWithTopics)
adminCategoryRouter.put('/v1/admin/archiveCategory/:id', isDashboardUser, archiveCategory)
adminCategoryRouter.put('/v1/admin/unarchiveCategory/:id',isDashboardUser, unarchiveCategory)
 

adminCategoryRouter.get('/v1/admin/categories/active/by-date', isDashboardUser, getActiveCategoriesByDate)
adminCategoryRouter.get('/v1/admin/categories/active/by-title', isDashboardUser, getActiveCategoriesByTitle)
adminCategoryRouter.get('/v1/admin/categories/active/by-rank',isDashboardUser, getActiveCategoriesByRank)

adminCategoryRouter.get('/v1/admin/categories/archived/by-date', isDashboardUser, getArchivedCategoriesByDate)
adminCategoryRouter.get('/v1/admin/categories/archived/by-title', isDashboardUser, getArchivedCategoriesByTitle)
adminCategoryRouter.get('/v1/admin/categories/archived/by-rank', isDashboardUser, getArchivedCategoriesByRank)

adminCategoryRouter.get('/v1/admin/sorted-categories', isDashboardUser, getSortedCategories)
adminCategoryRouter.get('/v1/admin/allActive', isDashboardUser, allActive)


export default adminCategoryRouter
