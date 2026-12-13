import User, { UserModel } from '../v1/user/model/userModel'
import { FunFactModel } from '../v1/admin/model/funfactModel'
import { ScheduledNotificationModel } from '../v1/user/model/scheduledNotificationModel'

export async function scheduleFunFactNotifications(): Promise<void> {
  try {
    const users = await UserModel.find({})  
    
    const groupedUsers: { [pregnancyDay: number]: User[] } = {}
    
    for (const user of users) {
      const lastMenstrualCycle = user.lastManstrialCycle as Date
      if (lastMenstrualCycle) {
        const pregnancyDay = calculatePregnancyDay(lastMenstrualCycle)
        if (!groupedUsers[pregnancyDay]) {
          groupedUsers[pregnancyDay] = []
        }
        groupedUsers[pregnancyDay].push(user)
      }
    }
 
    for (const [pregnancyDay, usersInGroup] of Object.entries(groupedUsers)) {
        const parsedPregnancyDay = parseInt(pregnancyDay)
        const scheduledTime = new Date(new Date().getTime() + 10 * 60 * 1000)  
        const funFacts = await FunFactModel.find({}) 
        
        const relevantFunFacts = funFacts.filter((funFact) => funFact.day === parsedPregnancyDay)
  
        for (const user of usersInGroup) {
          for (const funFact of relevantFunFacts) {
            const amharicTitle = funFact.text && funFact.text['am'] ? funFact.text['am'] : 'Default Title'
            const amharicCategory = funFact.category && funFact.category['am'] ? funFact.category['am'] : 'Default Category'

            const notification = {
              userId: user._id,
              deviceToken: user.deviceToken? user.deviceToken:"None",
              title: `Fun Fact for Pregnancy Day ${parsedPregnancyDay}`,
              description: amharicTitle,
              scheduledTime,
              sent: false,
              type: 'bulk',
              pregnancyDay: parsedPregnancyDay,
              category: amharicCategory,
              
            }
            await ScheduledNotificationModel.create(notification)
          }
        }
    }


  } catch (error) {
    // eslint-disable-next-line no-console
    console.error('Error scheduling fun fact notifications:', error)
    throw error
  }
}

function calculatePregnancyDay(lastMenstrualCycle: Date): number {
  const currentDate = new Date()
  const gestationPeriod = 280  
  const millisecondsPerDay = 24 * 60 * 60 * 1000

  const daysSinceLastMenstrualCycle =
    (currentDate.getTime() - lastMenstrualCycle.getTime()) / millisecondsPerDay

  const pregnancyDay = Math.round(gestationPeriod - daysSinceLastMenstrualCycle)
 

  return Math.max(1, Math.min(gestationPeriod, pregnancyDay))
}
