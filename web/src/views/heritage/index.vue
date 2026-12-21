<template>
  <div>
    <div class="page-banner">
      <h2>非遗项目</h2>
      <p>探寻绍兴大地的文化瑰宝</p>
    </div>

    <div class="container content">
      <!-- 筛选栏 -->
      <div class="filter-bar">
        <div class="cat-tabs">
          <button :class="{ active: !query.categoryId }" @click="selectCategory(null)">全部</button>
          <button v-for="c in categories" :key="c.id"
                  :class="{ active: query.categoryId === c.id }"
                  @click="selectCategory(c.id)">{{ c.name }}</button>
        </div>
        <div class="search-area">
          <select v-model="query.level" class="sort-select" @change="onLevel">
            <option value="">全部级别</option>
            <option value="国家级非物质文化遗产">国家级</option>
            <option value="浙江省级非物质文化遗产">省级</option>
          </select>
          <select v-model="query.sort" class="sort-select" @change="onSort">
            <option value="latest">最新发布</option>
            <option value="hot">最多浏览</option>
            <option value="name">按名称排序</option>
          </select>
          <div class="search-box">
            <input v-model="query.name" placeholder="搜索项目名称" @keyup.enter="onSearch" />
            <button @click="onSearch">搜索</button>
          </div>
        </div>
      </div>

      <!-- 卡片网格 -->
      <div v-loading="loading" class="grid">
        <router-link v-for="item in list" :key="item.id"
                     :to="`/heritage/${item.id}`" class="card">
          <div class="cover">
            <img :src="item.coverImage || defaultImg" :alt="item.name" />
          </div>
          <div class="body">
            <h4>{{ item.name }}</h4>
            <p class="desc">{{ item.description || '暂无简介' }}</p>
            <div class="meta">
              <span>{{ item.level || '非遗' }}</span>
              <span>浏览 {{ item.viewCount || 0 }}</span>
            </div>
          </div>
        </router-link>
      </div>

      <div v-if="!loading && !list.length" class="empty">没有找到相关非遗项目</div>

      <!-- 分页 -->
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
import { heritagePage } from '../../api/heritage'
import { categoryList } from '../../api/category'

const defaultImg = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="400" height="240"><rect width="100%" height="100%" fill="%23ddd"/><text x="50%" y="50%" font-size="18" fill="%23999" text-anchor="middle">暂无图片</text></svg>'

const loading = ref(false)
const list = ref([])
const total = ref(0)
const categories = ref([])
const query = reactive({ current: 1, size: 12, name: '', categoryId: null, level: '', sort: 'latest' })

const totalPages = computed(() => Math.ceil(total.value / query.size))

async function loadData() {
  loading.value = true
  try {
    const res = await heritagePage(query)
    list.value = res.data.records
    total.value = res.data.total
  } finally {
    loading.value = false
  }
}

function selectCategory(id) {
  query.categoryId = id
  query.current = 1
  loadData()
}

function onSearch() {
  query.current = 1
  loadData()
}

function onLevel() {
  query.current = 1
  loadData()
}

function onSort() {
  query.current = 1
  loadData()
}

function changePage(p) {
  query.current = p
  loadData()
  window.scrollTo({ top: 200, behavior: 'smooth' })
}

onMounted(() => {
  loadData()
  categoryList().then((r) => categories.value = r.data)
})
</script>

<style scoped>
.content {
  padding: 32px 0 50px;
}

.filter-bar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 14px;
  margin-bottom: 26px;
  padding-bottom: 18px;
  border-bottom: 1px solid var(--border);
}

.cat-tabs {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.cat-tabs button {
  padding: 7px 18px;
  border: 1px solid var(--border);
  background: #fff;
  border-radius: 20px;
  color: var(--text-light);
  transition: all 0.2s;
}

.cat-tabs button.active {
  background: var(--primary);
  border-color: var(--primary);
  color: #fff;
}

.search-box {
  display: flex;
}

.search-area {
  display: flex;
  align-items: center;
  gap: 10px;
}

.sort-select {
  padding: 8px 10px;
  border: 1px solid var(--border);
  border-radius: 6px;
  background: #fff;
  color: var(--text-light);
  outline: none;
}

.search-box input {
  width: 200px;
  padding: 8px 12px;
  border: 1px solid var(--border);
  border-radius: 6px 0 0 6px;
  outline: none;
}

.search-box button {
  padding: 8px 18px;
  background: var(--primary);
  color: #fff;
  border: none;
  border-radius: 0 6px 6px 0;
}

.grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 22px;
  min-height: 200px;
}

.card {
  background: #fff;
  border-radius: var(--radius);
  overflow: hidden;
  box-shadow: var(--shadow);
  transition: all 0.25s;
}

.card:hover {
  transform: translateY(-4px);
  box-shadow: var(--shadow-hover);
}

.cover img {
  width: 100%;
  height: 180px;
  object-fit: cover;
}

.body {
  padding: 14px;
}

.body h4 {
  font-size: 16px;
  margin-bottom: 8px;
}

.desc {
  color: var(--text-muted);
  font-size: 13px;
  height: 40px;
  overflow: hidden;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.meta {
  display: flex;
  justify-content: space-between;
  margin-top: 10px;
  font-size: 12px;
  color: var(--gold);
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

.page-info {
  color: var(--text-light);
}

/* ---------- 视觉增强 ---------- */
.content {
  padding: 40px 0 64px;
}

.filter-bar {
  border-bottom: 1px solid var(--border-light);
  padding-bottom: 20px;
  margin-bottom: 30px;
}

.cat-tabs {
  gap: 10px;
}

.cat-tabs button {
  padding: 8px 20px;
  border-color: var(--border-light);
  border-radius: var(--radius-pill);
  font-size: 13.5px;
}

.cat-tabs button:hover {
  border-color: var(--primary);
  color: var(--primary);
}

.cat-tabs button.active {
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  border-color: transparent;
  box-shadow: 0 10px 20px -14px rgba(122, 27, 27, 0.9);
}

.sort-select {
  padding: 9px 16px;
  border-radius: var(--radius-pill);
  border-color: var(--border-light);
  font-size: 13.5px;
  cursor: pointer;
}

.search-box {
  border: 1px solid var(--border-light);
  border-radius: var(--radius-pill);
  overflow: hidden;
  background: #fff;
  transition: border-color 0.25s var(--ease), box-shadow 0.25s var(--ease);
}

.search-box:focus-within {
  border-color: var(--gold);
  box-shadow: 0 8px 20px -14px rgba(201, 160, 99, 0.9);
}

.search-box input {
  width: 190px;
  padding: 10px 16px;
  border: none;
  background: transparent;
}

.search-box button {
  border: none;
  border-radius: 0;
  padding: 10px 22px;
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  letter-spacing: 0.1em;
}

.grid {
  gap: 26px;
}

.card {
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-sm);
}

.card:hover {
  transform: translateY(-6px);
  box-shadow: var(--shadow-hover);
  border-color: var(--gold-20);
}

.cover {
  overflow: hidden;
}

.cover img {
  height: 190px;
  transition: transform 0.7s var(--ease);
}

.card:hover .cover img {
  transform: scale(1.06);
}

.body {
  padding: 18px 18px 20px;
}

.body h4 {
  font-family: var(--font-serif);
  font-size: 17px;
  letter-spacing: 0.04em;
  color: var(--ink);
}

.desc {
  font-size: 13px;
  line-height: 1.7;
}

.meta {
  margin-top: 12px;
  padding-top: 10px;
  border-top: 1px dashed var(--border-light);
  font-size: 12px;
  color: var(--text-muted);
}

.meta span:first-child {
  color: var(--primary);
}

.pager button {
  padding: 8px 22px;
  border-color: var(--border-light);
  border-radius: var(--radius-pill);
  transition: all 0.25s var(--ease);
}

.pager button:hover:not(:disabled) {
  border-color: var(--primary);
  color: var(--primary);
}
</style>
