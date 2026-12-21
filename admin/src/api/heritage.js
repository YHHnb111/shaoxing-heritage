import request from '../utils/request'

export function heritagePage(params) {
  return request.get('/admin/heritage/page', { params })
}

export function heritageDetail(id) {
  return request.get(`/admin/heritage/${id}`)
}

export function heritageSave(data) {
  return request.post('/admin/heritage', data)
}

export function heritageUpdate(data) {
  return request.put('/admin/heritage', data)
}

export function heritageDelete(id) {
  return request.delete(`/admin/heritage/${id}`)
}
