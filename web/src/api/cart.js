import request from '../utils/request'

export function cartList() {
  return request.get('/app/cart/list')
}

export function cartAdd(data) {
  return request.post('/app/cart', data)
}

export function cartUpdate(data) {
  return request.put('/app/cart', data)
}

export function cartDelete(id) {
  return request.delete(`/app/cart/${id}`)
}
