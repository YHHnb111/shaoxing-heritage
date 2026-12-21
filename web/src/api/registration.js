import request from '../utils/request'

export function registerActivity(activityId) {
  return request.post(`/app/registration/${activityId}`)
}

export function myRegistration(params) {
  return request.get('/app/registration/my', { params })
}

export function cancelRegistration(id) {
  return request.put(`/app/registration/cancel/${id}`)
}
