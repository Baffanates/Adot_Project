import Topic, { TopicModel } from "../../admin/model/topicModel"

async function findTopicsWithRecentInsights(): Promise<Topic[]> {
    const topics = await TopicModel.aggregate([
      {
        $lookup: {
          from: 'insights',
          localField: '_id',
          foreignField: 'topic',
          as: 'insights',
        },
      },
      {
        $unwind: '$insights',
      },
      {
        $sort: { 'insights.createdAt': -1 }, 
      },
      {
        $project: {
          title: 1,
          thumbnailImage: 1,
          description: 1,
          category: 1,
          createdAt: 1,
          updatedAt: 1,
          'insights._id': 1,
          'insights.title': 1,
          'insights.content': 1,
          'insights.topic': 1,
          'insights.stage': 1,
          'insights.reference': 1,
          'insights.reviewer': 1,
          'insights.rank': 1,
          'insights.language': 1,
          'insights.status': 1,
          'insights.createdAt': 1,
          'insights.updatedAt': 1,
        },
      },
      {
        $group: {
          _id: '$_id',
          title: { $first: '$title' },
          thumbnailImage: { $first: '$thumbnailImage' },
          description: { $first: '$description' },
          category: { $first: '$category' },
          createdAt: { $first: '$createdAt' },
          updatedAt: { $first: '$updatedAt' },
          insights: { $push: '$insights' },
        },
      },
      {
        $sort: { 'insights.createdAt': -1 }, 
      },
    ])
  
    return topics
  }
  export default {
    findTopicsWithRecentInsights
  }