import { get, post } from '../utils/request'

export const commentList = (productId) => get(`/portal/comment/list/${productId}`)
export const commentAdd = (data) => post('/app/comment', data)
