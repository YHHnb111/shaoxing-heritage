import { get } from '../utils/request'

export const videoPage = (params) => get('/portal/video/page', params)
export const videoDetail = (id) => get(`/portal/video/${id}`)
