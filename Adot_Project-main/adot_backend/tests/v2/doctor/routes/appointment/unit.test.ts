import request from 'supertest'
import mongoose, { Types } from 'mongoose'
import app from '../../../../setup' 
import { isAuthorizedDoctor } from '../../../../../src/middlewares/doctor/authorization'
import doctorPatientRepo from '../../../../../src/v2/doctor/repositories/doctorPatientRepo'
import appointmentRepository from '../../../../../src/v2/doctor/repositories/appointmentRepository'
import moment from 'moment'
import { AppointmentModel } from '../../../../../src/v1/user/model/appointmentModel'

const doctorId = new Types.ObjectId()
const appointmentId = new mongoose.Types.ObjectId()
jest.mock('../../../../../src/middlewares/doctor/authorization', () => ({
  isAuthorizedDoctor: jest.fn()
}))

jest.mock('../../../../../src/v2/doctor/repositories/doctorPatientRepo', () => ({
  isAllowed: jest.fn()
}))

describe('Appointment routes', () => {
  beforeEach(() => {
    jest.clearAllMocks()
    ;(isAuthorizedDoctor as jest.Mock).mockImplementation((req, res, next) => {
      req.user = { _id: doctorId }
      next()
    })
  })

  it('should fail to create an appointment because of not allowed doctor', async () => {
   
    const response = await request(app)
      .post('/api/v2/appointment/create')
      .send({
        title: 'Test Appointment',
        description: 'Test Description',
        date: '2024-07-01',
        time: '10:00am',
        endTime: '2024-07-01T11:00:00Z',
        userId: new mongoose.Types.ObjectId().toString(),
        frequency: 'Every week',
        appointmentType: 'Checkup',
        appointmentLocation: 'Office',
        reminder: '1 day before',
        checklist: [{ description: 'Bring medical reports', completed: false }]
      })
      

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('You do not have access to create appointment for this user')
  })
  it('should fail to create an appointment because of no doctor patient relationship', async () => {
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValue(true)
    const response = await request(app)
      .post('/api/v2/appointment/create')
      .send({
        title: 'Test Appointment',
        description: 'Test Description',
        date: '2024-07-01',
        time: '10:00am',
        endTime: '2024-07-01T11:00:00Z',
        userId: new mongoose.Types.ObjectId().toString(),
        frequency: 'Every week',
        appointmentType: 'Checkup',
        appointmentLocation: 'Office',
        reminder: '1 day before',
        checklist: [{ description: 'Bring medical reports', completed: false }]
      })
      

    expect(response.status).toBe(404)
    expect(response.body.message).toBe('Patient is not listed for current doctor')
  })

  it('should create an appointment successfully', async () => {
    (doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValue(true);
    (doctorPatientRepo.getdoctorPatientInfo as jest.Mock).mockResolvedValue({
        doctorId,
        patientId: new mongoose.Types.ObjectId(), 
    })
    const response = await request(app)
      .post('/api/v2/appointment/create')
      .send({
        title: 'Test Appointment',
        description: 'Test Description',
        date: '2024-07-01',
        time: '10:00am',
        endTime: '2024-07-01T11:00:00Z',
        userId: new mongoose.Types.ObjectId().toString(),
        frequency: 'Every week',
        appointmentType: 'Checkup',
        appointmentLocation: 'Office',
        reminder: '1 day before',
        checklist: [{ description: 'Bring medical reports', completed: false }]
      })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Appointment created successfully')
  })

  it('should return error if endTime is not provided', async () => {
    const userId = new mongoose.Types.ObjectId().toString()

    ;(doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValue(true)

    ;(doctorPatientRepo.getdoctorPatientInfo as jest.Mock).mockResolvedValue({
        doctor: doctorId,
        patient: userId,
        requestStatus: true
    })

    const response = await request(app)
        .post('/api/v2/appointment/create')
        .send({
            title: 'Test Appointment',
            description: 'Test Description',
            date: '2024-07-01',
            time: '10:00am',
            userId,
            frequency: 'Every week',
            appointmentType: 'Checkup',
            appointmentLocation: 'Office',
            reminder: '1 day before',
            checklist: [{ description: 'Bring medical reports', completed: false }]
        })

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('End time is required')
})
it('should return error if patient ID is not provided', async () => {
    const response = await request(app)
        .post('/api/v2/appointment/create')
        .send({
            title: 'Test Appointment',
            description: 'Test Description',
            date: '2024-07-01',
            time: '10:00am',
            endTime: '2024-07-01T11:00:00Z',
            frequency: 'Every week',
            appointmentType: 'Checkup',
            appointmentLocation: 'Office',
            reminder: '1 day before',
            checklist: [{ description: 'Bring medical reports', completed: false }]
        })

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('Patient ID is required')
})

it('should return error if endTime is before date', async () => {
    const userId = new mongoose.Types.ObjectId().toString()

    ;(doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValue(true)

    ;(doctorPatientRepo.getdoctorPatientInfo as jest.Mock).mockResolvedValue({
        doctor: doctorId,
        patient: userId,
        requestStatus: true
    })

    const response = await request(app)
        .post('/api/v2/appointment/create')
        .send({
            title: 'Test Appointment',
            description: 'Test Description',
            date: '2024-07-01',
            time: '10:00am',
            endTime: '2024-06-30T11:00:00Z',
            userId,
            frequency: 'Every week',
            appointmentType: 'Checkup',
            appointmentLocation: 'Office',
            reminder: '1 day before',
            checklist: [{ description: 'Bring medical reports', completed: false }]
        })

    expect(response.status).toBe(400)
    expect(response.body.message).toBe('End date should be greater than or equal to start date.')
})

it('should get all appointments successfully', async () => {
    const userId = new mongoose.Types.ObjectId().toString()

    ;(appointmentRepository.findAll as jest.Mock).mockResolvedValue([
        {
            _id: appointmentId,
            userId,
            title: 'Appointment 1',
            description: 'Description 1',
            date: '2024-07-01',
            time: '10:00am',
            reminder: '1 day before',
            frequency: 'Every week',
            notificationScheduled: true,
            checklist: [{ description: 'Checklist 1', completed: false }],
            formattedTime: '2024-07-01 10:00 AM',
            recurrings: []
        }
    ])

    ;(doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValue(true)

    const response = await request(app)
        .get('/api/v2/appointments')
        .query({
            userId,
            filter: 'all',
            pageNumber: '1',
            limit: '10'
        })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Appointments found')
    expect(response.body.data).toHaveLength(1)
    expect(response.body.data[0].title).toBe('Appointment 1')
})

it('should return filtered appointments successfully', async () => {
    const userId = new mongoose.Types.ObjectId().toString()

    ;(appointmentRepository.findAll as jest.Mock).mockResolvedValue([
        {
            _id: appointmentId,
            userId,
            title: 'Upcoming Appointment',
            description: 'Description 2',
            date: '2024-08-01',
            time: '10:00am',
            reminder: '1 day before',
            frequency: 'Every week',
            notificationScheduled: true,
            checklist: [{ description: 'Checklist 2', completed: false }],
            formattedTime: '2024-08-01 10:00 AM',
            recurrings: []
        }
    ])

    ;(doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValue(true)

    const response = await request(app)
        .get('/api/v2/appointments')
        .query({
            userId,
            filter: 'upcoming',
            pageNumber: '1',
            limit: '10'
        })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Appointments found')
    expect(response.body.data).toHaveLength(1)
    expect(response.body.data[0].title).toBe('Upcoming Appointment')
})

it('should return paginated appointments', async () => {
    const userId = new mongoose.Types.ObjectId().toString()

    ;(appointmentRepository.findAll as jest.Mock).mockResolvedValue([
        {
            _id: appointmentId,
            userId,
            title: 'Appointment 1',
            description: 'Description 1',
            date: '2024-07-01',
            time: '10:00am',
            reminder: '1 day before',
            frequency: 'Every week',
            notificationScheduled: true,
            checklist: [{ description: 'Checklist 1', completed: false }],
            formattedTime: '2024-07-01 10:00 AM',
            recurrings: []
        },
        {
            _id: new mongoose.Types.ObjectId(),
            userId,
            title: 'Appointment 2',
            description: 'Description 2',
            date: '2024-07-02',
            time: '11:00am',
            reminder: '2 days before',
            frequency: 'Every week',
            notificationScheduled: true,
            checklist: [{ description: 'Checklist 2', completed: false }],
            formattedTime: '2024-07-02 11:00 AM',
            recurrings: []
        }
    ])

    ;(doctorPatientRepo.isAllowed as jest.Mock).mockResolvedValue(true)

    const response = await request(app)
        .get('/api/v2/appointments')
        .query({
            userId,
            filter: 'all',
            pageNumber: '1',
            limit: '1'
        })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Appointments found')
    expect(response.body.data).toHaveLength(1)
})

const mockAppointment = {
    _id: appointmentId,
    title: 'Initial Title',
    description: 'Initial Description',
    date: new Date(),
    time: new Date(),
    appointmentType: 'General',
    appointmentLocation: 'Clinic',
    frequency: 'None',
    reminder: 'None',
    checklist: [],
    createdBy: new mongoose.Types.ObjectId(),
    userId: new mongoose.Types.ObjectId(),
}

jest.mock('../../../../../src/v2/doctor/repositories/appointmentRepository', () => ({
    findById: jest.fn(),
    update: jest.fn(),
}))
it('should update the appointment successfully', async () => {
    const newDate = moment().add(1, 'day').toDate()
    const updatedChecklist = [
        { _id: new mongoose.Types.ObjectId(), description: 'Updated Checklist Item', completed: false },
    ];

    (appointmentRepository.findById as jest.Mock).mockResolvedValue(mockAppointment);
    (appointmentRepository.update as jest.Mock).mockImplementation((id, updatedAppointment) =>
        Promise.resolve({ ...mockAppointment, ...updatedAppointment }),
    )

    const response = await request(app)
        .put(`/api/v2/appointment/${appointmentId}`)
        .send({
            title: 'Updated Title',
            description: 'Updated Description',
            date: newDate,
            appointmentType: 'Follow-up',
            appointmentLocation: 'Home',
            frequency: 'Every week',
            reminder: '1 hour before',
            checklist: updatedChecklist,
        })

    expect(response.status).toBe(200)
    expect(response.body.message).toBe('Appointment updated successfully')
    expect(response.body.data.title).toBe('Updated Title')
    expect(response.body.data.description).toBe('Updated Description')
    expect(response.body.data.date).toBe(newDate.toISOString())
    expect(response.body.data.appointmentType).toBe('Follow-up')
    expect(response.body.data.appointmentLocation).toBe('Home')

    expect(appointmentRepository.findById).toHaveBeenCalledWith(appointmentId)
    expect(appointmentRepository.update).toHaveBeenCalledWith(
        appointmentId,
        expect.objectContaining({
            title: 'Updated Title',
            description: 'Updated Description',
            // Adjust other properties as necessary
            appointmentType: 'Follow-up',
            appointmentLocation: 'Home',
            checklist: updatedChecklist.map(item => ({
                _id: item._id.toString(),
                description: item.description,
                completed: item.completed,
            })),
        }),
    )
})
it('should return 404 if appointment not found', async () => {
    const fakeId = new mongoose.Types.ObjectId();
    (appointmentRepository.findById as jest.Mock).mockResolvedValue(null) 

    const response = await request(app)
        .put(`/api/v2/appointment/${fakeId}`)
        .send({
            title: 'Updated Title',
            description: 'Updated Description',
            date: moment().add(1, 'day').toDate(),
            appointmentType: 'Follow-up',
            appointmentLocation: 'Home',
            frequency: 'Every week',
            reminder: '1 hour before',
            checklist: [{ _id: new mongoose.Types.ObjectId(), description: 'Updated Checklist Item', completed: false }]
        })

    expect(response.status).toBe(404)
    expect(response.body.message).toBe('Appointment not found')
})

it('should return 500 if appointment ID is invalid', async () => {
    const invalidId = 'invalid_id'

    const response = await request(app)
        .put(`/api/v2/appointment/${invalidId}`)
        .send({
            title: 'Updated Title',
            description: 'Updated Description',
            date: moment().add(1, 'day').toDate(),
            appointmentType: 'Follow-up',
            appointmentLocation: 'Home',
            frequency: 'Every week',
            reminder: '1 hour before',
            checklist: [{ _id: new mongoose.Types.ObjectId(), description: 'Updated Checklist Item', completed: false }]
        })

    expect(response.status).toBe(500)
})
it('should delete an appointment successfully', async () => {
    const mockAppointment = {
      _id: appointmentId,
      title: 'Test Appointment',
      description: 'Test Description',
      date: new Date(),
      time: new Date(),
      appointmentType: 'Checkup',
      appointmentLocation: 'Office',
      frequency: 'Every week',
      reminder: '1 day before',
      checklist: [{ description: 'Bring medical reports', completed: false }],
      userId: new Types.ObjectId(),
      createdBy: new Types.ObjectId(),
    };

    (appointmentRepository.findById as jest.Mock).mockResolvedValue(mockAppointment);

    (appointmentRepository.update as jest.Mock).mockResolvedValue(mockAppointment)

    const response = await request(app)
      .delete(`/api/v2/appointment/${appointmentId}`)
      .expect(200)

    expect(response.body.message).toBe('Appointment deleted successfully')
    expect(appointmentRepository.findById).toHaveBeenCalledWith(appointmentId)
    expect(appointmentRepository.update).toHaveBeenCalledWith(
      appointmentId,
      expect.objectContaining({ endTime: expect.any(Date), recurrings: expect.any(Array) })
    )
  })
  it('should return 404 if appointment not found', async () => {
    const nonExistentId = new Types.ObjectId();

    (appointmentRepository.findById as jest.Mock).mockResolvedValue(null)

    const response = await request(app)
      .delete(`/api/v2/appointment/${nonExistentId}`)
      .expect(404)

    expect(response.body.message).toBe('appointment not found')
    expect(appointmentRepository.findById).toHaveBeenCalledWith(nonExistentId)
    expect(appointmentRepository.update).not.toHaveBeenCalled()
  })
  it('should handle errors gracefully', async () => {
    const mockError = new Error('Internal server error')
    const appointmentIdWithError = new Types.ObjectId();

    (appointmentRepository.findById as jest.Mock).mockRejectedValue(mockError)

    const response = await request(app)
      .delete(`/api/v2/appointment/${appointmentIdWithError}`)
      .expect(500)

    expect(response.body.message).toBe('Internal server error')
    expect(appointmentRepository.findById).toHaveBeenCalledWith(appointmentIdWithError)
    expect(appointmentRepository.update).not.toHaveBeenCalled()
  })

  it('should get next upcoming appointment successfully', async () => {
    const nextAppointment = {
      _id: new mongoose.Types.ObjectId(),
      title: 'Next Appointment',
      description: 'Upcoming appointment description',
      date: new Date('2024-07-05'),
      time: new Date('2024-07-05T10:00:00Z'),
      reminder: '1 day before',
      frequency: 'Every week',
      formattedTime: '2024-07-05 10:00 AM',
    };

    (appointmentRepository.findNextUpcomingAppointment as jest.Mock).mockResolvedValue(nextAppointment)

    const response = await request(app)
      .get('/api/v2/appointments/upcoming')
      .expect(200)

    expect(response.body.message).toBe('Next upcoming appointment found')
    expect(response.body.data.title).toBe('Next Appointment')
    expect(response.body.data.description).toBe('Upcoming appointment description')
    
    expect(appointmentRepository.findNextUpcomingAppointment).toHaveBeenCalledWith(doctorId)
  })

  it('should handle case where no upcoming appointments are found', async () => {
    (appointmentRepository.findNextUpcomingAppointment as jest.Mock).mockResolvedValue(null)

    const response = await request(app)
      .get('/api/v2/appointments/upcoming')
      .expect(400)

    expect(response.body.message).toBe('No upcoming appointments found')

    expect(appointmentRepository.findNextUpcomingAppointment).toHaveBeenCalledWith(doctorId)
  })

  it('should handle errors gracefully', async () => {
    const mockError = new Error('Internal server error');

    (appointmentRepository.findNextUpcomingAppointment as jest.Mock).mockRejectedValue(mockError)

    const response = await request(app)
      .get('/api/v2/appointments/upcoming')
      .expect(500)

    expect(response.body.message).toBe('Internal server error')
  })

  it('should return appointments for authorized doctor', async () => {
    const mockAppointments = [
      { _id: '1', userId: 'user1', title: 'Appointment 1', date: new Date() },
      { _id: '2', userId: 'user2', title: 'Appointment 2', date: new Date() },
    ]
    jest.spyOn(appointmentRepository, 'findAllForDoctor').mockResolvedValue(mockAppointments)

    const res = await request(app)
      .get('/api/v2/appointments/next30days')

      expect(res.status).toBe(200) 
    })

    it('should return appointments for future dates within next 30 days', async () => {
        const futureDate = new Date()
        futureDate.setDate(futureDate.getDate() + 15) 
        const mockAppointments = [
          { _id: '1', userId: 'user1', title: 'Appointment 1', date: futureDate },
          { _id: '2', userId: 'user2', title: 'Appointment 2', date: futureDate },
        ]
        jest.spyOn(appointmentRepository, 'findAllForDoctor').mockResolvedValue(mockAppointments)
      
        const res = await request(app)
          .get('/api/v2/appointments/next30days')
      
        expect(res.status).toBe(200)
      })
      jest.mock('../../../../../src/v1/user/model/appointmentModel', () => {
        const mockAppointmentModel = {
            find: jest.fn(),
            populate: jest.fn(),
        }
    
        return {
            Appointment: {
                find: mockAppointmentModel.find,
                populate: mockAppointmentModel.populate,
            },
            AppointmentModel: mockAppointmentModel, 
        }
    })
    
        it('should return all appointments for an authorized doctor', async () => {
            const mockAppointments = [
                {
                    _id: appointmentId,
                    userId:new Types.ObjectId(),
                    title: 'Appointment 1',
                    description: 'Test Description 1',
                    date: new Date(),
                    formattedTime: '2024-07-03 4:36 PM', 
                },
                {
                    _id: new Types.ObjectId(),
                    userId: new Types.ObjectId(),
                    title: 'Appointment 2',
                    description: 'Test Description 2',
                    date: new Date(),
                    formattedTime: '2024-07-03 4:36 PM', 
                },
            ];
            (appointmentRepository.findAll as jest.Mock).mockResolvedValue(mockAppointments);
            (AppointmentModel.find as jest.Mock).mockResolvedValue(mockAppointments) 
            const res = await request(app)
                .get('/api/v2/appointments/all')
    
            expect(res.status).toBe(200)
            expect(res.body.message).toBe('Appointments found')
            expect(res.body.data.formattedAppointments).toHaveLength(2) 
            expect(res.body.data.formattedAppointments[0].title).toBe('Appointment 1')
            expect(res.body.data.formattedAppointments[1].title).toBe('Appointment 2')
        })
     
    })