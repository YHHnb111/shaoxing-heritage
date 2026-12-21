import request from '../utils/request'

export function categoryPage(params) {
  return request.get('/admin/category/page', { params })
}

export function categoryList() {
  return request.get('/admin/category/list')
}

export function categorySave(data) {
  return request.post('/admin/category', data)
}

export function categoryUpdate(data) {
  return request.put('/admin/category', data)
}

export function categoryDelete(id) {
  return request.delete(`/admin/category/${id}`)
}
