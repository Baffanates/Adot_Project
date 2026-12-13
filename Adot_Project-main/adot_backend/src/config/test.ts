export const config = {
    secrets: {
      jwt: 'adot-pregnancy-tarcker-test'
    },
    dbUrl:
      process.env.MONGO_URL_TEST ||
      'mongodb://localhost:27017/adot-test'
  }