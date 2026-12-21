import { get } from '../utils/request'

export const shopList = () => get('/portal/shop/list')
export const shopDetail = (id) => get(`/portal/shop/${id}`)
