<template>
  <div class="layout">
    <header class="header" :class="{ scrolled }">
      <div class="container nav">
        <router-link to="/" class="logo">
          <span class="logo-seal">遗</span>
          <span class="logo-copy">
            <span class="logo-text">绍兴非遗</span>
            <span class="logo-sub">SHAOXING HERITAGE</span>
          </span>
        </router-link>

        <nav class="menu">
          <router-link to="/" class="menu-item" exact-active-class="is-active">首页</router-link>
          <router-link to="/heritage" class="menu-item" active-class="is-active">非遗项目</router-link>
          <router-link to="/map" class="menu-item" active-class="is-active">数字地图</router-link>
          <router-link to="/inheritor" class="menu-item" active-class="is-active">传承人</router-link>
          <router-link to="/activity" class="menu-item" active-class="is-active">活动</router-link>
          <router-link to="/shop" class="menu-item" active-class="is-active">非遗商城</router-link>
          <router-link to="/video" class="menu-item" active-class="is-active">影像</router-link>
          <router-link to="/ai" class="menu-item" active-class="is-active">AI 问答</router-link>
          <router-link to="/notice" class="menu-item" active-class="is-active">公告</router-link>
          <router-link to="/search" class="menu-item" active-class="is-active">站内搜索</router-link>
        </nav>

        <div class="user-area">
          <router-link to="/cart" class="icon-link">
            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
              <circle cx="9" cy="21" r="1" /><circle cx="20" cy="21" r="1" />
              <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6" />
            </svg>
            <span>购物车</span>
          </router-link>
          <template v-if="userStore.token">
            <router-link to="/user" class="icon-link user-name">{{ userStore.userInfo?.username || '用户' }}</router-link>
            <button class="logout-btn" @click="handleLogout">退出</button>
          </template>
          <template v-else>
            <router-link to="/login" class="icon-link">登录</router-link>
            <router-link to="/register" class="register-btn">注册</router-link>
          </template>
        </div>
      </div>
    </header>

    <main class="main">
      <router-view />
    </main>

    <footer class="footer">
      <div class="container">
        <div class="footer-grid">
          <div class="footer-col brand">
            <div class="footer-logo">
              <span class="logo-seal small">遗</span>
              <span>绍兴非遗数字展示平台</span>
            </div>
            <p>传承千年文脉，展示绍兴非物质文化遗产的独特魅力，推动非遗数字化保护与活态传承。</p>
          </div>
          <div class="footer-col">
            <h4>快速导航</h4>
            <router-link to="/heritage">非遗项目</router-link>
            <router-link to="/inheritor">传承人</router-link>
            <router-link to="/activity">文化活动</router-link>
            <router-link to="/shop">非遗商城</router-link>
          </div>
          <div class="footer-col">
            <h4>联系我们</h4>
            <p>地址：浙江省绍兴市</p>
            <p>邮箱：service@feiyi.cn</p>
            <router-link to="/consultation">在线咨询</router-link>
          </div>
        </div>
        <div class="copyright">© 2026 绍兴非遗数字展示及资源管理系统 · 毕业设计作品</div>
      </div>
    </footer>
  </div>
</template>

<script setup>
import { ref, onMounted, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '../stores/user'
import { showToast } from '../utils/toast'

const router = useRouter()
const userStore = useUserStore()
const scrolled = ref(false)

function onScroll() {
  scrolled.value = window.scrollY > 12
}

onMounted(() => window.addEventListener('scroll', onScroll, { passive: true }))
onUnmounted(() => window.removeEventListener('scroll', onScroll))

function handleLogout() {
  userStore.logout()
  showToast('已退出登录', 'success')
  router.push('/')
}
</script>

<style scoped>
.layout {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.header {
  position: sticky;
  top: 0;
  z-index: 100;
  background: rgba(255, 255, 255, 0.78);
  backdrop-filter: saturate(180%) blur(18px);
  -webkit-backdrop-filter: saturate(180%) blur(18px);
  border-bottom: 1px solid transparent;
  transition: box-shadow 0.35s var(--ease), border-color 0.35s var(--ease), background 0.35s var(--ease);
}

.header.scrolled {
  background: rgba(255, 255, 255, 0.92);
  border-bottom-color: var(--border-light);
  box-shadow: 0 10px 30px -22px rgba(28, 24, 20, 0.5);
}

.nav {
  height: 72px;
  display: flex;
  align-items: center;
}

/* logo */
.logo {
  display: flex;
  align-items: center;
  gap: 10px;
}

.logo-seal {
  width: 38px;
  height: 38px;
  flex: none;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 10px;
  background: linear-gradient(140deg, var(--primary-light), var(--primary-dark));
  color: #fff5e6;
  font-family: var(--font-serif);
  font-size: 20px;
  font-weight: 700;
  letter-spacing: 0;
  box-shadow: inset 0 0 0 1px rgba(227, 196, 141, 0.55), 0 8px 18px -12px rgba(122, 27, 27, 0.9);
}

.logo-seal.small {
  width: 30px;
  height: 30px;
  border-radius: 8px;
  font-size: 16px;
}

.logo-copy {
  display: flex;
  flex-direction: column;
  line-height: 1.15;
}

.logo-text {
  font-family: var(--font-serif);
  font-size: 20px;
  font-weight: 700;
  color: var(--ink);
  letter-spacing: 0.14em;
}

.logo-sub {
  margin-top: 3px;
  font-size: 9px;
  letter-spacing: 0.22em;
  color: var(--text-muted);
}

/* 菜单 */
.menu {
  display: flex;
  align-items: center;
  gap: 2px;
  margin-left: 34px;
  flex: 1;
}

.menu-item {
  position: relative;
  padding: 8px 13px;
  border-radius: var(--radius-pill);
  color: var(--text-light);
  font-size: 14px;
  white-space: nowrap;
  transition: color 0.25s var(--ease), background 0.25s var(--ease);
}

.menu-item::after {
  content: '';
  position: absolute;
  left: 50%;
  bottom: 2px;
  width: 0;
  height: 2px;
  border-radius: 2px;
  background: linear-gradient(90deg, var(--gold), var(--gold-light));
  transform: translateX(-50%);
  transition: width 0.3s var(--ease);
}

.menu-item:hover {
  color: var(--primary);
  background: var(--primary-08);
}

.menu-item:hover::after,
.menu-item.is-active::after {
  width: 18px;
}

.menu-item.is-active {
  color: var(--primary);
  font-weight: 600;
}

/* 用户区 */
.user-area {
  display: flex;
  align-items: center;
  gap: 14px;
  flex: none;
}

.icon-link {
  display: flex;
  align-items: center;
  gap: 5px;
  color: var(--text-light);
  font-size: 14px;
}

.icon-link:hover {
  color: var(--primary);
}

.user-name {
  max-width: 96px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.register-btn {
  padding: 8px 20px;
  border-radius: var(--radius-pill);
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  color: #fff;
  font-size: 13px;
  letter-spacing: 0.06em;
  box-shadow: 0 10px 22px -14px rgba(122, 27, 27, 0.9);
  transition: transform 0.25s var(--ease), filter 0.25s var(--ease);
}

.register-btn:hover {
  transform: translateY(-1px);
  filter: brightness(1.06);
}

.logout-btn {
  border: 1px solid var(--border);
  background: transparent;
  padding: 6px 14px;
  border-radius: var(--radius-pill);
  color: var(--text-light);
  font-size: 13px;
  transition: all 0.25s var(--ease);
}

.logout-btn:hover {
  color: var(--primary);
  border-color: var(--primary);
  background: var(--primary-08);
}

.main {
  flex: 1;
}

/* 页脚 */
.footer {
  position: relative;
  margin-top: 64px;
  padding: 56px 0 24px;
  background: linear-gradient(180deg, var(--ink-3), #101820);
  color: rgba(255, 255, 255, 0.62);
}

.footer::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 1px;
  background: linear-gradient(90deg, transparent, rgba(201, 160, 99, 0.7), transparent);
}

.footer-grid {
  display: grid;
  grid-template-columns: 1.9fr 1fr 1fr;
  gap: 48px;
}

.footer-logo {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 16px;
  font-family: var(--font-serif);
  font-size: 17px;
  letter-spacing: 0.1em;
  color: #fff;
}

.footer-col h4 {
  color: #fff;
  margin-bottom: 16px;
  font-size: 14px;
  font-weight: 600;
  letter-spacing: 0.16em;
}

.footer-col p {
  margin-bottom: 8px;
  font-size: 13px;
  line-height: 1.9;
}

.footer-col.brand p {
  max-width: 340px;
}

.footer-col a {
  display: block;
  margin-bottom: 9px;
  font-size: 13px;
}

.footer-col a:hover {
  color: var(--gold-light);
}

.copyright {
  margin-top: 38px;
  padding-top: 20px;
  border-top: 1px solid rgba(255, 255, 255, 0.09);
  text-align: center;
  font-size: 12px;
  letter-spacing: 0.08em;
  color: rgba(255, 255, 255, 0.4);
}

/* 中等屏：导航横向滚动，避免挤压换行 */
@media (max-width: 1100px) {
  .nav {
    height: auto;
    min-height: 72px;
    flex-wrap: wrap;
    padding: 10px 0;
  }
  .menu {
    order: 3;
    width: 100%;
    margin-left: 0;
    overflow-x: auto;
    scrollbar-width: none;
  }
  .menu::-webkit-scrollbar {
    display: none;
  }
  .menu-item {
    padding: 7px 11px;
    font-size: 13.5px;
  }
}

@media (max-width: 640px) {
  .logo-copy {
    display: none;
  }
  .footer-grid {
    grid-template-columns: 1fr;
    gap: 28px;
  }
  .user-area {
    gap: 10px;
    font-size: 13px;
  }
}
</style>
