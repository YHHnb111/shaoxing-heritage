// 后端服务地址
// 微信开发者工具中用 localhost 即可（需在工具中勾选“不校验合法域名”）
// 真机预览时改为电脑的局域网 IP，例如 http://192.168.1.100:8080
export const BASE_URL = 'http://localhost:8080'

// 把后端返回的相对路径（/uploads/...）补成完整地址
export function resolveUrl(url) {
  if (!url) return ''
  if (url.startsWith('http://') || url.startsWith('https://')) return url
  return BASE_URL + url
}
