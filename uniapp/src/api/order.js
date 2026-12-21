import { get, post, put } from '../utils/request'

export const orderCreate = (data) => post('/app/order/create', data)
export const createOrder = orderCreate
export const orderPage = (params) => get('/app/order/page', params)
export const orderDetail = (id) => get(`/app/order/${id}`)
export const cancelOrder = (id) => put(`/app/order/cancel/${id}`)
export const confirmOrder = (id) => put(`/app/order/confirm/${id}`)
export const mockPay = (id) => put(`/app/pay/mock/${id}`)
