import { get, post, del } from '../utils/request'

// 创建新会话
export const createSession = () => post('/app/ai/session')

// 我的会话列表
export const sessionList = () => get('/app/ai/session/list')

// 某会话的消息列表
export const messageList = (sessionId) => get(`/app/ai/message/${sessionId}`)

// 发送消息并获取 AI 回复
export const sendChat = (data) => post('/app/ai/chat', data)

// 删除会话
export const deleteSession = (id) => del(`/app/ai/session/${id}`)
