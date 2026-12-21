import { get } from '../utils/request'

export const noticePage = (params) => get('/portal/notice/page', params)
export const noticeDetail = (id) => get(`/portal/notice/${id}`)
