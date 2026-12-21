import { get } from '../utils/request'

export const activityPage = (params) => get('/portal/activity/page', params)
export const activityDetail = (id) => get(`/portal/activity/${id}`)
