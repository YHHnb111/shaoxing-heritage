import request from '../utils/request'

// 创建新会话
export function createSession() {
  return request.post('/app/ai/session')
}

// 我的会话列表
export function sessionList() {
  return request.get('/app/ai/session/list')
}

// 某会话的消息列表
export function messageList(sessionId) {
  return request.get(`/app/ai/message/${sessionId}`)
}

// 发送消息并获取 AI 回复
export function sendChat(data) {
  return request.post('/app/ai/chat', data)
}

// 删除会话
export function deleteSession(id) {
  return request.delete(`/app/ai/session/${id}`)
}
