import request from '../utils/request'

export function heritagePage(params) {
  return request.get('/portal/heritage/page', { params })
}

export function heritageDetail(id) {
  return request.get(`/portal/heritage/${id}`)
}
