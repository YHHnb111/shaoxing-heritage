import { get, post, put, del } from '../utils/request'

export const cartList = () => get('/app/cart/list')
export const addCart = (data) => post('/app/cart', data)
export const updateCart = (id, data) => put('/app/cart', { id, ...data })
export const deleteCart = (id) => del(`/app/cart/${id}`)

// 兼容命名
export const cartAdd = addCart
export const cartUpdate = updateCart
export const cartDelete = deleteCart
