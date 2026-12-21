import request from '../utils/request'

export function productPage(params) {
  return request.get('/admin/product/page', { params })
}

export function productDetail(id) {
  return request.get(`/admin/product/${id}`)
}

export function productSave(data) {
  return request.post('/admin/product', data)
}

export function productUpdate(data) {
  return request.put('/admin/product', data)
}

export function productDelete(id) {
  return request.delete(`/admin/product/${id}`)
}
