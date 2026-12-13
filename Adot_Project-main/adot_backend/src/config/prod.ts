export const config = {
    secrets: {
      jwt: 'adot-pregnancy-tracker-prod'
    },
    dbUrl:
      process.env.MONGO_URL_PROD ||
      'mongodb://localhost:27017/adot-prod'
  }