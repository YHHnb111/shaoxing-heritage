import request from '../utils/request'

export function statOverview() {
  return request.get('/admin/statistics/overview')
}

export function statHeritageCategory() {
  return request.get('/admin/statistics/heritage-category')
}

export function statOrderStatus() {
  return request.get('/admin/statistics/order-status')
}

export function statOrderTrend() {
  return request.get('/admin/statistics/order-trend')
}

export function statHeritageTop() {
  return request.get('/admin/statistics/heritage-top')
}

export function statHeritageLevel() {
  return request.get('/admin/statistics/heritage-level')
}

export function statBrowseType() {
  return request.get('/admin/statistics/browse-type')
}

export function statBrowseTrend() {
  return request.get('/admin/statistics/browse-trend')
}
