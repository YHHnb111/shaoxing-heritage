import request from '../utils/request'

export function favoriteList() {
  return request.get('/app/favorite/list')
}

export function checkFavorite(productId) {
  return request.get(`/app/favorite/check/${productId}`)
}

export function addFavorite(productId) {
  return request.post(`/app/favorite/${productId}`)
}

export function removeFavorite(productId) {
  return request.delete(`/app/favorite/${productId}`)
}
