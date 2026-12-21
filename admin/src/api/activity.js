import request from '../utils/request'

export function activityPage(params) {
  return request.get('/admin/activity/page', { params })
}

export function activityDetail(id) {
  return request.get(`/admin/activity/${id}`)
}

export function activitySave(data) {
  return request.post('/admin/activity', data)
}

export function activityUpdate(data) {
  return request.put('/admin/activity', data)
}

export function activityDelete(id) {
  return request.delete(`/admin/activity/${id}`)
}
