import request from '../utils/request'

export function noticePage(params) {
  return request.get('/portal/notice/page', { params })
}

export function noticeDetail(id) {
  return request.get(`/portal/notice/${id}`)
}
