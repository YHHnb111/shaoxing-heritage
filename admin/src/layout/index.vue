<template>
  <el-container class="layout">
    <el-aside width="232px" class="aside">
      <div class="brand">
        <span class="brand-seal">遗</span>
        <span class="brand-copy">
          <span class="brand-name">绍兴非遗</span>
          <span class="brand-sub">HERITAGE ADMIN</span>
        </span>
      </div>

      <el-menu :default-active="activeMenu" router class="side-menu">
        <el-menu-item index="/dashboard">
          <el-icon><Odometer /></el-icon>
          <span>工作台</span>
        </el-menu-item>
        <el-sub-menu index="heritage-group">
          <template #title>
            <el-icon><Collection /></el-icon>
            <span>非遗管理</span>
          </template>
          <el-menu-item index="/category">
            <el-icon><Menu /></el-icon>
            <span>非遗分类</span>
          </el-menu-item>
          <el-menu-item index="/inheritor">
            <el-icon><User /></el-icon>
            <span>传承人</span>
          </el-menu-item>
          <el-menu-item index="/heritage">
            <el-icon><Reading /></el-icon>
            <span>非遗项目</span>
          </el-menu-item>
        </el-sub-menu>
        <el-sub-menu index="activity-group">
          <template #title>
            <el-icon><Calendar /></el-icon>
            <span>活动管理</span>
          </template>
          <el-menu-item index="/activity">
            <el-icon><Tickets /></el-icon>
            <span>活动列表</span>
          </el-menu-item>
          <el-menu-item index="/registration">
            <el-icon><Stamp /></el-icon>
            <span>报名审核</span>
          </el-menu-item>
        </el-sub-menu>
        <el-sub-menu index="shop-group">
          <template #title>
            <el-icon><Shop /></el-icon>
            <span>电商管理</span>
          </template>
          <el-menu-item index="/shop">
            <el-icon><House /></el-icon>
            <span>店铺管理</span>
          </el-menu-item>
          <el-menu-item index="/product-category">
            <el-icon><Files /></el-icon>
            <span>商品分类</span>
          </el-menu-item>
          <el-menu-item index="/product">
            <el-icon><Goods /></el-icon>
            <span>商品管理</span>
          </el-menu-item>
          <el-menu-item index="/order">
            <el-icon><List /></el-icon>
            <span>订单管理</span>
          </el-menu-item>
        </el-sub-menu>
        <el-sub-menu index="content-group">
          <template #title>
            <el-icon><Notebook /></el-icon>
            <span>内容管理</span>
          </template>
          <el-menu-item index="/consultation">
            <el-icon><ChatDotRound /></el-icon>
            <span>咨询管理</span>
          </el-menu-item>
          <el-menu-item index="/notice">
            <el-icon><Bell /></el-icon>
            <span>公告管理</span>
          </el-menu-item>
          <el-menu-item index="/video-category">
            <el-icon><Folder /></el-icon>
            <span>视频分类</span>
          </el-menu-item>
          <el-menu-item index="/video">
            <el-icon><VideoCamera /></el-icon>
            <span>视频管理</span>
          </el-menu-item>
          <el-menu-item index="/browse-log">
            <el-icon><View /></el-icon>
            <span>访问日志</span>
          </el-menu-item>
        </el-sub-menu>
        <el-menu-item index="/statistics">
          <el-icon><DataAnalysis /></el-icon>
          <span>数据统计</span>
        </el-menu-item>
      </el-menu>

      <div class="aside-foot">© 2026 绍兴非遗数字展示平台</div>
    </el-aside>

    <el-container class="body">
      <el-header class="header">
        <div class="header-left">
          <span class="crumb-mark"></span>
          <span class="crumb-title">{{ currentTitle }}</span>
        </div>
        <el-dropdown @command="handleCommand">
          <span class="user-info">
            <span class="avatar">{{ avatarText }}</span>
            <span class="user-copy">
              <span class="user-name">{{ userStore.userInfo?.username }}</span>
              <span class="user-role">管理员</span>
            </span>
            <el-icon class="arrow"><ArrowDown /></el-icon>
          </span>
          <template #dropdown>
            <el-dropdown-menu>
              <el-dropdown-item command="logout">退出登录</el-dropdown-item>
            </el-dropdown-menu>
          </template>
        </el-dropdown>
      </el-header>
      <el-main class="main">
        <router-view v-slot="{ Component }">
          <transition name="page-fade" mode="out-in">
            <component :is="Component" />
          </transition>
        </router-view>
      </el-main>
    </el-container>
  </el-container>
</template>

<script setup>
import { computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessageBox } from 'element-plus'
import { Odometer, Avatar, ArrowDown, Collection, Menu, User, Reading, Calendar, Tickets, Stamp, Shop, House, Files, Goods, List, Notebook, ChatDotRound, Bell, Folder, VideoCamera, DataAnalysis, View } from '@element-plus/icons-vue'
import { useUserStore } from '../stores/user'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()

const activeMenu = computed(() => route.path)
const currentTitle = computed(() => route.meta.title || '工作台')
const avatarText = computed(() => {
  const name = userStore.userInfo?.nickname || userStore.userInfo?.username || '管'
  return name.slice(0, 1).toUpperCase()
})

function handleCommand(command) {
  if (command === 'logout') {
    ElMessageBox.confirm('确定要退出登录吗？', '提示', { type: 'warning' })
      .then(() => {
        userStore.logout()
        router.push('/login')
      })
      .catch(() => {})
  }
}
</script>

<style scoped>
.layout {
  height: 100vh;
  background: var(--paper);
}

/* ---------- 侧栏 ---------- */
.aside {
  position: relative;
  display: flex;
  flex-direction: column;
  background: linear-gradient(180deg, #1e2831 0%, #17202a 55%, #131a22 100%);
  overflow: hidden;
}

.aside::after {
  content: '';
  position: absolute;
  top: 0;
  right: 0;
  width: 1px;
  height: 100%;
  background: linear-gradient(180deg, transparent, rgba(201, 160, 99, 0.45), transparent);
}

.brand {
  display: flex;
  align-items: center;
  gap: 11px;
  height: 76px;
  padding: 0 22px;
  flex: none;
}

.brand-seal {
  width: 36px;
  height: 36px;
  flex: none;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 10px;
  background: linear-gradient(140deg, #b8433a, #7a1b1b);
  color: #fff3e2;
  font-family: var(--font-serif);
  font-size: 19px;
  font-weight: 700;
  box-shadow: inset 0 0 0 1px rgba(227, 196, 141, 0.5), 0 8px 18px -12px rgba(0, 0, 0, 0.9);
}

.brand-copy {
  display: flex;
  flex-direction: column;
  line-height: 1.2;
}

.brand-name {
  font-family: var(--font-serif);
  font-size: 16px;
  letter-spacing: 0.16em;
  color: #fff;
}

.brand-sub {
  margin-top: 3px;
  font-size: 8.5px;
  letter-spacing: 0.24em;
  color: rgba(255, 255, 255, 0.38);
}

/* 菜单 */
.side-menu {
  flex: 1;
  border-right: none;
  padding: 8px 12px 16px;
  overflow-y: auto;
  --el-menu-bg-color: transparent;
  --el-menu-text-color: rgba(255, 255, 255, 0.66);
  --el-menu-active-color: #fff;
  --el-menu-hover-bg-color: rgba(255, 255, 255, 0.06);
  --el-menu-item-height: 44px;
  --el-menu-sub-item-height: 40px;
}

.side-menu:not(.el-menu--collapse) {
  width: 100%;
}

.side-menu :deep(.el-menu-item),
.side-menu :deep(.el-sub-menu__title) {
  border-radius: 10px;
  margin-bottom: 2px;
  font-size: 13.5px;
  letter-spacing: 0.04em;
  transition: background 0.25s var(--ease), color 0.25s var(--ease);
}

.side-menu :deep(.el-sub-menu__title:hover),
.side-menu :deep(.el-menu-item:hover) {
  color: #fff;
}

.side-menu :deep(.el-sub-menu .el-menu-item) {
  padding-left: 46px !important;
  font-size: 13px;
}

.side-menu :deep(.el-menu-item.is-active) {
  position: relative;
  background: linear-gradient(120deg, rgba(184, 67, 58, 0.95), rgba(122, 27, 27, 0.9));
  color: #fff;
  box-shadow: 0 10px 22px -14px rgba(0, 0, 0, 0.9);
}

.side-menu :deep(.el-menu-item.is-active)::before {
  content: '';
  position: absolute;
  left: 0;
  top: 50%;
  width: 3px;
  height: 16px;
  border-radius: 0 3px 3px 0;
  background: var(--gold);
  transform: translateY(-50%);
}

.side-menu :deep(.el-sub-menu.is-active > .el-sub-menu__title) {
  color: #fff;
}

.aside-foot {
  flex: none;
  padding: 14px 22px 18px;
  font-size: 11px;
  letter-spacing: 0.06em;
  color: rgba(255, 255, 255, 0.26);
}

/* ---------- 顶栏 ---------- */
.body {
  min-width: 0;
}

.header {
  position: relative;
  z-index: 10;
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 24px;
  background: rgba(255, 255, 255, 0.82);
  backdrop-filter: saturate(180%) blur(14px);
  -webkit-backdrop-filter: saturate(180%) blur(14px);
  border-bottom: 1px solid var(--line);
}

.header-left {
  display: flex;
  align-items: center;
  gap: 10px;
}

.crumb-mark {
  width: 3px;
  height: 15px;
  border-radius: 2px;
  background: linear-gradient(180deg, var(--brand), var(--gold));
}

.crumb-title {
  font-family: var(--font-serif);
  font-size: 16px;
  letter-spacing: 0.1em;
  color: var(--ink);
}

.user-info {
  display: flex;
  align-items: center;
  gap: 9px;
  cursor: pointer;
  padding: 5px 10px 5px 6px;
  border-radius: 999px;
  transition: background 0.25s var(--ease);
}

.user-info:hover {
  background: rgba(156, 43, 43, 0.06);
}

.avatar {
  width: 30px;
  height: 30px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  background: linear-gradient(140deg, #b8433a, #7a1b1b);
  color: #fff3e2;
  font-size: 13px;
  font-weight: 600;
}

.user-copy {
  display: flex;
  flex-direction: column;
  line-height: 1.2;
}

.user-name {
  font-size: 13px;
  color: var(--ink);
}

.user-role {
  font-size: 10.5px;
  color: var(--el-text-color-secondary);
  letter-spacing: 0.08em;
}

.arrow {
  font-size: 12px;
  color: var(--el-text-color-secondary);
}

.main {
  padding: 20px 22px 28px;
  background: var(--paper);
  overflow-y: auto;
}
</style>
