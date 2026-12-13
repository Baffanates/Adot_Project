import dotenv from 'dotenv'
import express from 'express'

// Import all your routers
import adminCategoryRouter from '../src/v1/admin/routes/category/adminCategoryRoutes'
import adminInsightRoutes from '../src/v1/admin/routes/insight/adminInsightRoutes'
import adminQuestionRouter from '../src/v1/admin/routes/quiz/adminQuestionRoute'
import adminQuizRouter from '../src/v1/admin/routes/quiz/adminQuizCategoryRoute'
import adminTopicRoutes from '../src/v1/admin/routes/topic/adminTopicRoutes'
import ctRouter from '../src/v1/user/routes/contractionTimer/ctRoutes'
import insightRouter from '../src/v1/user/routes/insight/insightRoutes'
import sampleRouter from '../src/v1/user/routes/sample/sampleRoutes'
import topicRouter from '../src/v1/user/routes/topic/topicRoutes'
import bpRouter from '../src/v1/user/routes/vitals/bloodPressureRoutes'
import sugarRouter from '../src/v1/user/routes/vitals/sugarRoutes'
import statRouter from '../src/v1/admin/routes/stat/statAnalysisRoutes'
import AdminRouter from '../src/v1/admin/routes/adminUser/adminRoutes'
import dangerRouter from '../src/v1/user/routes/danger/dangerRoutes' 
import weightRouter from '../src/v1/user/routes/vitals/weightRoutes'
import categoryRouter from '../src/v1/user/routes/category/categoryRoutes'
import appointmentRouter from '../src/v1/user/routes/appointment/appointmentRoute' 
import medicationRouter from '../src/v1/user/routes/medication/medicationRoute'
import kickCounterRouter from '../src/v1/user/routes/kickCounter/kickCounterRoutes' 
import journalRouter from '../src/v1/user/routes/journal/journalRoutes'
import quizRouter from '../src/v1/user/routes/Quiz/questionRoute'
import questionRouter from '../src/v1/user/routes/Quiz/quizCategoryRoutes'
import chatRouter from '../src/v1/user/routes/chat/chatRouter'
import activeUserRouter from  '../src/v1/admin/routes/userEngagement/activeUsersRoutes'
import signUpRouter from '../src/v1/user/routes/auth/signup'
import loginRouter from '../src/v1/user/routes/auth/login'
import logoutRouter from '../src/v1/user/routes/auth/logout'
import resetRouter from '../src/v1/user/routes/auth/resetPassword'
import myProfileRouter from '../src/v1/user/routes/profile/myProfile'
import DoctorRouter from '../src/v2/doctor/routes/doctorRoutes'
import kickCountRoutes from '../src/v2/doctor/routes/kickCountRoute'
import contractionRoutes from '../src/v2/doctor/routes/contractionRoutes'
import sharedVitalsRoutes from '../src/v2/doctor/routes/vitalRoutes'
import AdminReferenceRouter from '../src/v2/admin/routes/adminReferenceRoutes'
import AdminDoctorRouter from '../src/v2/admin/routes/adminDoctorRoutes'
import medicationRoutes from '../src/v2/doctor/routes/medicationRoutes'
import doctorAppointmentRouter from '../src/v2/doctor/routes/appointment/appointmentRoutes'

dotenv.config({ path: './tests/.env.test' })

const app = express()
app.use(express.json())


app.use('/api', sampleRouter)
app.use('/api', adminCategoryRouter)
app.use('/api', adminTopicRoutes)
app.use('/api', topicRouter)
app.use('/api', adminInsightRoutes)
app.use('/api', insightRouter)
app.use("/api", weightRouter)
app.use('/api', bpRouter)
app.use('/api', sugarRouter)
app.use('/api', ctRouter)
app.use('/api', statRouter)
app.use('/api', AdminRouter)
app.use('/api', adminQuizRouter)
app.use('/api', adminQuestionRouter)
app.use('/api', dangerRouter)
app.use('/api', journalRouter)
app.use('/api', categoryRouter)
app.use('/api', appointmentRouter)
app.use('/api', medicationRouter)
app.use('/api', kickCounterRouter)
app.use('/api', questionRouter)
app.use('/api', quizRouter)
app.use('/api', chatRouter)
app.use('/api', activeUserRouter)
app.use('/api', signUpRouter)
app.use('/api', loginRouter)
app.use('/api', logoutRouter)
app.use('/api', resetRouter)
app.use('/api', myProfileRouter)
app.use('/api', DoctorRouter)
app.use('/api', kickCountRoutes)
app.use('/api', contractionRoutes)
app.use('/api', sharedVitalsRoutes)
app.use('/api', AdminReferenceRouter)
app.use('/api', AdminDoctorRouter)
app.use ('/api', medicationRoutes)
app.use('/api', doctorAppointmentRouter)

// Mock all middleware and dependencies
jest.mock('../src/middlewares/user/authorization')
jest.mock('../src/middlewares/dashboard/authorization')
jest.mock('../src/middlewares/doctor/authorization')
jest.mock('../src/helpers/createContentAction')
jest.mock('../src/v1/admin/repository/adminCategoryRepo')
jest.mock('../src/v1/admin/repository/adminTopicRepo')
jest.mock('../src/v1/user/repository/userTopicRepo')
jest.mock('../src/v1/admin/repository/adminInsightsRepo')
jest.mock('../src/v1/user/repository/insightRepo')
jest.mock('../src/helpers/createContentAction')
jest.mock('../src/v1/admin/repository/adminContentActionRepo')
jest.mock('../src/v1/user/repository/userInsightRepo')
jest.mock('../src/v1/user/repository/userRepo')
jest.mock('../src/v1/user/repository/weightRepo')
jest.mock('../src/v1/user/repository/toolUsersRepo')
jest.mock('../src/v1/user/repository/bloodPreasureRepo')
jest.mock('../src/v1/user/repository/sugarRepo')
jest.mock('../src/v1/user/repository/contractionTimerRepo')
jest.mock('../src/v1/user/repository/toolUsersRepo')
jest.mock('../src/v1/admin/repository/adminStatRepo')
jest.mock('../src/v1/admin/repository/adminActiveUsersRepo')
jest.mock('../src/v1/admin/repository/adminTelegramActiveUsersRepo')
jest.mock('../src/v1/user/repository/userAdminRepo')
jest.mock('../src/v1/admin/repository/adminQuizCategoryRepo')
jest.mock('../src/v1/admin/repository/adminQuestionRepo')
jest.mock('../src/v1/user/repository/categoryRepo')
jest.mock('../src/v1/user/repository/sampleRepo')
jest.mock('../src/v1/user/repository/topicRepo')
jest.mock('../src/v1/user/repository/appointmentRepository')
jest.mock('../src/v1/user/repository/medicationRepo')
jest.mock('../src/v1/user/repository/kickcountRepo')
jest.mock('../src/v1/user/repository/toolUsersRepo')
jest.mock('../src/v1/user/repository/dangerRepo')
jest.mock('../src/v1/user/repository/journalRepo')
jest.mock('../src/v1/admin/repository/adminCategoryRepo')
jest.mock('../src/v1/user/repository/quizCategoryRepo')
jest.mock('../src/helpers/otp')
jest.mock('../src/auth/authUtils')
jest.mock ('../src/v1/user/repository/otpRepo')
jest.mock('../src/v1/user/repository/keystoreRepo')
jest.mock('../src/v1/admin/repository/adminTelegramActiveUsersRepo')
jest.mock('../src/v1/user/repository/keystoreRepo')
jest.mock('../src/v1/user/repository/resetRepo')
jest.mock('../src/v2/doctor/repositories/otpRepo.ts')
jest.mock('../src/v2/doctor/repositories/doctorAuthRepo')
jest.mock('../src/v2/doctor/repositories/kickCounterRepo')
jest.mock('../src/v2/doctor/repositories/contractionRepo')
jest.mock('../src/v2/doctor/repositories/doctorPatientRepo')
jest.mock('../src/v2/doctor/repositories/vitalsRepo')
jest.mock('../src/v2/doctor/repositories/referenceRepo')
jest.mock('../src/v2/admin/repositories/adminReferenceRepo')
jest.mock('../src/v2/admin/repositories/adminDoctorRepo')
jest.mock('../src/v2/doctor/repositories/dueDateRepo')
jest.mock('../src/v2/doctor/repositories/medicationRepo')
jest.mock('../src/v2/doctor/repositories/appointmentRepository')
jest.mock('../src/v1/user/model/appointmentModel')


export default app
