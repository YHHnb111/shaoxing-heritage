import axios from 'axios'
import { showToast } from './toast'
import { useUserStore } from '../stores/user'
import router from '../router'

const request = axios.create({
  baseURL: '/api',
  timeout: 10000
})

request.interceptors.request.use((config) => {
  const userStore = useUserStore()
  if (userStore.token) {
    config.headers.Authorization = `Bearer ${userStore.token}`
  }
  return config
})

request.interceptors.response.use(
  (response) => {
    const res = response.data
    if (res.code === 200) {
      return res
    }
    if (res.code === 401) {
      showToast('登录已过期，请重新登录', 'error')
      const userStore = useUserStore()
      userStore.logout()
      router.push('/login')
      return Promise.reject(new Error(res.message))
    }
    showToast(res.message || '请求失败', 'error')
    return Promise.reject(new Error(res.message || 'Error'))
  },
  (error) => {
    showToast(error.message || '网络异常', 'error')
    return Promise.reject(error)
  }
)

export default request
