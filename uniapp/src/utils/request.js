import { BASE_URL } from './config'

// 统一请求封装：返回后端 Result 对象，业务侧用 res.data 取数据
function request(options) {
  const token = uni.getStorageSync('token')
  return new Promise((resolve, reject) => {
    uni.request({
      url: BASE_URL + options.url,
      method: options.method || 'GET',
      data: options.data || {},
      header: {
        'Content-Type': 'application/json',
        ...(token ? { Authorization: 'Bearer ' + token } : {}),
        ...(options.header || {})
      },
      success: (res) => {
        const body = res.data
        if (body.code === 200) {
          resolve(body)
        } else if (body.code === 401) {
          uni.removeStorageSync('token')
          uni.removeStorageSync('userInfo')
          uni.showToast({ title: '登录已过期，请重新登录', icon: 'none' })
          uni.reLaunch({ url: '/pages/login/index' })
          reject(new Error(body.message))
        } else {
          uni.showToast({ title: body.message || '请求失败', icon: 'none' })
          reject(new Error(body.message || 'Error'))
        }
      },
      fail: (err) => {
        uni.showToast({ title: '网络异常', icon: 'none' })
        reject(err)
      }
    })
  })
}

// GET 查询参数清理：uni.request 会把 null / undefined 序列化成字符串 "null"，
// 后端 Long 类型参数接收到 "null" 会抛出类型转换异常，因此统一剔除空值。
function cleanParams(data) {
  const out = {}
  Object.keys(data || {}).forEach((k) => {
    const v = data[k]
    if (v === null || v === undefined || v === '') return
    out[k] = v
  })
  return out
}

export const get = (url, data) => request({ url, method: 'GET', data: cleanParams(data) })
export const post = (url, data) => request({ url, method: 'POST', data })
export const put = (url, data) => request({ url, method: 'PUT', data })
export const del = (url, data) => request({ url, method: 'DELETE', data })

export default request
