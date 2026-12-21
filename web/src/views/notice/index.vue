<template>
  <div>
    <div class="page-banner">
      <h2>平台公告</h2>
      <p>了解平台最新动态与通知</p>
    </div>

    <div class="container content">
      <div class="list-head" v-if="list.length">
        <span class="head-hint">共 <b>{{ total }}</b> 条公告</span>
        <span class="head-line"></span>
      </div>

      <ul class="notice-list">
        <li v-for="n in list" :key="n.id">
          <router-link :to="`/notice/${n.id}`" class="notice-item">
            <div class="date-block">
              <b>{{ parts(n.publishTime || n.createTime).day }}</b>
              <span>{{ parts(n.publishTime || n.createTime).ym }}</span>
            </div>
            <div class="item-main">
              <span class="title">{{ n.title }}</span>
              <span class="meta">平台公告</span>
            </div>
            <span class="arrow">→</span>
          </router-link>
        </li>
      </ul>

      <div v-if="!loading && !list.length" class="empty">暂无公告</div>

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
import { noticePage } from '../../api/notice'

const loading = ref(false)
const list = ref([])
const total = ref(0)
const query = reactive({ current: 1, size: 10 })
const totalPages = computed(() => Math.ceil(total.value / query.size))

function formatDate(d) {
  return d ? d.slice(0, 10) : ''
}

function parts(d) {
  const s = formatDate(d)
  return s ? { day: s.slice(8, 10), ym: s.slice(0, 7) } : { day: '--', ym: '' }
}

async function loadData() {
  loading.value = true
  try {
    const res = await noticePage(query)
    list.value = res.data.records
    total.value = res.data.total
  } finally {
    loading.value = false
  }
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

.list-head {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 18px;
}

.head-hint {
  font-size: 13px;
  color: var(--text-muted);
  letter-spacing: 0.04em;
  white-space: nowrap;
}

.head-hint b {
  font-family: var(--font-serif);
  font-size: 17px;
  color: var(--primary);
  margin: 0 3px;
}

.head-line {
  flex: 1;
  height: 1px;
  background: linear-gradient(90deg, var(--border), transparent);
}

.notice-list {
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: 0 20px 46px -44px rgba(28, 24, 20, 0.55);
  padding: 6px 28px;
  overflow: hidden;
}

.notice-item {
  display: flex;
  align-items: center;
  gap: 22px;
  padding: 20px 2px;
  border-bottom: 1px dashed var(--border-light);
  transition: all 0.35s var(--ease);
}

.notice-item:last-child {
  border-bottom: none;
}

.notice-item:hover {
  padding-left: 10px;
  padding-right: 0;
}

.date-block {
  width: 66px;
  flex: none;
  text-align: center;
  padding: 8px 0 7px;
  border-radius: 12px;
  background: var(--bg);
  border: 1px solid var(--border-light);
  transition: all 0.35s var(--ease);
}

.date-block b {
  display: block;
  font-family: var(--font-serif);
  font-size: 21px;
  line-height: 1.1;
  color: var(--ink);
  letter-spacing: 0.02em;
}

.date-block span {
  display: block;
  margin-top: 3px;
  font-size: 10.5px;
  color: #a9a196;
  letter-spacing: 0.04em;
}

.notice-item:hover .date-block {
  background: linear-gradient(160deg, var(--primary), var(--primary-dark));
  border-color: transparent;
}

.notice-item:hover .date-block b,
.notice-item:hover .date-block span {
  color: #fff;
}

.item-main {
  flex: 1;
  min-width: 0;
  display: flex;
  flex-direction: column;
  gap: 7px;
}

.title {
  font-family: var(--font-serif);
  font-size: 15.5px;
  color: var(--ink);
  letter-spacing: 0.01em;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  transition: color 0.3s var(--ease);
}

.notice-item:hover .title {
  color: var(--primary);
}

.meta {
  font-size: 11.5px;
  color: #b6ae9f;
  letter-spacing: 0.1em;
}

.arrow {
  font-size: 15px;
  color: #cdc4b6;
  transform: translateX(-4px);
  opacity: 0.4;
  transition: all 0.35s var(--ease);
}

.notice-item:hover .arrow {
  opacity: 1;
  transform: translateX(0);
  color: var(--primary);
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
  margin-top: 34px;
}

.pager button {
  padding: 8px 20px;
  border: 1px solid var(--border);
  background: #fff;
  border-radius: var(--radius-pill);
  font-size: 13px;
  transition: all 0.3s var(--ease);
}

.pager button:hover:not(:disabled) {
  border-color: var(--primary);
  color: var(--primary);
}

.pager button:disabled {
  opacity: 0.45;
  cursor: not-allowed;
}

.page-info {
  font-size: 13px;
  color: var(--text-muted);
  letter-spacing: 0.06em;
}
</style>
