<template>
  <div>
    <div class="page-banner">
      <h2>站内搜索</h2>
      <p>一次检索非遗项目、传承人、活动、商品与影像</p>
    </div>

    <div class="container content">
      <div class="search-bar">
        <input v-model="keyword" placeholder="输入关键词，如：黄酒、越剧、乌篷船"
               @keyup.enter="doSearch" />
        <button @click="doSearch">搜索</button>
      </div>

      <div v-if="!keyword" class="empty-state">
        <p class="empty-label">热门搜索</p>
        <div class="chips">
          <button v-for="w in hotWords" :key="w" class="chip" @click="quickSearch(w)">{{ w }}</button>
        </div>
        <div class="scope">
          <span class="scope-label">一次检索</span>
          <em>非遗项目</em>
          <em>非遗传承人</em>
          <em>文化活动</em>
          <em>非遗好物</em>
          <em>非遗影像</em>
        </div>
      </div>

      <div v-else-if="!loading && result.total === 0" class="tip">
        没有找到与「{{ result.keyword }}」相关的内容，换个词试试
      </div>

      <template v-else>
        <p class="summary">共找到 <b>{{ result.total }}</b> 条与「{{ result.keyword }}」相关的内容</p>

        <!-- 非遗项目 -->
        <section v-if="result.heritage.length" class="group">
          <div class="group-head">
            <h3>非遗项目</h3>
            <router-link :to="`/heritage?name=${encodeURIComponent(keyword)}`" class="more">查看全部</router-link>
          </div>
          <div class="card-grid">
            <router-link v-for="item in result.heritage" :key="item.id"
                         :to="`/heritage/${item.id}`" class="card">
              <div class="cover"><img :src="item.coverImage || defaultImg" :alt="item.name" loading="lazy" /></div>
              <div class="body">
                <h4>{{ item.name }}</h4>
                <p>{{ item.description }}</p>
                <span class="tag">{{ item.level }}</span>
              </div>
            </router-link>
          </div>
        </section>

        <!-- 传承人 -->
        <section v-if="result.inheritor.length" class="group">
          <div class="group-head"><h3>非遗传承人</h3></div>
          <div class="person-grid">
            <router-link v-for="p in result.inheritor" :key="p.id"
                         :to="`/inheritor/${p.id}`" class="person">
              <img :src="p.avatar || defaultAvatar" :alt="p.name" loading="lazy" />
              <h4>{{ p.name }}</h4>
              <p>{{ p.level }}</p>
            </router-link>
          </div>
        </section>

        <!-- 活动 -->
        <section v-if="result.activity.length" class="group">
          <div class="group-head"><h3>文化活动</h3></div>
          <ul class="row-list">
            <li v-for="a in result.activity" :key="a.id">
              <router-link :to="`/activity/${a.id}`">
                <span class="row-title">{{ a.title }}</span>
                <span class="row-meta">{{ (a.startTime || '').slice(0, 10) }}</span>
              </router-link>
            </li>
          </ul>
        </section>

        <!-- 商品 -->
        <section v-if="result.product.length" class="group">
          <div class="group-head"><h3>非遗好物</h3></div>
          <div class="card-grid">
            <router-link v-for="g in result.product" :key="g.id"
                         :to="`/product/${g.id}`" class="card">
              <div class="cover"><img :src="g.coverImage || defaultImg" :alt="g.name" loading="lazy" /></div>
              <div class="body">
                <h4>{{ g.name }}</h4>
                <p class="price">¥{{ g.price }}</p>
              </div>
            </router-link>
          </div>
        </section>

        <!-- 影像 -->
        <section v-if="result.video.length" class="group">
          <div class="group-head"><h3>非遗影像</h3></div>
          <div class="card-grid">
            <router-link v-for="v in result.video" :key="v.id"
                         :to="`/video/${v.id}`" class="card">
              <div class="cover"><img :src="v.coverImage || defaultImg" :alt="v.title" loading="lazy" /></div>
              <div class="body">
                <h4>{{ v.title }}</h4>
                <p>{{ v.duration }}</p>
              </div>
            </router-link>
          </div>
        </section>
      </template>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, watch, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { globalSearch } from '../../api/search'

const route = useRoute()
const router = useRouter()

const defaultImg = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="400" height="240"><rect width="100%" height="100%" fill="%23ddd"/><text x="50%" y="50%" font-size="18" fill="%23999" text-anchor="middle">暂无图片</text></svg>'
const defaultAvatar = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="120" height="120"><rect width="100%" height="100%" fill="%23d8c9b0"/><text x="50%" y="55%" font-size="40" fill="%23fff" text-anchor="middle">人</text></svg>'

const keyword = ref(route.query.q || '')
const loading = ref(false)
const result = reactive({
  keyword: '',
  total: 0,
  heritage: [],
  inheritor: [],
  activity: [],
  product: [],
  video: []
})

async function load(kw) {
  if (!kw) {
    Object.assign(result, { keyword: '', total: 0, heritage: [], inheritor: [], activity: [], product: [], video: [] })
    return
  }
  loading.value = true
  try {
    const r = await globalSearch(kw, 6)
    Object.assign(result, r.data)
  } finally {
    loading.value = false
  }
}

function doSearch() {
  const kw = keyword.value.trim()
  router.replace({ path: '/search', query: kw ? { q: kw } : {} })
  load(kw)
}

const hotWords = ['黄酒', '越剧', '乌篷船', '宣卷', '莲花落', '花雕']

function quickSearch(word) {
  keyword.value = word
  doSearch()
}

watch(() => route.query.q, (v) => {
  if (v !== undefined && v !== keyword.value) {
    keyword.value = v || ''
    load(v || '')
  }
})

onMounted(() => load(keyword.value))
</script>

<style scoped>
.content {
  padding: 32px 0 50px;
}

.search-bar {
  display: flex;
  align-items: center;
  max-width: 680px;
  margin: 0 auto 10px;
  background: #fff;
  border: 1px solid var(--border);
  border-radius: var(--radius-pill);
  padding: 6px 6px 6px 26px;
  box-shadow: 0 22px 46px -38px rgba(28, 24, 20, 0.6);
  transition: all 0.35s var(--ease);
}

.search-bar:focus-within {
  border-color: var(--gold);
  box-shadow: 0 24px 50px -34px rgba(201, 160, 99, 0.75);
}

.search-bar input {
  flex: 1;
  padding: 12px 8px;
  border: none;
  outline: none;
  background: transparent;
  font-size: 15px;
  color: var(--text);
  letter-spacing: 0.01em;
}

.search-bar input::placeholder {
  color: #b6ae9f;
}

.search-bar button {
  padding: 13px 32px;
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  color: #fff;
  border: none;
  border-radius: var(--radius-pill);
  font-size: 14px;
  letter-spacing: 0.18em;
  transition: all 0.3s var(--ease);
}

.search-bar button:hover {
  filter: brightness(1.06);
}

.empty-state {
  padding: 40px 0 20px;
  text-align: center;
}

.empty-label {
  font-size: 12.5px;
  color: #a9a196;
  letter-spacing: 0.16em;
  margin-bottom: 16px;
}

.chips {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 10px;
}

.chip {
  padding: 8px 20px;
  background: #fff;
  border: 1px solid var(--border);
  border-radius: var(--radius-pill);
  font-size: 13px;
  color: var(--text-light);
  cursor: pointer;
  transition: all 0.3s var(--ease);
}

.chip:hover {
  border-color: var(--primary);
  color: var(--primary);
  transform: translateY(-2px);
  box-shadow: 0 12px 24px -20px rgba(122, 27, 27, 0.8);
}

.scope {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  align-items: center;
  gap: 10px;
  margin-top: 46px;
  padding-top: 30px;
  border-top: 1px solid var(--border-light);
  max-width: 680px;
  margin-left: auto;
  margin-right: auto;
}

.scope-label {
  font-size: 12.5px;
  color: #a9a196;
  letter-spacing: 0.1em;
  margin-right: 4px;
}

.scope em {
  font-style: normal;
  font-size: 12.5px;
  color: var(--text-muted);
  padding: 7px 16px;
  border-radius: var(--radius-pill);
  background: #fff;
  border: 1px solid var(--border-light);
}

.tip {
  text-align: center;
  color: var(--text-muted);
  padding: 60px 0;
}

.summary {
  text-align: center;
  color: var(--text-light);
  margin: 22px 0 8px;
}

.summary b {
  color: var(--primary);
}

.group {
  margin-top: 34px;
}

.group-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;
}

.group-head h3 {
  font-size: 20px;
}

.more {
  color: var(--text-muted);
  font-size: 13px;
}

.card-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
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
  height: 160px;
  object-fit: cover;
}

.body {
  padding: 12px 14px;
}

.body h4 {
  font-size: 15px;
  margin-bottom: 6px;
}

.body p {
  font-size: 13px;
  color: var(--text-muted);
  height: 38px;
  overflow: hidden;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
}

.price {
  color: var(--primary);
  font-weight: 600;
}

.tag {
  display: inline-block;
  margin-top: 8px;
  font-size: 12px;
  color: var(--gold);
}

.person-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
}

.person {
  background: #fff;
  border-radius: var(--radius);
  padding: 20px;
  text-align: center;
  box-shadow: var(--shadow);
}

.person img {
  width: 96px;
  height: 96px;
  border-radius: 50%;
  object-fit: cover;
  margin: 0 auto 12px;
}

.person h4 {
  font-size: 15px;
}

.person p {
  font-size: 12px;
  color: var(--text-muted);
  margin-top: 4px;
}

.row-list li {
  border-bottom: 1px dashed var(--border);
}

.row-list a {
  display: flex;
  justify-content: space-between;
  padding: 12px 0;
  gap: 12px;
}

.row-title {
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.row-meta {
  color: var(--text-muted);
  font-size: 13px;
  white-space: nowrap;
}

@media (max-width: 1024px) {
  .card-grid,
  .person-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 640px) {
  .card-grid,
  .person-grid {
    grid-template-columns: 1fr;
  }
}
/* ===== 视觉增强 ===== */
.summary {
  font-size: 13.5px;
  margin: 26px 0 6px;
}

.group-head h3 {
  position: relative;
  padding-left: 15px;
  font-family: var(--font-serif);
  font-size: 19px;
  letter-spacing: 0.03em;
  color: var(--ink);
}

.group-head h3::before {
  content: '';
  position: absolute;
  left: 0;
  top: 50%;
  transform: translateY(-50%);
  width: 3px;
  height: 15px;
  border-radius: 2px;
  background: linear-gradient(180deg, var(--primary), var(--gold));
}

.more {
  padding: 5px 14px;
  border: 1px solid var(--border);
  border-radius: var(--radius-pill);
  font-size: 12.5px;
  transition: all 0.3s var(--ease);
}

.more:hover {
  border-color: var(--primary);
  color: var(--primary);
}

.card {
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: 0 14px 30px -28px rgba(28, 24, 20, 0.55);
  transition: all 0.4s var(--ease);
}

.card:hover {
  transform: translateY(-6px);
  border-color: rgba(201, 160, 99, 0.42);
  box-shadow: 0 26px 46px -34px rgba(28, 24, 20, 0.6);
}

.body h4 {
  font-family: var(--font-serif);
  font-size: 15.5px;
  color: var(--ink);
}

.person {
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: 0 14px 30px -28px rgba(28, 24, 20, 0.55);
  transition: all 0.4s var(--ease);
}

.person:hover {
  transform: translateY(-6px);
  border-color: rgba(201, 160, 99, 0.42);
}

.person img {
  box-shadow: 0 0 0 1px rgba(201, 160, 99, 0.5), 0 0 0 5px rgba(201, 160, 99, 0.12);
}

.row-list li {
  border-bottom: 1px solid var(--border-light);
}

.row-list a {
  padding: 15px 12px;
  border-radius: var(--radius);
  transition: all 0.3s var(--ease);
}

.row-list a:hover {
  background: #fff;
  transform: translateX(4px);
}

.row-title {
  color: var(--ink);
}
</style>
