import { RRule } from 'rrule'

export const getRRuleFrequency = (frequency: string): [number, number] => {
    const frequencyMap: { [key: string]: [number, number] } = {
        'Every day': [RRule.DAILY, 1],
        'Every 2 days': [RRule.DAILY, 2],
        'Every week': [RRule.WEEKLY, 1],
        'Every 2 weeks': [RRule.WEEKLY, 2],
        'Every month': [RRule.MONTHLY, 1],
        'Every 3 months': [RRule.MONTHLY, 3],
        'Every 6 months': [RRule.MONTHLY, 6],
        'Every year': [RRule.YEARLY, 1],
        'Every 4 hours': [RRule.DAILY, 1],
        'Every 6 hours': [RRule.DAILY, 1], 
        'Every 8 hours': [RRule.DAILY, 1], 
        'Every 12 hours': [RRule.DAILY, 1]
    }

    return frequencyMap[frequency]
}


export const generateRecurrings = (startDate: Date, endDate: Date, Eventfreq: string) => {
    if (Eventfreq === 'None') return []
    const [frequency, interval] = getRRuleFrequency(Eventfreq)
    const rrule = new RRule({
        freq: frequency,
        dtstart: new Date(startDate),
        until: new Date(endDate),
        interval: interval,
    })
    
    return rrule.all()
}