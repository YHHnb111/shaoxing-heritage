import request from '../utils/request'

export function registrationPage(params) {
  return request.get('/admin/registration/page', { params })
}

export function registrationAudit(id, status) {
  return request.put(`/admin/registration/audit/${id}/${status}`)
}
