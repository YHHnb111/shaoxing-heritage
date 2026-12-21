<template>
  <div>
    <div class="page-banner">
      <h2>文化活动</h2>
      <p>参与非遗体验，感受传统文化</p>
    </div>

    <div class="container content">
      <div class="filter-bar">
        <div class="filter-hint">共 <b>{{ total }}</b> 场活动，挑一场走近非遗</div>
        <div class="search-box">
          <input v-model="query.title" placeholder="搜索活动标题" @keyup.enter="onSearch" />
          <button @click="onSearch">搜索</button>
        </div>
      </div>

      <div class="grid">
        <router-link v-for="a in list" :key="a.id"
                     :to="`/activity/${a.id}`" class="card">
          <div class="cover">
            <img :src="a.coverImage || defaultImg" :alt="a.title" />
            <span class="type">{{ a.type || '活动' }}</span>
            <span class="state" :class="{ over: a.status !== 1 }">{{ a.status === 1 ? '报名中' : '已结束' }}</span>
          </div>
          <div class="body">
            <h4>{{ a.title }}</h4>
            <p class="line">📍 {{ a.location || '待定' }}</p>
            <p class="line">🕐 {{ formatDateTime(a.startTime) }}</p>
            <div class="sign-bar" v-if="a.maxCount">
              <span :style="{ width: pct(a) }"></span>
            </div>
            <div class="progress">
              <span>已报名 {{ a.signedCount || 0 }}<em v-if="a.maxCount"> / {{ a.maxCount }}</em></span>
              <span class="status" :class="{ over: a.status !== 1 }">{{ a.status === 1 ? (a.maxCount ? '余 ' + Math.max(0, a.maxCount - (a.signedCount || 0)) + ' 位' : '名额不限') : '已结束' }}</span>
            </div>
          </div>
        </router-link>
      </div>

      <div v-if="!loading && !list.length" class="empty">暂无活动</div>

      <div class="pager" v-if="total > query.size">
        <button :disabled="query.current === 1" @click="changePage(query.current - 1)">上一页</button>
        <span class="page-info">{{ query.current }} / {{ totalPages }}</span>
        <button :disabled="query.current >= totalPages" @click="changePage(query.current + 1)">下一页</button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { activityPage } from '../../api/activity'

const defaultImg = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="400" height="220"><rect width="100%" height="100%" fill="%23ddd"/><text x="50%" y="50%" font-size="18" fill="%23999" text-anchor="middle">暂无图片</text></svg>'

const loading = ref(false)
const list = ref([])
const total = ref(0)
const query = reactive({ current: 1, size: 6, title: '' })
const totalPages = computed(() => Math.ceil(total.value / query.size))

function formatDateTime(d) {
  return d ? d.replace('T', ' ').slice(0, 16) : '待定'
}

function pct(a) {
  const max = Number(a.maxCount) || 0
  const signed = Number(a.signedCount) || 0
  if (!max) return '0%'
  return Math.min(100, Math.round((signed / max) * 100)) + '%'
}

async function loadData() {
  loading.value = true
  try {
    const res = await activityPage(query)
    list.value = res.data.records
    total.value = res.data.total
  } finally {
    loading.value = false
  }
}

function onSearch() {
  query.current = 1
  loadData()
}

function changePage(p) {
  query.current = p
  loadData()
  window.scrollTo({ top: 200, behavior: 'smooth' })
}

onMounted(loadData)
</script>

<style scoped>
.content {
  padding: 32px 0 50px;
}

.filter-bar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
  margin-bottom: 28px;
}

.filter-hint {
  font-size: 13px;
  color: var(--text-muted);
  letter-spacing: 0.04em;
}

.filter-hint b {
  font-family: var(--font-serif);
  font-size: 17px;
  color: var(--primary);
  margin: 0 3px;
}

.search-box {
  display: flex;
  align-items: center;
  background: #fff;
  border: 1px solid var(--border);
  border-radius: var(--radius-pill);
  padding: 4px 4px 4px 18px;
  box-shadow: 0 10px 26px -22px rgba(28, 24, 20, 0.6);
  transition: all 0.3s var(--ease);
}

.search-box:focus-within {
  border-color: var(--gold);
  box-shadow: 0 12px 28px -20px rgba(201, 160, 99, 0.7);
}

.search-box input {
  width: 208px;
  padding: 8px 6px;
  border: none;
  outline: none;
  background: transparent;
  font-size: 13.5px;
  color: var(--text);
}

.search-box input::placeholder {
  color: #b6ae9f;
}

.search-box button {
  padding: 9px 22px;
  background: var(--primary);
  color: #fff;
  border: none;
  border-radius: var(--radius-pill);
  font-size: 13px;
  letter-spacing: 0.1em;
  transition: all 0.3s var(--ease);
}

.search-box button:hover {
  background: var(--primary-dark);
}

.grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 26px;
  min-height: 200px;
}

.card {
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  overflow: hidden;
  box-shadow: 0 14px 30px -28px rgba(28, 24, 20, 0.55);
  transition: all 0.4s var(--ease);
}

.card:hover {
  transform: translateY(-6px);
  border-color: rgba(201, 160, 99, 0.42);
  box-shadow: 0 28px 48px -34px rgba(28, 24, 20, 0.62);
}

.cover {
  position: relative;
  overflow: hidden;
}

.cover img {
  width: 100%;
  height: 196px;
  object-fit: cover;
  display: block;
  transition: transform 0.6s var(--ease);
}

.card:hover .cover img {
  transform: scale(1.045);
}

.type {
  position: absolute;
  top: 12px;
  left: 12px;
  background: rgba(20, 32, 42, 0.62);
  backdrop-filter: blur(6px);
  color: #fff;
  padding: 4px 13px;
  border-radius: var(--radius-pill);
  font-size: 11.5px;
  letter-spacing: 0.1em;
}

.state {
  position: absolute;
  top: 12px;
  right: 12px;
  padding: 4px 12px;
  border-radius: var(--radius-pill);
  background: rgba(255, 255, 255, 0.92);
  color: var(--primary);
  font-size: 11.5px;
  letter-spacing: 0.06em;
}

.state.over {
  color: #8b847a;
}

.body {
  padding: 18px 18px 16px;
}

.body h4 {
  font-family: var(--font-serif);
  font-size: 17.5px;
  letter-spacing: 0.02em;
  color: var(--ink);
  margin-bottom: 12px;
  line-height: 1.45;
}

.line {
  color: var(--text-light);
  font-size: 13px;
  margin-bottom: 7px;
}

.sign-bar {
  height: 4px;
  margin-top: 16px;
  border-radius: 99px;
  background: rgba(28, 24, 20, 0.06);
  overflow: hidden;
}

.sign-bar span {
  display: block;
  height: 100%;
  border-radius: 99px;
  background: linear-gradient(90deg, var(--gold-light), var(--primary));
  transition: width 0.6s var(--ease);
}

.progress {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 9px;
  font-size: 12.5px;
  color: var(--text-muted);
}

.progress em {
  font-style: normal;
  color: #b6ae9f;
}

.status {
  color: var(--primary);
  letter-spacing: 0.04em;
}

.status.over {
  color: #a9a196;
}

.empty {
  text-align: center;
  color: var(--text-muted);
  padding: 60px 0;
}

.pager {
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 14px;
  margin-top: 40px;
}

.pager button {
  padding: 8px 20px;
  border: 1px solid var(--border);
  background: #fff;
  border-radius: var(--radius-pill);
  font-size: 13px;
  color: var(--text);
  transition: all 0.3s var(--ease);
}

.pager button:hover:not(:disabled) {
  border-color: var(--primary);
  color: var(--primary);
}

.page-info {
  font-size: 13px;
  color: var(--text-muted);
  letter-spacing: 0.06em;
}

.pager button:disabled {
  opacity: 0.45;
  cursor: not-allowed;
}
</style>
