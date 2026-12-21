<template>
  <div>
    <div class="page-banner">
      <h2>非遗商城</h2>
      <p>精选非遗好物，把文化带回家</p>
    </div>

    <div class="container content">
      <div class="filter-bar">
        <div class="cat-tabs">
          <button :class="{ active: !query.categoryId }" @click="selectCategory(null)">全部</button>
          <button v-for="c in categories" :key="c.id"
                  :class="{ active: query.categoryId === c.id }"
                  @click="selectCategory(c.id)">{{ c.name }}</button>
        </div>
        <div class="search-box">
          <input v-model="query.name" placeholder="搜索商品" @keyup.enter="onSearch" />
          <button @click="onSearch">搜索</button>
        </div>
      </div>

      <div class="grid">
        <router-link v-for="g in list" :key="g.id"
                     :to="`/product/${g.id}`" class="card">
          <div class="cover">
            <img :src="g.coverImage || defaultImg" :alt="g.name" />
          </div>
          <div class="body">
            <h4>{{ g.name }}</h4>
            <div class="price-row">
              <span class="price">¥{{ g.price }}</span>
              <span class="sales">已售{{ g.sales || 0 }}</span>
            </div>
          </div>
        </router-link>
      </div>

      <div v-if="!loading && !list.length" class="empty">没有找到相关商品</div>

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
import { productPage } from '../../api/product'
import { productCategoryList } from '../../api/product-category'

const defaultImg = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="400" height="280"><rect width="100%" height="100%" fill="%23ddd"/><text x="50%" y="50%" font-size="18" fill="%23999" text-anchor="middle">暂无图片</text></svg>'

const loading = ref(false)
const list = ref([])
const total = ref(0)
const categories = ref([])
const query = reactive({ current: 1, size: 12, name: '', categoryId: null })
const totalPages = computed(() => Math.ceil(total.value / query.size))

async function loadData() {
  loading.value = true
  try {
    const res = await productPage(query)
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

function changePage(p) {
  query.current = p
  loadData()
  window.scrollTo({ top: 200, behavior: 'smooth' })
}

onMounted(() => {
  loadData()
  productCategoryList().then((r) => categories.value = r.data)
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
  height: 220px;
  object-fit: cover;
}

.body {
  padding: 14px;
}

.body h4 {
  font-size: 15px;
  height: 44px;
  overflow: hidden;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.price-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 8px;
}

.price {
  color: var(--primary);
  font-size: 19px;
  font-weight: 700;
}

.sales {
  color: var(--text-muted);
  font-size: 12px;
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
  border: none;
  background: transparent;
  padding: 10px 16px;
}

.search-box button {
  border: none;
  padding: 10px 22px;
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  letter-spacing: 0.1em;
}

.grid {
  gap: 26px;
}

.card {
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  overflow: hidden;
  box-shadow: var(--shadow-sm);
  transition: all 0.35s var(--ease);
}

.card:hover {
  transform: translateY(-6px);
  border-color: var(--gold-20);
  box-shadow: var(--shadow-hover);
}

.cover {
  overflow: hidden;
}

.cover img {
  width: 100%;
  height: 220px;
  object-fit: cover;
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
  font-size: 16.5px;
  letter-spacing: 0.03em;
  color: var(--ink);
}

.price-row {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-top: 12px;
  padding-top: 12px;
  border-top: 1px dashed var(--border-light);
}

.price {
  font-family: var(--font-serif);
  font-size: 21px;
  font-weight: 700;
  color: var(--primary);
}

.sales {
  font-size: 12px;
  color: var(--text-muted);
  letter-spacing: 0.04em;
}

.pager button {
  padding: 8px 22px;
  border-radius: var(--radius-pill);
  border-color: var(--border-light);
  transition: all 0.25s var(--ease);
}

.pager button:hover:not(:disabled) {
  border-color: var(--primary);
  color: var(--primary);
}
</style>
