    import { Server } from "socket.io"
    import http from "http"
    import app from "../../app"

    const server = http.createServer(app)
    const io = new Server(server, {
        cors: {
            origin: "*",
            methods: ["GET", "POST"],
        },
    })

    interface UserSocketMap {
        [key: string]: string[];
    }
    const userSocketMap: UserSocketMap = {}

    export const getReceiverSocketId = (receiverId: string): string[] | undefined => {
        return userSocketMap[receiverId]
    }

const emitOnlineUsers = () => {
    const onlineUsers = Object.keys(userSocketMap)
    for (const userId of onlineUsers) {
        for (const socketId of userSocketMap[userId]) {
            io.to(socketId).emit("getOnlineUsers", onlineUsers)
        }
    }
}


    io.on("connection", (socket) => {
        console.log("a user connected", socket.id)
        let userId: string
        socket.on("fetch_user", (data) => {
            userId = data.userId
            console.log(userId)
            if (userId) {
                if (!userSocketMap[userId]) {
                    userSocketMap[userId] = []
                }
                userSocketMap[userId].push(socket.id)
                emitOnlineUsers()
            }
        })

        
        socket.on("disconnect", () => {
            console.log("user disconnected", socket.id, userId)
            if(userId){
                const socketIds = userSocketMap[userId]
                if(socketIds){
                    const index = socketIds.indexOf(socket.id)
                    if(index !== -1){
                        socketIds.splice(index, 1)
                    }
                    if(socketIds.length === 0){
                        delete userSocketMap[userId]
                    }
                    emitOnlineUsers()
                }
            }
        })
    })

    export { io, server }
