import request from '../utils/request'

export function consultationPage(params) {
  return request.get('/admin/consultation/page', { params })
}

export function consultationReply(data) {
  return request.put('/admin/consultation/reply', data)
}
