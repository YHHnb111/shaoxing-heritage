<template>
  <div>
    <div class="page-banner">
      <h2>非遗影像</h2>
      <p>用镜头记录非遗之美</p>
    </div>

    <div class="container content">
      <div class="cat-tabs">
        <button :class="{ active: !query.categoryId }" @click="selectCategory(null)">全部</button>
        <button v-for="c in categories" :key="c.id"
                :class="{ active: query.categoryId === c.id }"
                @click="selectCategory(c.id)">{{ c.name }}</button>
      </div>

      <div class="grid">
        <router-link v-for="v in list" :key="v.id"
                     :to="`/video/${v.id}`" class="card">
          <div class="cover">
            <img :src="v.coverImage || defaultImg" :alt="v.title" />
            <span class="play">▶</span>
            <span class="duration">{{ v.duration }}</span>
          </div>
          <div class="body">
            <h4>{{ v.title }}</h4>
            <p class="meta">播放 {{ v.viewCount || 0 }}</p>
          </div>
        </router-link>
      </div>

      <div v-if="!loading && !list.length" class="empty">暂无视频</div>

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
import { videoPage } from '../../api/video'
import { videoCategoryList } from '../../api/video-category'

const defaultImg = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="400" height="230"><rect width="100%" height="100%" fill="%23333"/><text x="50%" y="50%" font-size="18" fill="%23999" text-anchor="middle">暂无封面</text></svg>'

const loading = ref(false)
const list = ref([])
const total = ref(0)
const categories = ref([])
const query = reactive({ current: 1, size: 8, categoryId: null })
const totalPages = computed(() => Math.ceil(total.value / query.size))

async function loadData() {
  loading.value = true
  try {
    const res = await videoPage(query)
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

function changePage(p) {
  query.current = p
  loadData()
  window.scrollTo({ top: 200, behavior: 'smooth' })
}

onMounted(() => {
  loadData()
  videoCategoryList().then((r) => categories.value = r.data)
})
</script>

<style scoped>
.content {
  padding: 32px 0 50px;
}

.cat-tabs {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
  margin-bottom: 26px;
}

.cat-tabs button {
  padding: 7px 18px;
  border: 1px solid var(--border);
  background: #fff;
  border-radius: 20px;
  color: var(--text-light);
}

.cat-tabs button.active {
  background: var(--primary);
  border-color: var(--primary);
  color: #fff;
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

.cover {
  position: relative;
}

.cover img {
  width: 100%;
  height: 180px;
  object-fit: cover;
}

.play {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 44px;
  height: 44px;
  background: rgba(0, 0, 0, 0.5);
  color: #fff;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 16px;
}

.duration {
  position: absolute;
  bottom: 8px;
  right: 8px;
  background: rgba(0, 0, 0, 0.7);
  color: #fff;
  font-size: 12px;
  padding: 2px 8px;
  border-radius: 4px;
}

.body {
  padding: 14px;
}

.body h4 {
  font-size: 15px;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.meta {
  color: var(--text-muted);
  font-size: 12px;
  margin-top: 6px;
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
/* ===== 视觉增强：朱砂 · 鎏金 · 墨纸 ===== */
.grid {
  gap: 26px;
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
  box-shadow: 0 28px 48px -34px rgba(28, 24, 20, 0.62);
}

.cover {
  overflow: hidden;
}

.cover img {
  height: 186px;
  transition: transform 0.6s var(--ease);
}

.card:hover .cover img {
  transform: scale(1.05);
}

.play {
  width: 52px;
  height: 52px;
  background: rgba(255, 255, 255, 0.92);
  color: var(--primary);
  box-shadow: 0 0 0 6px rgba(255, 255, 255, 0.22);
  font-size: 17px;
  transition: all 0.35s var(--ease);
}

.card:hover .play {
  background: #fff;
  transform: translate(-50%, -50%) scale(1.08);
}

.duration {
  border-radius: var(--radius-pill);
  background: rgba(20, 32, 42, 0.72);
  backdrop-filter: blur(4px);
  font-size: 11.5px;
  letter-spacing: 0.04em;
  padding: 3px 10px;
}
</style>
