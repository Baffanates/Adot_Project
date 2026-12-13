import Logger from './core/logger'
import {connect} from './helpers/setupDb'
import { environment } from './config'
import {server} from "./v2/utils/socket"

const port = process.env.PORT_ADOT || 3000

export const start = async () => {
  try {
    await connect()
    server.listen(port, () => {
      Logger.info(`server running on port : ${port} and ${environment} environment`)
    }).on('error', (e) => Logger.error(e))

  } catch (e:any) {
    // eslint-disable-next-line no-console
    console.error(e.message)
  }
}

start()