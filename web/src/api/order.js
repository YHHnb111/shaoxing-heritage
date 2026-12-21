import request from '../utils/request'

export function orderCreate(data) {
  return request.post('/app/order/create', data)
}

export function orderPage(params) {
  return request.get('/app/order/page', { params })
}

export function orderDetail(id) {
  return request.get(`/app/order/${id}`)
}

export function cancelOrder(id) {
  return request.put(`/app/order/cancel/${id}`)
}

export function confirmOrder(id) {
  return request.put(`/app/order/confirm/${id}`)
}

// 模拟支付：直接将待付款订单标记为已支付
export function mockPay(id) {
  return request.put(`/app/pay/mock/${id}`)
}
