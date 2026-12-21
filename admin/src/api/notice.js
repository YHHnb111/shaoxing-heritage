import request from '../utils/request'

export function noticePage(params) {
  return request.get('/admin/notice/page', { params })
}

export function noticeSave(data) {
  return request.post('/admin/notice', data)
}

export function noticeUpdate(data) {
  return request.put('/admin/notice', data)
}

export function noticeDelete(id) {
  return request.delete(`/admin/notice/${id}`)
}
