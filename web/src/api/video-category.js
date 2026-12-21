import request from '../utils/request'

export function videoCategoryList() {
  return request.get('/portal/video-category/list')
}
