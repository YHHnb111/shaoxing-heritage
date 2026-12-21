import { get, post, del } from '../utils/request'

export const favoriteList = () => get('/app/favorite/list')
export const checkFavorite = (productId) => get(`/app/favorite/check/${productId}`)
export const addFavorite = (productId) => post(`/app/favorite/${productId}`)
export const removeFavorite = (productId) => del(`/app/favorite/${productId}`)
export const toggleFavorite = async (productId) => {
  const res = await checkFavorite(productId)
  return res.data ? removeFavorite(productId) : addFavorite(productId)
}
