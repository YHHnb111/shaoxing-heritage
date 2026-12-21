import { get } from '../utils/request'

export const heritagePage = (params) => get('/portal/heritage/page', params)
export const heritageDetail = (id) => get(`/portal/heritage/${id}`)
