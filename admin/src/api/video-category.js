import request from '../utils/request'

export function videoCategoryList() {
  return request.get('/admin/video-category/list')
}

export function videoCategorySave(data) {
  return request.post('/admin/video-category', data)
}

export function videoCategoryUpdate(data) {
  return request.put('/admin/video-category', data)
}

export function videoCategoryDelete(id) {
  return request.delete(`/admin/video-category/${id}`)
}
