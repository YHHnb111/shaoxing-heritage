<template>
  <div class="map-page">
    <section class="map-hero">
      <div class="container">
        <span class="eyebrow">DIGITAL ATLAS · 数字图谱</span>
        <h1>绍兴非遗数字地图</h1>
        <p class="sub">以六区县为坐标，把散落在水乡的技艺、声腔与节令，串成一张可读可查的文化地理图</p>
        <div class="hero-stats">
          <div class="stat">
            <b>6</b>
            <span>区县</span>
          </div>
          <div class="stat">
            <b>{{ heritages.length }}</b>
            <span>非遗项目</span>
          </div>
          <div class="stat">
            <b>{{ activities.length }}</b>
            <span>文化活动</span>
          </div>
          <div class="stat">
            <b>{{ covered }}</b>
            <span>已覆盖区县</span>
          </div>
        </div>
      </div>
    </section>

    <div class="container body">
      <div class="toolbar">
        <div class="layers">
          <button :class="['layer', { on: layer === 'heritage' }]" @click="switchLayer('heritage')">
            非遗项目
          </button>
          <button :class="['layer', { on: layer === 'activity' }]" @click="switchLayer('activity')">
            文化活动
          </button>
        </div>
        <div class="cats">
          <button :class="['chip', { on: !categoryId }]" @click="categoryId = ''">全部类别</button>
          <button
            v-for="c in categories"
            :key="c.id"
            :class="['chip', { on: categoryId === c.id }]"
            @click="categoryId = c.id"
          >
            {{ c.name }}
          </button>
        </div>
      </div>

      <div class="grid">
        <div class="map-card">
          <ShaoxingMap :counts="counts" :active="active" @select="toggleRegion" />
          <div class="map-legend">
            <span class="lg-title">图例</span>
            <span class="lg-item"><i class="dot"></i>{{ layer === 'heritage' ? '非遗项目数' : '文化活动数' }}</span>
            <span class="lg-item"><i class="dot on"></i>当前选中</span>
            <span class="lg-note">点击区县可筛选，再次点击取消</span>
          </div>
        </div>

        <aside class="panel">
          <template v-if="active">
            <div class="panel-head">
              <span class="seal">{{ active.slice(0, 1) }}</span>
              <div>
                <h2>{{ active }}</h2>
                <p class="tagline">{{ taglines[active] }}</p>
              </div>
              <button class="reset" @click="active = ''">全部</button>
            </div>

            <div class="panel-stats">
              <div>
                <b>{{ regionHeritages.length }}</b>
                <span>非遗项目</span>
              </div>
              <div>
                <b>{{ regionActivities.length }}</b>
                <span>文化活动</span>
              </div>
            </div>

            <div v-if="regionHeritages.length" class="block">
              <h3 class="block-title">收录项目</h3>
              <div class="item-list">
                <router-link
                  v-for="h in regionHeritages"
                  :key="h.id"
                  :to="`/heritage/${h.id}`"
                  class="item"
                >
                  <img :src="h.coverImage || defaultImg" :alt="h.name" />
                  <div class="item-main">
                    <span class="item-name">{{ h.name }}</span>
                    <span class="item-meta">{{ levelShort(h.level) }}</span>
                  </div>
                  <span class="go">→</span>
                </router-link>
              </div>
            </div>

            <div v-if="regionActivities.length" class="block">
              <h3 class="block-title">文化活动</h3>
              <div class="item-list">
                <router-link
                  v-for="a in regionActivities"
                  :key="a.id"
                  :to="`/activity/${a.id}`"
                  class="item act"
                >
                  <div class="item-main">
                    <span class="item-name">{{ a.title }}</span>
                    <span class="item-meta">{{ a.location }}</span>
                  </div>
                  <span class="go">→</span>
                </router-link>
              </div>
            </div>

            <div v-if="!regionHeritages.length && !regionActivities.length" class="empty">
              <span class="empty-seal">遗</span>
              <p>该区县暂未收录展示条目</p>
              <router-link to="/heritage" class="btn-line">去非遗项目看看</router-link>
            </div>
          </template>

          <template v-else>
            <div class="panel-head plain">
              <div>
                <h2>六区县速览</h2>
                <p class="tagline">按收录量排列，点击任一区县展开</p>
              </div>
            </div>
            <div class="rank">
              <button
                v-for="r in ranked"
                :key="r.name"
                class="rank-row"
                @click="active = r.name"
              >
                <span class="rank-name">{{ r.name }}</span>
                <span class="rank-bar"><i :style="{ width: r.pct + '%' }"></i></span>
                <span class="rank-num">{{ r.count }}</span>
              </button>
            </div>
            <div class="note">
              <p>数据来自平台非遗档案库，区县归属依据项目申报地整理；「绍兴市」本级项目计入越城区。</p>
            </div>
          </template>
        </aside>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import ShaoxingMap from '../../components/ShaoxingMap.vue'
import { heritagePage } from '../../api/heritage'
import { activityPage } from '../../api/activity'
import { categoryList } from '../../api/category'

const route = useRoute()

const defaultImg =
  'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="80" height="80"><rect width="100%" height="100%" fill="%23eae3d6"/></svg>'

const REGIONS = ['越城区', '柯桥区', '上虞区', '诸暨市', '嵊州市', '新昌县']

const taglines = {
  越城区: '古城核心 · 黄酒与石桥的故乡',
  柯桥区: '水乡社戏 · 曲艺与莲歌的渊薮',
  上虞区: '青瓷之源 · 孝德与越窑的旧地',
  诸暨市: '西施故里 · 珍珠与乱弹之乡',
  嵊州市: '越剧之乡 · 百年声腔的原点',
  新昌县: '调腔故地 · 山水与佛韵的交汇'
}

const heritages = ref([])
const activities = ref([])
const categories = ref([])
const layer = ref('heritage')
const categoryId = ref('')
const active = ref('')

function regionKey(text) {
  const t = text || ''
  if (t.includes('柯桥') || t.includes('柯岩')) return '柯桥区'
  if (t.includes('上虞')) return '上虞区'
  if (t.includes('诸暨')) return '诸暨市'
  if (t.includes('嵊州')) return '嵊州市'
  if (t.includes('新昌')) return '新昌县'
  return '越城区'
}

function levelShort(level) {
  if (!level) return '非遗项目'
  if (level.includes('国家')) return '国家级'
  if (level.includes('省')) return '省级'
  if (level.includes('市')) return '市级'
  return level
}

const filteredHeritages = computed(() =>
  categoryId.value ? heritages.value.filter((h) => h.categoryId === categoryId.value) : heritages.value
)

const counts = computed(() => {
  const map = {}
  REGIONS.forEach((r) => (map[r] = 0))
  if (layer.value === 'heritage') {
    filteredHeritages.value.forEach((h) => {
      const k = regionKey(h.region)
      map[k] = (map[k] || 0) + 1
    })
  } else {
    activities.value.forEach((a) => {
      const k = regionKey(a.location)
      map[k] = (map[k] || 0) + 1
    })
  }
  return map
})

const covered = computed(() => Object.values(counts.value).filter((n) => n > 0).length)

const ranked = computed(() => {
  const max = Math.max(1, ...Object.values(counts.value))
  return REGIONS.map((name) => ({
    name,
    count: counts.value[name] || 0,
    pct: Math.round(((counts.value[name] || 0) / max) * 100)
  })).sort((a, b) => b.count - a.count)
})

const regionHeritages = computed(() =>
  heritages.value.filter((h) => regionKey(h.region) === active.value)
)

const regionActivities = computed(() =>
  activities.value.filter((a) => regionKey(a.location) === active.value)
)

function toggleRegion(name) {
  active.value = active.value === name ? '' : name
}

function switchLayer(v) {
  layer.value = v
  if (v === 'activity') categoryId.value = ''
}

onMounted(async () => {
  const [h, a, c] = await Promise.all([
    heritagePage({ current: 1, size: 100 }),
    activityPage({ current: 1, size: 100 }),
    categoryList()
  ])
  heritages.value = h.data?.records || []
  activities.value = (a.data?.records || []).filter((x) => x.status === 1)
  categories.value = c.data || []

  const r = route.query.region
  if (r && REGIONS.includes(r)) active.value = r
})
</script>

<style scoped>
.map-page {
  padding-bottom: 64px;
}

/* ---- 顶部 ---- */
.map-hero {
  position: relative;
  padding: 66px 0 58px;
  color: #fff;
  background: radial-gradient(ellipse 62% 130% at 84% 0%, rgba(201, 160, 99, 0.26), transparent 60%),
    linear-gradient(118deg, #16110f 0%, #331215 52%, #6a1a1c 100%);
  overflow: hidden;
}

.map-hero::after {
  content: '';
  position: absolute;
  inset: 0;
  background-image: repeating-linear-gradient(45deg, rgba(255, 255, 255, 0.028) 0 1px, transparent 1px 9px);
  pointer-events: none;
}

.map-hero .container {
  position: relative;
  z-index: 1;
}

.eyebrow {
  display: inline-block;
  font-size: 11px;
  letter-spacing: 0.32em;
  color: rgba(227, 196, 141, 0.82);
  margin-bottom: 16px;
}

.map-hero h1 {
  font-family: var(--font-serif);
  font-size: 40px;
  letter-spacing: 0.16em;
  font-weight: 600;
}

.map-hero .sub {
  margin-top: 14px;
  max-width: 560px;
  font-size: 13.5px;
  line-height: 2;
  letter-spacing: 0.04em;
  color: rgba(255, 255, 255, 0.64);
}

.hero-stats {
  display: flex;
  gap: 46px;
  margin-top: 30px;
}

.stat b {
  display: block;
  font-family: var(--font-serif);
  font-size: 30px;
  letter-spacing: 0.04em;
  color: #fdf6e9;
}

.stat span {
  font-size: 11.5px;
  letter-spacing: 0.2em;
  color: rgba(255, 255, 255, 0.5);
}

/* ---- 工具条 ---- */
.body {
  margin-top: -26px;
  position: relative;
  z-index: 2;
}

.toolbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  flex-wrap: wrap;
  padding: 14px 20px;
  background: rgba(255, 255, 255, 0.94);
  border: 1px solid var(--border-light);
  border-radius: var(--radius-pill);
  box-shadow: 0 20px 40px -38px rgba(28, 24, 20, 0.7);
  backdrop-filter: blur(10px);
}

.layers {
  display: inline-flex;
  padding: 4px;
  gap: 4px;
  background: var(--bg);
  border-radius: var(--radius-pill);
}

.layer {
  padding: 8px 20px;
  border: none;
  background: transparent;
  border-radius: var(--radius-pill);
  font-size: 13px;
  color: var(--text-light);
  cursor: pointer;
  transition: all 0.32s var(--ease);
}

.layer:hover {
  color: var(--primary);
}

.layer.on {
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  color: #fff;
  box-shadow: 0 10px 22px -16px rgba(122, 27, 27, 0.9);
}

.cats {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.chip {
  padding: 6px 14px;
  border: 1px solid var(--border-light);
  background: #fff;
  border-radius: var(--radius-pill);
  font-size: 12.5px;
  color: var(--text-light);
  cursor: pointer;
  transition: all 0.3s var(--ease);
}

.chip:hover {
  border-color: rgba(201, 160, 99, 0.6);
  color: var(--ink);
}

.chip.on {
  border-color: rgba(156, 43, 43, 0.4);
  background: rgba(156, 43, 43, 0.06);
  color: var(--primary);
  font-weight: 600;
}

/* ---- 主体 ---- */
.grid {
  display: grid;
  grid-template-columns: 1fr 396px;
  gap: 22px;
  margin-top: 22px;
  align-items: start;
}

.map-card {
  position: relative;
  padding: 10px 12px 0;
  background: linear-gradient(170deg, #fffefb, #f8f4ec);
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: 0 26px 56px -52px rgba(28, 24, 20, 0.8);
  min-height: 560px;
  display: flex;
  flex-direction: column;
}

.map-card > :deep(.sx-map) {
  height: 520px;
}

.map-legend {
  display: flex;
  align-items: center;
  gap: 18px;
  padding: 12px 8px 14px;
  margin-top: 4px;
  border-top: 1px solid var(--border-light);
  font-size: 11.5px;
  color: #9c968c;
  letter-spacing: 0.06em;
}

.lg-title {
  color: var(--ink);
  font-weight: 600;
}

.lg-item {
  display: inline-flex;
  align-items: center;
  gap: 7px;
}

.lg-item .dot {
  width: 9px;
  height: 9px;
  border-radius: 50%;
  background: #fffdf9;
  border: 1.4px solid rgba(156, 43, 43, 0.55);
}

.lg-item .dot.on {
  background: #fff8ee;
  border-color: #e3c48d;
  box-shadow: 0 0 0 4px rgba(201, 160, 99, 0.16);
}

.lg-note {
  margin-left: auto;
  color: #b6ae9f;
}

/* ---- 右侧面板 ---- */
.panel {
  display: flex;
  flex-direction: column;
  padding: 24px 24px 26px;
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: 0 26px 56px -52px rgba(28, 24, 20, 0.7);
  min-height: 560px;
}

.panel-head {
  display: flex;
  align-items: center;
  gap: 14px;
  padding-bottom: 18px;
  border-bottom: 1px solid var(--border-light);
}

.panel-head.plain {
  padding-bottom: 14px;
}

.seal {
  width: 44px;
  height: 44px;
  flex: none;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 12px;
  background: linear-gradient(150deg, var(--primary-light), var(--primary-dark));
  color: #fff;
  font-family: var(--font-serif);
  font-size: 20px;
  box-shadow: 0 12px 22px -18px rgba(122, 27, 27, 0.9);
}

.panel-head h2 {
  font-family: var(--font-serif);
  font-size: 21px;
  letter-spacing: 0.1em;
  color: var(--ink);
}

.tagline {
  margin-top: 5px;
  font-size: 11.5px;
  letter-spacing: 0.06em;
  color: #a9a196;
}

.reset {
  margin-left: auto;
  padding: 5px 14px;
  border: 1px solid var(--border-light);
  background: #fff;
  border-radius: var(--radius-pill);
  font-size: 12px;
  color: var(--text-light);
  cursor: pointer;
  transition: all 0.3s var(--ease);
}

.reset:hover {
  border-color: var(--primary);
  color: var(--primary);
}

.panel-stats {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 12px;
  margin: 18px 0 20px;
}

.panel-stats div {
  padding: 14px 16px;
  background: linear-gradient(180deg, #fdfbf7, #f7f2e9);
  border: 1px solid var(--border-light);
  border-radius: var(--radius);
}

.panel-stats b {
  font-family: var(--font-serif);
  font-size: 24px;
  color: var(--primary);
}

.panel-stats span {
  display: block;
  margin-top: 3px;
  font-size: 11px;
  letter-spacing: 0.18em;
  color: #a9a196;
}

.block {
  position: relative;
  margin-bottom: 20px;
}

.block-title {
  display: flex;
  align-items: center;
  gap: 9px;
  margin-bottom: 10px;
  font-size: 12px;
  font-weight: 600;
  letter-spacing: 0.16em;
  color: var(--ink);
}

.block-title::before {
  content: '';
  width: 3px;
  height: 13px;
  border-radius: 2px;
  background: linear-gradient(180deg, var(--primary), var(--gold));
}

.item-list {
  max-height: 302px;
  overflow-y: auto;
  padding-right: 4px;
  -webkit-mask-image: linear-gradient(180deg, #000 calc(100% - 16px), transparent);
  mask-image: linear-gradient(180deg, #000 calc(100% - 16px), transparent);
}

.item-list::-webkit-scrollbar {
  width: 5px;
}

.item-list::-webkit-scrollbar-thumb {
  background: rgba(201, 160, 99, 0.4);
  border-radius: 999px;
}

.item-list::-webkit-scrollbar-track {
  background: transparent;
}

.item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 10px 10px;
  border-radius: var(--radius);
  transition: all 0.32s var(--ease);
}

.item:hover {
  background: #fbf7f1;
  transform: translateX(3px);
}

.item img {
  width: 52px;
  height: 52px;
  flex: none;
  object-fit: cover;
  border-radius: 10px;
  border: 1px solid var(--border-light);
}

.item.act {
  padding-left: 12px;
  border-left: 2px solid rgba(201, 160, 99, 0.4);
  border-radius: 0 var(--radius) var(--radius) 0;
}

.item-main {
  flex: 1;
  min-width: 0;
}

.item-name {
  display: block;
  font-family: var(--font-serif);
  font-size: 14px;
  letter-spacing: 0.03em;
  color: var(--ink);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.item-meta {
  display: block;
  margin-top: 4px;
  font-size: 11px;
  letter-spacing: 0.06em;
  color: #a9a196;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.go {
  font-size: 13px;
  color: #cdc4b6;
  transition: all 0.3s var(--ease);
}

.item:hover .go {
  color: var(--primary);
  transform: translateX(2px);
}

/* 排行 */
.rank {
  margin-top: 4px;
}

.rank-row {
  display: flex;
  align-items: center;
  gap: 12px;
  width: 100%;
  padding: 11px 8px;
  border: none;
  border-bottom: 1px dashed var(--border-light);
  background: none;
  cursor: pointer;
  transition: all 0.3s var(--ease);
}

.rank-row:last-child {
  border-bottom: none;
}

.rank-row:hover {
  padding-left: 14px;
}

.rank-name {
  width: 66px;
  flex: none;
  text-align: left;
  font-family: var(--font-serif);
  font-size: 13.5px;
  color: var(--ink);
}

.rank-bar {
  flex: 1;
  height: 6px;
  border-radius: 999px;
  background: var(--bg-deep);
  overflow: hidden;
}

.rank-bar i {
  display: block;
  height: 100%;
  border-radius: 999px;
  background: linear-gradient(90deg, rgba(201, 160, 99, 0.85), var(--primary));
  transition: width 0.6s var(--ease);
}

.rank-num {
  width: 24px;
  text-align: right;
  font-family: var(--font-serif);
  font-size: 14px;
  color: var(--primary);
}

.note {
  margin-top: auto;
  padding: 14px 16px;
  background: var(--bg);
  border-radius: var(--radius);
  font-size: 11.5px;
  line-height: 1.9;
  color: #a9a196;
}

/* 空态 */
.empty {
  padding: 40px 0 30px;
  text-align: center;
}

.empty-seal {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 54px;
  height: 54px;
  border-radius: 14px;
  background: linear-gradient(150deg, var(--primary-light), var(--primary-dark));
  color: #fff;
  font-family: var(--font-serif);
  font-size: 24px;
}

.empty p {
  margin: 14px 0 18px;
  font-size: 12.5px;
  color: #a9a196;
}

.btn-line {
  display: inline-block;
  padding: 8px 20px;
  border: 1px solid rgba(156, 43, 43, 0.35);
  border-radius: var(--radius-pill);
  font-size: 12.5px;
  color: var(--primary);
  transition: all 0.3s var(--ease);
}

.btn-line:hover {
  background: var(--primary);
  border-color: var(--primary);
  color: #fff;
}

@media (max-width: 1080px) {
  .grid {
    grid-template-columns: 1fr;
  }

  .map-card > :deep(.sx-map) {
    height: 420px;
  }

  .map-hero h1 {
    font-size: 30px;
  }

  .hero-stats {
    gap: 28px;
  }
}
</style>
