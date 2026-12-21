import request from '../utils/request'

export function activityPage(params) {
  return request.get('/portal/activity/page', { params })
}

export function activityDetail(id) {
  return request.get(`/portal/activity/${id}`)
}
