import request from '../utils/request'

export function inheritorPage(params) {
  return request.get('/portal/inheritor/page', { params })
}

export function inheritorDetail(id) {
  return request.get(`/portal/inheritor/${id}`)
}
