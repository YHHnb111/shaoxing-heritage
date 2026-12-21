import request from '../utils/request'

export function productCategoryList() {
  return request.get('/portal/product-category/list')
}
