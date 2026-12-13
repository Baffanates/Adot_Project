export const config = {
    secrets: {
      jwt: 'adot-pregnancy-tracker-dev'
    },
    dbUrl:
      process.env.MONGO_URL_DEV ||
      process.env.MONGODB_URL ||
      'mongodb://localhost:27017/adot-dev'
  }