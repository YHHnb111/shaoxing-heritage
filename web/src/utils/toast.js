let container = null

function getContainer() {
  if (!container) {
    container = document.createElement('div')
    container.style.cssText =
      'position:fixed;top:20px;left:50%;transform:translateX(-50%);' +
      'z-index:9999;display:flex;flex-direction:column;gap:8px;align-items:center;'
    document.body.appendChild(container)
  }
  return container
}

export function showToast(message, type = 'info') {
  const colors = {
    success: '#67c23a',
    error: '#f56c6c',
    info: '#409eff',
    warning: '#e6a23c'
  }
  const el = document.createElement('div')
  el.textContent = message
  el.style.cssText =
    `padding:10px 20px;border-radius:6px;color:#fff;font-size:14px;` +
    `background:${colors[type] || colors.info};box-shadow:0 2px 12px rgba(0,0,0,.15);` +
    'opacity:0;transition:opacity .25s;max-width:80vw;'
  getContainer().appendChild(el)
  requestAnimationFrame(() => { el.style.opacity = '1' })
  setTimeout(() => {
    el.style.opacity = '0'
    setTimeout(() => el.remove(), 250)
  }, 2200)
}
