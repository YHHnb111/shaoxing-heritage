import request from '../utils/request'

export function shopPage(params) {
  return request.get('/admin/shop/page', { params })
}

export function shopList() {
  return request.get('/admin/shop/list')
}

export function shopSave(data) {
  return request.post('/admin/shop', data)
}

export function shopUpdate(data) {
  return request.put('/admin/shop', data)
}

export function shopDelete(id) {
  return request.delete(`/admin/shop/${id}`)
}
