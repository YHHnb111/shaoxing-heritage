import request from '../utils/request'

export function shopList() {
  return request.get('/portal/shop/list')
}

export function shopDetail(id) {
  return request.get(`/portal/shop/${id}`)
}
