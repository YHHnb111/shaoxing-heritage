import request from '../utils/request'

/** 非遗项目推荐：登录且有浏览记录时按分类偏好推荐，否则返回热门 */
export function recommendHeritage(size = 4) {
  return request.get('/portal/recommend/heritage', { params: { size } })
}
