import request from '../utils/request'

export function orderPage(params) {
  return request.get('/admin/order/page', { params })
}

export function orderDetail(id) {
  return request.get(`/admin/order/${id}`)
}

export function orderShip(data) {
  return request.put('/admin/order/ship', data)
}
