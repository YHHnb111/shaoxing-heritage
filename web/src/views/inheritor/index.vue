<template>
  <div>
    <div class="page-banner">
      <h2>非遗传承人</h2>
      <p>匠心传承，守艺一生</p>
    </div>

    <div class="container content">
      <div class="filter-bar">
        <div class="filter-hint">共 <b>{{ total }}</b> 位传承人，择一走近匠心</div>
        <div class="search-box">
          <input v-model="query.name" placeholder="搜索传承人姓名" @keyup.enter="onSearch" />
          <button @click="onSearch">搜索</button>
        </div>
      </div>

      <div class="grid">
        <router-link v-for="p in list" :key="p.id"
                     :to="`/inheritor/${p.id}`" class="person">
          <img :src="p.avatar || defaultAvatar" :alt="p.name" />
          <h4>{{ p.name }}</h4>
          <p class="level">{{ p.level || '代表性传承人' }}</p>
          <p class="region">{{ p.region || '绍兴' }}</p>
        </router-link>
      </div>

      <div v-if="!loading && !list.length" class="empty">没有找到相关传承人</div>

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
import { inheritorPage } from '../../api/inheritor'

const defaultAvatar = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="120" height="120"><rect width="100%" height="100%" fill="%23d8c9b0"/><text x="50%" y="55%" font-size="40" fill="%23fff" text-anchor="middle">人</text></svg>'

const loading = ref(false)
const list = ref([])
const total = ref(0)
const query = reactive({ current: 1, size: 8, name: '' })
const totalPages = computed(() => Math.ceil(total.value / query.size))

async function loadData() {
  loading.value = true
  try {
    const res = await inheritorPage(query)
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
  grid-template-columns: repeat(4, 1fr);
  gap: 22px;
  min-height: 200px;
}

.person {
  position: relative;
  background: linear-gradient(180deg, #ffffff 0%, #fdfbf6 100%);
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  padding: 32px 18px 24px;
  text-align: center;
  box-shadow: 0 14px 30px -28px rgba(28, 24, 20, 0.55);
  transition: all 0.4s var(--ease);
}

.person::after {
  content: '';
  position: absolute;
  left: 28px;
  right: 28px;
  bottom: 0;
  height: 2px;
  background: linear-gradient(90deg, transparent, var(--gold), transparent);
  opacity: 0;
  transition: opacity 0.4s var(--ease);
}

.person:hover {
  transform: translateY(-6px);
  border-color: rgba(201, 160, 99, 0.45);
  box-shadow: 0 26px 46px -32px rgba(28, 24, 20, 0.6);
}

.person:hover::after {
  opacity: 1;
}

.person img {
  width: 96px;
  height: 96px;
  border-radius: 50%;
  object-fit: cover;
  margin: 0 auto 16px;
  box-shadow: 0 0 0 1px rgba(201, 160, 99, 0.55), 0 0 0 6px rgba(201, 160, 99, 0.12);
  transition: transform 0.45s var(--ease), box-shadow 0.45s var(--ease);
}

.person:hover img {
  transform: scale(1.05);
  box-shadow: 0 0 0 1px rgba(201, 160, 99, 0.75), 0 0 0 8px rgba(201, 160, 99, 0.16);
}

.person h4 {
  font-family: var(--font-serif);
  font-size: 19px;
  letter-spacing: 0.1em;
  color: var(--ink);
}

.level {
  display: inline-block;
  margin-top: 9px;
  padding: 3px 12px;
  border-radius: var(--radius-pill);
  background: rgba(201, 160, 99, 0.14);
  color: #96712f;
  font-size: 12px;
  letter-spacing: 0.02em;
}

.region {
  color: var(--text-muted);
  font-size: 12px;
  margin-top: 8px;
  letter-spacing: 0.04em;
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
  gap: 16px;
  margin-top: 36px;
}

.pager button {
  padding: 7px 18px;
  border: 1px solid var(--border);
  background: #fff;
  border-radius: 6px;
}

.pager button:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}
</style>
