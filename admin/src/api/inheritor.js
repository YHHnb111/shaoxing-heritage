import request from '../utils/request'

export function inheritorPage(params) {
  return request.get('/admin/inheritor/page', { params })
}

export function inheritorList() {
  return request.get('/admin/inheritor/list')
}

export function inheritorDetail(id) {
  return request.get(`/admin/inheritor/${id}`)
}

export function inheritorSave(data) {
  return request.post('/admin/inheritor', data)
}

export function inheritorUpdate(data) {
  return request.put('/admin/inheritor', data)
}

export function inheritorDelete(id) {
  return request.delete(`/admin/inheritor/${id}`)
}
