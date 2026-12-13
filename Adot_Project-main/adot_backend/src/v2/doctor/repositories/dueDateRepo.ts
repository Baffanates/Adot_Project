const calculateDueDateFromLastPeriod = (lastPeriodDate: Date): Date => {
    const dueDate = new Date(lastPeriodDate)
    dueDate.setDate(dueDate.getDate() + 280)
    return dueDate
}

const calculateDueDateFromConceptionDate = (conceptionDate: Date): Date => {
    const dueDate = new Date(conceptionDate)
    dueDate.setDate(dueDate.getDate() + 266)
    return dueDate
}

const calculateDueDateFromUltrasound = (ultrasoundDate: Date, gestationalAge: number): Date => {
    const currentDate = new Date()
    const diffInDays = Math.floor((currentDate.getTime() - ultrasoundDate.getTime()) / (1000 * 60 * 60 * 24))
    const currentGestationalAge = (gestationalAge *7) + diffInDays

    const remainingDays = 280 - currentGestationalAge

    const dueDate = new Date(currentDate)
    dueDate.setDate(currentDate.getDate() + remainingDays)
    return dueDate
}

export default {
    calculateDueDateFromConceptionDate,
    calculateDueDateFromLastPeriod,
    calculateDueDateFromUltrasound
}