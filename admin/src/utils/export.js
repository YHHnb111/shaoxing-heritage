import { ElMessage } from 'element-plus'

/**
 * 通过后端接口下载 CSV 文件。
 * 走同源 /api 代理，携带当前后台 token。
 */
export async function downloadCsv(path, fileName) {
  const token = localStorage.getItem('token') || ''
  const resp = await fetch(`/api${path}`, {
    headers: { Authorization: `Bearer ${token}` }
  })
  if (!resp.ok) {
    throw new Error(`导出失败（${resp.status}）`)
  }
  const blob = await resp.blob()
  const url = URL.createObjectURL(blob)
  const link = document.createElement('a')
  link.href = url
  link.download = fileName
  document.body.appendChild(link)
  link.click()
  link.remove()
  URL.revokeObjectURL(url)
  ElMessage.success('导出成功')
}

/** 生成 yyyy-MM-dd 形式的文件名后缀 */
export function todayTag() {
  const d = new Date()
  const pad = (n) => String(n).padStart(2, '0')
  return `${d.getFullYear()}${pad(d.getMonth() + 1)}${pad(d.getDate())}`
}
