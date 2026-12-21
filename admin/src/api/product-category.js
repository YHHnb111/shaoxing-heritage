import request from '../utils/request'

export function productCategoryList() {
  return request.get('/admin/product-category/list')
}

export function productCategorySave(data) {
  return request.post('/admin/product-category', data)
}

export function productCategoryUpdate(data) {
  return request.put('/admin/product-category', data)
}

export function productCategoryDelete(id) {
  return request.delete(`/admin/product-category/${id}`)
}
