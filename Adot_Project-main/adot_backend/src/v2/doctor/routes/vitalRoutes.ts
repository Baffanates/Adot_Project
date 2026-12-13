import express from "express"
import { getAllBp, getAllBs, getAllVitals, getAllWeight, getBpGraphData, getBsGraph, getWeightGraph } from "../controllers/vitalsController"
import { isAuthorizedDoctor } from "../../../middlewares/doctor/authorization"

const sharedVitalsRoutes = express.Router()

sharedVitalsRoutes.get('/v2/doctor/vitals/:id',isAuthorizedDoctor, getAllVitals)
sharedVitalsRoutes.get('/v2/doctor/vitals/weight/:id',isAuthorizedDoctor, getAllWeight)
sharedVitalsRoutes.get('/v2/doctor/vitals/Bp/:id',isAuthorizedDoctor,getAllBp)
sharedVitalsRoutes.get('/v2/doctor/vitals/Bs/:id',isAuthorizedDoctor,getAllBs)
sharedVitalsRoutes.post('/v2/doctor/vitals/weight/graph/:id',isAuthorizedDoctor, getWeightGraph)
sharedVitalsRoutes.post('/v2/doctor/vitals/Bp/graph/:id', isAuthorizedDoctor,getBpGraphData)
sharedVitalsRoutes.post('/v2/doctor/vitals/Bs/graph/:id', isAuthorizedDoctor, getBsGraph)


export default sharedVitalsRoutes