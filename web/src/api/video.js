import request from '../utils/request'

export function videoPage(params) {
  return request.get('/portal/video/page', { params })
}

export function videoDetail(id) {
  return request.get(`/portal/video/${id}`)
}
