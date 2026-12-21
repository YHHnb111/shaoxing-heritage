import request from '../utils/request'

export function consultationAdd(data) {
  return request.post('/app/consultation', data)
}

export function myConsultation(params) {
  return request.get('/app/consultation/my', { params })
}
