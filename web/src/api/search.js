import request from '../utils/request'

/** 站内全局搜索：非遗项目、传承人、活动、商品、影像 */
export function globalSearch(keyword, size = 5) {
  return request.get('/portal/search', { params: { keyword, size } })
}
