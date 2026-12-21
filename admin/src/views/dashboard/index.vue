<template>
  <div v-loading="loading" class="dashboard">
    <!-- 欢迎 -->
    <div class="welcome">
      <span class="welcome-ring"></span>
      <div class="welcome-main">
        <p class="welcome-eyebrow">SHAOXING HERITAGE · ADMIN CONSOLE</p>
        <h2>欢迎回来，{{ displayName }}</h2>
        <p class="welcome-sub">绍兴非遗文化数字展示及资源管理系统 · 管理后台</p>
      </div>
      <div class="today">{{ today }}</div>
    </div>

    <!-- 待办 -->
    <div class="group-head">
      <h3>待办事项</h3>
      <span class="group-line"></span>
    </div>
    <div class="todo-grid">
      <div v-for="todo in todos" :key="todo.path" class="todo-card" @click="go(todo.path)">
        <div class="todo-icon" :class="todo.tone">
          <el-icon><component :is="todo.icon" /></el-icon>
        </div>
        <div class="todo-main">
          <div class="todo-value">{{ todo.count }}</div>
          <div class="todo-label">{{ todo.label }}</div>
        </div>
        <span class="todo-action">处理 →</span>
      </div>
    </div>

    <!-- 概览 -->
    <div class="group-head">
      <h3>数据概览</h3>
      <span class="group-line"></span>
    </div>
    <div class="overview-grid">
      <div v-for="item in overviewCards" :key="item.key" class="overview-card">
        <div class="overview-top">
          <span class="overview-label">{{ item.label }}</span>
          <el-icon class="overview-icon"><component :is="item.icon" /></el-icon>
        </div>
        <div class="overview-value">{{ overview[item.key] || 0 }}</div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '../../stores/user'
import { orderPage } from '../../api/order'
import { consultationPage } from '../../api/consultation'
import { registrationPage } from '../../api/registration'
import { statOverview } from '../../api/statistics'

const router = useRouter()
const userStore = useUserStore()
const loading = ref(false)

const displayName = computed(
  () => userStore.userInfo?.nickname || userStore.userInfo?.username || '管理员'
)

const today = new Date().toLocaleDateString('zh-CN', {
  year: 'numeric',
  month: 'long',
  day: 'numeric',
  weekday: 'long'
})

const todos = reactive([
  { label: '待发货订单', count: 0, path: '/order', icon: 'Box', tone: 'red' },
  { label: '待回复咨询', count: 0, path: '/consultation', icon: 'ChatDotRound', tone: 'gold' },
  { label: '待审核报名', count: 0, path: '/registration', icon: 'Stamp', tone: 'ink' }
])

const overview = reactive({})
const overviewCards = [
  { key: 'heritageCount', label: '非遗项目', icon: 'Reading' },
  { key: 'inheritorCount', label: '传承人', icon: 'User' },
  { key: 'activityCount', label: '活动', icon: 'Calendar' },
  { key: 'productCount', label: '商品', icon: 'Goods' },
  { key: 'orderCount', label: '订单', icon: 'List' },
  { key: 'userCount', label: '注册用户', icon: 'Avatar' },
  { key: 'videoCount', label: '影像', icon: 'VideoCamera' },
  { key: 'consultationCount', label: '咨询', icon: 'ChatDotRound' }
]

function go(path) {
  router.push(path)
}

onMounted(async () => {
  loading.value = true
  try {
    const [order, consult, reg, ov] = await Promise.all([
      orderPage({ current: 1, size: 1, status: 1 }),
      consultationPage({ current: 1, size: 1, status: 0 }),
      registrationPage({ current: 1, size: 1, status: 0 }),
      statOverview()
    ])
    todos[0].count = order.data.total
    todos[1].count = consult.data.total
    todos[2].count = reg.data.total
    Object.assign(overview, ov.data)
  } catch (e) {
    // 工作台数据失败不阻塞页面
  } finally {
    loading.value = false
  }
})
</script>

<style scoped>
.dashboard {
  animation: dashIn 0.5s var(--ease) both;
}

@keyframes dashIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* ---------- 欢迎卡 ---------- */
.welcome {
  position: relative;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 24px;
  padding: 28px 30px;
  border-radius: 16px;
  overflow: hidden;
  color: #fff;
  background: radial-gradient(circle at 88% 12%, rgba(201, 160, 99, 0.34), transparent 45%),
    linear-gradient(125deg, #1c242e 0%, #6d1a1e 62%, #9c2b2b 100%);
  box-shadow: 0 18px 40px -26px rgba(122, 27, 27, 0.8);
}

.welcome::before {
  content: '';
  position: absolute;
  inset: 0;
  background-image: repeating-linear-gradient(
    135deg,
    rgba(255, 255, 255, 0.045) 0px,
    rgba(255, 255, 255, 0.045) 1px,
    transparent 1px,
    transparent 9px
  );
}

.welcome-ring {
  position: absolute;
  right: -60px;
  top: -90px;
  width: 260px;
  height: 260px;
  border: 1px solid rgba(227, 196, 141, 0.28);
  border-radius: 50%;
}

.welcome-main {
  position: relative;
  z-index: 2;
}

.welcome-eyebrow {
  font-size: 10px;
  letter-spacing: 0.32em;
  color: rgba(255, 255, 255, 0.55);
  margin-bottom: 10px;
}

.welcome-main h2 {
  font-family: var(--font-serif);
  font-size: 23px;
  font-weight: 700;
  letter-spacing: 0.08em;
}

.welcome-sub {
  margin-top: 8px;
  font-size: 12.5px;
  letter-spacing: 0.04em;
  color: rgba(255, 255, 255, 0.7);
}

.today {
  position: relative;
  z-index: 2;
  flex: none;
  padding: 7px 16px;
  border: 1px solid rgba(255, 255, 255, 0.25);
  border-radius: 999px;
  font-size: 12.5px;
  letter-spacing: 0.04em;
  color: rgba(255, 255, 255, 0.86);
  white-space: nowrap;
}

/* ---------- 分组标题 ---------- */
.group-head {
  display: flex;
  align-items: center;
  gap: 14px;
  margin: 26px 0 14px;
}

.group-head h3 {
  font-family: var(--font-serif);
  font-size: 15px;
  font-weight: 700;
  letter-spacing: 0.1em;
  color: var(--ink);
  white-space: nowrap;
}

.group-line {
  flex: 1;
  height: 1px;
  background: linear-gradient(90deg, var(--line), transparent);
}

/* ---------- 待办 ---------- */
.todo-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 14px;
}

.todo-card {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 20px 20px;
  background: #fff;
  border: 1px solid var(--line);
  border-radius: 14px;
  cursor: pointer;
  transition: all 0.35s var(--ease);
}

.todo-card:hover {
  transform: translateY(-3px);
  border-color: rgba(201, 160, 99, 0.55);
  box-shadow: 0 16px 34px -24px rgba(28, 24, 20, 0.55);
}

.todo-icon {
  width: 42px;
  height: 42px;
  flex: none;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 12px;
  font-size: 19px;
}

.todo-icon.red {
  background: rgba(156, 43, 43, 0.09);
  color: #9c2b2b;
}

.todo-icon.gold {
  background: rgba(201, 160, 99, 0.16);
  color: #a8813f;
}

.todo-icon.ink {
  background: rgba(34, 48, 61, 0.08);
  color: #3c4d5c;
}

.todo-main {
  flex: 1;
  line-height: 1.2;
}

.todo-value {
  font-family: var(--font-serif);
  font-size: 28px;
  font-weight: 700;
  color: var(--ink);
}

.todo-label {
  margin-top: 4px;
  font-size: 12.5px;
  color: var(--el-text-color-secondary);
}

.todo-action {
  flex: none;
  font-size: 12px;
  letter-spacing: 0.08em;
  color: var(--el-text-color-placeholder);
  transition: color 0.25s var(--ease);
}

.todo-card:hover .todo-action {
  color: var(--brand);
}

/* ---------- 概览 ---------- */
.overview-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 14px;
}

.overview-card {
  padding: 18px 20px 20px;
  background: #fff;
  border: 1px solid var(--line);
  border-radius: 14px;
  transition: all 0.35s var(--ease);
}

.overview-card:hover {
  border-color: rgba(201, 160, 99, 0.5);
  box-shadow: 0 14px 30px -24px rgba(28, 24, 20, 0.5);
}

.overview-top {
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.overview-label {
  font-size: 12.5px;
  letter-spacing: 0.06em;
  color: var(--el-text-color-secondary);
}

.overview-icon {
  font-size: 15px;
  color: rgba(201, 160, 99, 0.85);
}

.overview-value {
  margin-top: 10px;
  font-family: var(--font-serif);
  font-size: 26px;
  font-weight: 700;
  color: var(--ink);
  letter-spacing: 0.02em;
}

@media (max-width: 1100px) {
  .todo-grid {
    grid-template-columns: 1fr;
  }
  .overview-grid {
    grid-template-columns: repeat(2, 1fr);
  }
  .welcome {
    flex-direction: column;
    align-items: flex-start;
  }
}
</style>
