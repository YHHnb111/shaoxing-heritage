import request from '../utils/request'

export function commentList(productId) {
  return request.get(`/portal/comment/list/${productId}`)
}

export function commentAdd(data) {
  return request.post('/app/comment', data)
}
