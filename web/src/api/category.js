import request from '../utils/request'

export function categoryList() {
  return request.get('/portal/category/list')
}
