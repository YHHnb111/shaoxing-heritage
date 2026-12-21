import request from '../utils/request'

/** 浏览日志分页 */
export function browseLogPage(params) {
  return request.get('/admin/browse-log/page', { params })
}

/** 按目标类型聚合的浏览次数 */
export function browseLogTypeCount() {
  return request.get('/admin/browse-log/type-count')
}
