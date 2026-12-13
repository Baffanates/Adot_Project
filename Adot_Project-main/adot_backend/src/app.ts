import cors from "cors"
import express, { NextFunction, Request, Response } from "express"
import { environment } from "./config"
import {
  ApiError,
  ErrorType,
  InternalError,
  NotFoundError,
} from "./core/ApiError"
import Logger from "./core/logger"
import * as NotificationService from './helpers/notificationService'
import contactUsRouter from "./v1/admin/routes/contactUs/contactUsRoutes"
import * as adminRoutes from './v1/admin/routes/index'
import versionRouter from "./v1/admin/routes/version/versionRoutes"
import dangerRouter from "./v1/user/routes/danger/dangerRoutes"
import * as userRoutes from './v1/user/routes/index'
import AdminDoctorRouter from "./v2/admin/routes/adminDoctorRoutes"
import AdminReferenceRouter from "./v2/admin/routes/adminReferenceRoutes"
import conversationRouter from "./v2/chat/routes/conversationRoutes"
import messageRouter from "./v2/chat/routes/messageRoutes"
import addtionalNotesrouter from "./v2/doctor/routes/additionalNotes/addtitionalNotesRoutes"
import doctorAppointmentRouter from "./v2/doctor/routes/appointment/appointmentRoutes"
import contractionRoutes from "./v2/doctor/routes/contractionRoutes"
import DoctorRouter from "./v2/doctor/routes/doctorRoutes"
import hospitalRouter from "./v2/doctor/routes/hospitalRoutes"
import kickCountRoutes from "./v2/doctor/routes/kickCountRoute"
import medicationRoutes from "./v2/doctor/routes/medicationRoutes"
import sharedVitalsRoutes from "./v2/doctor/routes/vitalRoutes"
import patientDoctor from "./v2/user/routes/doctorPatient/doctorPatientRoutes"
import userDoctorPatientRoutes from "./v2/user/routes/doctorPatient/doctorPatientRoutes"
const app = express()



process.on("uncaughtException", (e) => {
  Logger.error(e)
})
app.use(express.json({ limit: "10mb" }))
app.use(
  express.urlencoded({ limit: "10mb", extended: true, parameterLimit: 50000 })
)

app.use(cors())

app.use('/api', adminRoutes.AdminRouter)
app.use('/api', adminRoutes.signUpAdminRouter)
app.use('/api', adminRoutes.verifiedAdminRouter)
app.use('/api', adminRoutes.adminCategoryRouter)
app.use('/api', adminRoutes.FeedbackRouter)
app.use('/api', adminRoutes.funFactRouter)
app.use('/api', adminRoutes.adminInsightRouter)
app.use('/api', adminRoutes.adminQuestionRouter)
app.use('/api', adminRoutes.adminQuizRouter)
app.use('/api', adminRoutes.ReportAdminrouter)
app.use('/api', adminRoutes.statRouter)
app.use('/api', adminRoutes.adminTopicRouter)
app.use('/api', adminRoutes.activeUserRouter)

app.use('/api', userRoutes.questionRouter)
app.use('/api', userRoutes.quizRouter)
app.use('/api', userRoutes.appointmentRouter)
app.use('/api', userRoutes.loginRouter)
app.use('/api', userRoutes.logoutRouter)
app.use('/api', userRoutes.resetRouter)
app.use('/api', userRoutes.signUpRouter)
app.use('/api', userRoutes.categoryRouter)
app.use('/api', userRoutes.chatRouter)
app.use('/api', userRoutes.contactRouter)
app.use('/api', userRoutes.ctRouter)
app.use('/api', userRoutes.feedbackrouter)
app.use('/api', userRoutes.dykRouter)
app.use('/api', userRoutes.insightRouter)
app.use('/api', userRoutes.insightSearchRouter)
app.use('/api', userRoutes.kickCounterRouter)
app.use('/api', userRoutes.medicationRouter)
app.use('/api', userRoutes.notificationRouter)
app.use('/api', userRoutes.otpRouter)
app.use('/api', userRoutes.myProfileRouter)
app.use('/api', userRoutes.Reportrouter)
app.use('/api', userRoutes.sampleRouter)
app.use('/api', userRoutes.sessionRouter)
app.use('/api', userRoutes.topicRouter)
app.use('/api', userRoutes.progressRoute)
app.use('/api', userRoutes.bpRouter)
app.use('/api', userRoutes.sugarRouter)
app.use('/api', userRoutes.weightRouter)
app.use('/api', userRoutes.webRouter)
app.use('/api', versionRouter)
app.use('/api', contactUsRouter)
app.use('/api', dangerRouter)
app.use('/api', DoctorRouter)
app.use('/api', sharedVitalsRoutes)
app.use('/api', kickCountRoutes)
app.use('/api', contractionRoutes)
app.use('/api', AdminDoctorRouter)
app.use('/api', hospitalRouter)
app.use('/api', medicationRoutes)
app.use('/api', doctorAppointmentRouter)
app.use('/api', addtionalNotesrouter)
app.use('/api', conversationRouter)
app.use('/api', messageRouter)
app.use('/api', userDoctorPatientRoutes)
app.use('/api', AdminReferenceRouter)
app.use('/api', patientDoctor)


// Journal router should be last
app.use('/api', userRoutes.journalRouter)

NotificationService.startNotificationScheduler()

app.get("/telegram-web-hook", (req: Request, res: Response) => {
  res.status(200).json({ status: "OK telegram" })
})

app.get("/health", (req: Request, res: Response) => {
  res.status(200).json({ status: "OK" })
})

app.use((req: Request, res: Response, next: NextFunction) =>
  next(new NotFoundError())
)

app.use((err: Error, req: Request, res: Response) => {
  if (err instanceof ApiError) {
    ApiError.handle(err, res)
    if (err.type === ErrorType.INTERNAL)
      Logger.error(
        `500 - ${err.message} - ${req.originalUrl} - ${req.method} - ${req.ip}`
      )
  } else {
    Logger.error(
      `500 - ${err.message} - ${req.originalUrl} - ${req.method} - ${req.ip}`
    )
    Logger.error(err)
    if (environment === "development") {
      return res.status(500).send(err)
    }
    ApiError.handle(new InternalError(), res)
  }
})

export default app