import request from '../utils/request'

export function productPage(params) {
  return request.get('/portal/product/page', { params })
}

export function productDetail(id) {
  return request.get(`/portal/product/${id}`)
}
