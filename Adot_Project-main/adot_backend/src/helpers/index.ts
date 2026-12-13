
// this functions are for stat analysis
function calculatePercentageGrowth(newCount: number, previousCount:number): number {
    if(previousCount === 0){
      if (newCount === 0) return 0
      return 100
    }
     return parseFloat((((newCount - previousCount) / previousCount) * 100).toFixed(2))
  }
  
  function generateDateRange(startDate: Date, endDate: Date): string[] {
    const dateRange: string[] = []
    const currentDate = new Date(startDate)
  
    while (currentDate <= endDate) {
      dateRange.push(currentDate.toISOString().split('T')[0])
      currentDate.setDate(currentDate.getDate() + 1)
    }
  
    return dateRange
  }
  function mergeDateRangeWithActualStats(dateRange: string[], actualStats: any[]): any[] {
    const mergedStats: any[] = []
  
    dateRange.forEach((date) => {
      const actualStat = actualStats.find((stat) => stat._id === date) || { _id:date, count: 0 }
      mergedStats.push(actualStat)
    })
  
    return mergedStats
  }
function calculateAge(dateOfBirth: Date): number {
  const today = new Date()
  const birthDate = new Date(dateOfBirth)
  let age = today.getFullYear() - birthDate.getFullYear()
  const monthDiff = today.getMonth() - birthDate.getMonth()
  if (monthDiff < 0 || (monthDiff === 0 && today.getDate() < birthDate.getDate())) {
    age--
  }
  return age
}

function diffPercentage(startDate: Date, endDate: Date): { startDatePrevious: Date, endDatePrevious: Date } {
  const dateRange = endDate.getTime() - startDate.getTime()
  const endDatePrevious = new Date(startDate)
  endDatePrevious.setDate(startDate.getDate() - 1)

  const startDatePrevious = new Date(endDatePrevious)
  startDatePrevious.setTime(endDatePrevious.getTime() - dateRange)
  return {startDatePrevious, endDatePrevious}
}
   
export {
    calculatePercentageGrowth,
    generateDateRange,
    mergeDateRangeWithActualStats,
    calculateAge,
    diffPercentage
}