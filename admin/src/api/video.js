import request from '../utils/request'

export function videoPage(params) {
  return request.get('/admin/video/page', { params })
}

export function videoSave(data) {
  return request.post('/admin/video', data)
}

export function videoUpdate(data) {
  return request.put('/admin/video', data)
}

export function videoDelete(id) {
  return request.delete(`/admin/video/${id}`)
}
