import { UserLoggingModel } from "../model/loggingModel"
import { CategoryModel } from "../model/categoryModel"
import { InsightModel } from "../model/insightModel"
import { TopicModel } from "../model/topicModel"
import { UserModel } from "../../user/model/userModel"


async function findStatCount():Promise<any> {
    const usersCount = await UserModel.find({isVerified:true}).countDocuments()
    const totalInsightCount = await InsightModel.find().countDocuments()
    const archivedInsightCount = await InsightModel.find({archived:true}).countDocuments()
    const totalTopicCount = await TopicModel.find().countDocuments()
    const archivedTopicCount = await TopicModel.find({archived:true}).countDocuments()
    const totalCategoryCount = await CategoryModel.find().countDocuments()
    const archivedCategoryCount = await CategoryModel.find({archived:true}).countDocuments()
    return {usersCount:usersCount, 
            totalInsightCount:totalInsightCount,
            archivedInsightCount:archivedInsightCount, 
            totalTopicCount:totalTopicCount,
            archivedTopicCount:archivedTopicCount,
            totalCategoryCount:totalCategoryCount,
            archivedCategoryCount:archivedCategoryCount}   
}

async function getPopularFeaturesWithinRange(startDate: Date, endDate: Date): Promise<any[]> {
    const dateFilter: any = {}
  
    if (startDate && endDate) {
        dateFilter.createdAt = { $gte: new Date(startDate), $lte: new Date(endDate) }
    }

    const totalUsersCount = await UserModel.find().countDocuments()

    const popularFeaturesPipeline: any[] = [
        { $match: dateFilter },
        {
            $group: {
                _id: '$featureName',
                uniqueUsers: { $addToSet: '$userId' },
            },
        },
        {
            $project: {
                _id: 0,
                featureName: '$_id',
                numberOfUniqueUsers: { $size: '$uniqueUsers' },
                popularity: {
                    $multiply: [
                        { $divide: [{ $size: '$uniqueUsers' }, totalUsersCount] },
                        100,
                    ],
                },
            },
        },
    ]

    const featureNames = [
        'Kick Counter', 'Contraction Timer', 'Journal', 'Chat', 'Blood Pressure',
        'Blood Sugar', 'Weight', 'Quiz', 'Did you know', 'Feedback', 'Insight',
        'Appointment', 'Medication', 'Profile'
    ]



    const popularFeatures = await UserLoggingModel.aggregate(popularFeaturesPipeline)

    const mergedFeatures = featureNames.map(featureName => {
        const found = popularFeatures.find(f => f.featureName === featureName)
        if (found) {
            return found
        } else {
            return { featureName, numberOfUniqueUsers: 0, popularity: 0 }
        }
    })

    return mergedFeatures.sort((a, b) =>  b.popularity - a.popularity)
}

export default {
    findStatCount,
    getPopularFeaturesWithinRange
}