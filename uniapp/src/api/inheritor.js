import { get } from '../utils/request'

export const inheritorPage = (params) => get('/portal/inheritor/page', params)
export const inheritorDetail = (id) => get(`/portal/inheritor/${id}`)
