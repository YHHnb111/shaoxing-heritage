import { get } from '../utils/request'

export const productPage = (params) => get('/portal/product/page', params)
export const productDetail = (id) => get(`/portal/product/${id}`)
