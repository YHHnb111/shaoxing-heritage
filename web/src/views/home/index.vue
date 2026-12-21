<template>
  <div>
    <!-- 首屏 -->
    <section class="hero">
      <span class="hero-ring ring-1"></span>
      <span class="hero-ring ring-2"></span>
      <div class="hero-inner">
        <p class="hero-eyebrow">SHAOXING · INTANGIBLE CULTURAL HERITAGE</p>
        <h1>传承千年文脉<span>品味绍兴非遗</span></h1>
        <p class="hero-desc">数字化展示绍兴非物质文化遗产，让古老技艺在新时代焕发新生</p>
        <div class="hero-btns">
          <router-link to="/heritage" class="btn">探索非遗</router-link>
          <router-link to="/shop" class="btn btn-outline light">非遗商城</router-link>
        </div>
      </div>
    </section>

    <!-- 快捷入口 -->
    <div class="container">
      <div class="quick-bar">
        <router-link v-for="q in quicks" :key="q.to" :to="q.to" class="quick-item">
          <span class="quick-seal">{{ q.seal }}</span>
          <span class="quick-copy">
            <span class="quick-name">{{ q.name }}</span>
            <span class="quick-en">{{ q.en }}</span>
          </span>
        </router-link>
      </div>
    </div>

    <!-- 非遗项目 -->
    <section class="block">
      <div class="container">
        <h3 class="section-title">非遗项目</h3>
        <p class="section-sub">INTANGIBLE HERITAGE</p>
        <div class="card-grid">
          <router-link v-for="item in heritageList" :key="item.id"
                       :to="`/heritage/${item.id}`" class="card item-card">
            <div class="card-cover">
              <img :src="item.coverImage || defaultImg" :alt="item.name" />
              <span class="cover-tag">{{ levelShort(item.level) }}</span>
            </div>
            <div class="card-body">
              <h4>{{ item.name }}</h4>
              <p class="card-desc">{{ item.description || '暂无简介' }}</p>
              <span class="card-link">查看详情</span>
            </div>
          </router-link>
        </div>
        <div v-if="!heritageList.length" class="empty">暂无非遗项目，请到管理后台添加</div>
      </div>
    </section>

    <!-- 传承人 -->
    <section class="block tinted">
      <div class="container">
        <h3 class="section-title">非遗传承人</h3>
        <p class="section-sub">INHERITORS</p>
        <div class="person-grid">
          <router-link v-for="p in inheritorList" :key="p.id"
                       :to="`/inheritor/${p.id}`" class="person">
            <div class="person-avatar">
              <img :src="p.avatar || defaultAvatar" :alt="p.name" />
            </div>
            <h4>{{ p.name }}</h4>
            <p>{{ p.level || '代表性传承人' }}</p>
          </router-link>
        </div>
        <div v-if="!inheritorList.length" class="empty">暂无传承人数据</div>
      </div>
    </section>

    <!-- 活动 + 公告 -->
    <section class="block">
      <div class="container two-col">
        <div class="col">
          <div class="col-head">
            <h3>最新活动</h3>
            <router-link to="/activity" class="more">全部活动 →</router-link>
          </div>
          <ul class="news-list">
            <li v-for="(a, i) in activityList" :key="a.id">
              <router-link :to="`/activity/${a.id}`">
                <span class="news-index">{{ String(i + 1).padStart(2, '0') }}</span>
                <span class="news-title">{{ a.title }}</span>
                <span class="news-date">{{ formatDate(a.startTime) }}</span>
              </router-link>
            </li>
          </ul>
          <div v-if="!activityList.length" class="empty small">暂无活动</div>
        </div>
        <div class="col">
          <div class="col-head">
            <h3>平台公告</h3>
            <router-link to="/notice" class="more">全部公告 →</router-link>
          </div>
          <ul class="news-list">
            <li v-for="(n, i) in noticeList" :key="n.id">
              <router-link :to="`/notice/${n.id}`">
                <span class="news-index">{{ String(i + 1).padStart(2, '0') }}</span>
                <span class="news-title">{{ n.title }}</span>
                <span class="news-date">{{ formatDate(n.publishTime || n.createTime) }}</span>
              </router-link>
            </li>
          </ul>
          <div v-if="!noticeList.length" class="empty small">暂无公告</div>
        </div>
      </div>
    </section>

    <!-- 推荐商品 -->
    <section class="block tinted">
      <div class="container">
        <h3 class="section-title">非遗好物</h3>
        <p class="section-sub">FEATURED PRODUCTS</p>
        <div class="card-grid">
          <router-link v-for="g in productList" :key="g.id"
                       :to="`/product/${g.id}`" class="card item-card">
            <div class="card-cover">
              <img :src="g.coverImage || defaultImg" :alt="g.name" />
              <span class="cover-tag gold">文创好物</span>
            </div>
            <div class="card-body">
              <h4>{{ g.name }}</h4>
              <p class="price">¥{{ g.price }}</p>
            </div>
          </router-link>
        </div>
        <div v-if="!productList.length" class="empty">暂无商品</div>
      </div>
    </section>

    <!-- 猜你喜欢：按浏览记录推荐，未登录时展示热门 -->
    <section v-if="recommendList.length" class="block">
      <div class="container">
        <h3 class="section-title">猜你喜欢</h3>
        <p class="section-sub">{{ recommendLabel }}</p>
        <div class="card-grid">
          <router-link v-for="item in recommendList" :key="item.id"
                       :to="`/heritage/${item.id}`" class="card item-card">
            <div class="card-cover">
              <img :src="item.coverImage || defaultImg" :alt="item.name" loading="lazy" />
              <span class="cover-tag">{{ levelShort(item.level) }}</span>
            </div>
            <div class="card-body">
              <h4>{{ item.name }}</h4>
              <p class="card-desc">{{ item.description || '暂无简介' }}</p>
              <span class="card-link">查看详情</span>
            </div>
          </router-link>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { heritagePage } from '../../api/heritage'
import { inheritorPage } from '../../api/inheritor'
import { activityPage } from '../../api/activity'
import { noticePage } from '../../api/notice'
import { productPage } from '../../api/product'
import { recommendHeritage } from '../../api/recommend'

const defaultImg = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="400" height="260"><rect width="100%" height="100%" fill="%23ece5d8"/><text x="50%" y="50%" font-size="18" fill="%23b3a894" text-anchor="middle">暂无图片</text></svg>'
const defaultAvatar = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="120" height="120"><rect width="100%" height="100%" fill="%23d8c9b0"/><text x="50%" y="55%" font-size="40" fill="%23fff" text-anchor="middle">人</text></svg>'

const quicks = [
  { name: '非遗项目', en: 'HERITAGE', seal: '遗', to: '/heritage' },
  { name: '数字地图', en: 'DIGITAL ATLAS', seal: '图', to: '/map' },
  { name: '传承人', en: 'INHERITOR', seal: '承', to: '/inheritor' },
  { name: '非遗活动', en: 'ACTIVITY', seal: '动', to: '/activity' },
  { name: '影像展览', en: 'VIDEO', seal: '影', to: '/video' }
]

const heritageList = ref([])
const inheritorList = ref([])
const activityList = ref([])
const noticeList = ref([])
const productList = ref([])
const recommendList = ref([])
const recommendLabel = ref('RECOMMENDED FOR YOU')

function formatDate(d) {
  return d ? d.slice(0, 10) : ''
}

function levelShort(level) {
  if (!level) return '非遗项目'
  const hit = ['国家级', '省级', '市级', '县级'].find((k) => level.includes(k))
  return hit || level
}

onMounted(() => {
  heritagePage({ current: 1, size: 4 }).then((r) => heritageList.value = r.data.records)
  inheritorPage({ current: 1, size: 4 }).then((r) => inheritorList.value = r.data.records)
  activityPage({ current: 1, size: 5 }).then((r) => activityList.value = r.data.records)
  noticePage({ current: 1, size: 5 }).then((r) => noticeList.value = r.data.records)
  productPage({ current: 1, size: 4 }).then((r) => productList.value = r.data.records)
  recommendHeritage(4).then((r) => {
    recommendList.value = r.data.list || []
    if (r.data.label) recommendLabel.value = r.data.label
  }).catch(() => {})
})
</script>

<style scoped>
/* ---------- 首屏 ---------- */
.hero {
  position: relative;
  min-height: 580px;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
  text-align: center;
  color: #fff;
  background: radial-gradient(ellipse 62% 72% at 10% 6%, rgba(201, 160, 99, 0.26), transparent 62%),
    radial-gradient(ellipse 55% 65% at 100% 100%, rgba(24, 12, 14, 0.55), transparent 60%),
    linear-gradient(108deg, #17100f 0%, #45131a 38%, #79201f 74%, #8a2523 100%);
}

/* 细密斜纹 */
.hero::before {
  content: '';
  position: absolute;
  inset: 0;
  background-image: repeating-linear-gradient(
    135deg,
    rgba(255, 255, 255, 0.045) 0px,
    rgba(255, 255, 255, 0.045) 1px,
    transparent 1px,
    transparent 10px
  );
}

/* 底部渐隐，衔接页面底色 */
.hero::after {
  content: '';
  position: absolute;
  left: 0;
  right: 0;
  bottom: 0;
  height: 120px;
  background: linear-gradient(180deg, transparent, rgba(247, 244, 238, 0.16));
}

.hero-ring {
  position: absolute;
  border: 1px solid rgba(227, 196, 141, 0.22);
  border-radius: 50%;
  pointer-events: none;
}

.ring-1 {
  width: 620px;
  height: 620px;
  left: -180px;
  top: 60px;
}

.ring-2 {
  width: 420px;
  height: 420px;
  right: -120px;
  bottom: -60px;
  border-color: rgba(255, 255, 255, 0.12);
}

.hero-inner {
  position: relative;
  z-index: 2;
  padding: 96px 24px 130px;
  animation: heroIn 0.9s var(--ease) both;
}

@keyframes heroIn {
  from {
    opacity: 0;
    transform: translateY(24px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.hero-eyebrow {
  font-size: 11px;
  letter-spacing: 0.42em;
  text-transform: uppercase;
  color: rgba(255, 255, 255, 0.72);
  margin-bottom: 26px;
}

.hero-eyebrow::before,
.hero-eyebrow::after {
  content: '';
  display: inline-block;
  vertical-align: middle;
  width: 34px;
  height: 1px;
  margin: 0 16px;
  background: rgba(227, 196, 141, 0.6);
}

.hero h1 {
  font-family: var(--font-serif);
  font-size: 54px;
  font-weight: 700;
  line-height: 1.32;
  letter-spacing: 0.14em;
  text-shadow: 0 18px 42px rgba(0, 0, 0, 0.32);
}

.hero h1 span {
  display: block;
  margin-top: 6px;
  color: var(--gold-light);
  font-size: 42px;
  letter-spacing: 0.22em;
}

.hero-desc {
  margin: 26px 0 38px;
  font-size: 15px;
  letter-spacing: 0.06em;
  color: rgba(255, 255, 255, 0.82);
}

.hero-btns {
  display: flex;
  gap: 16px;
  justify-content: center;
}

.btn-outline.light {
  border-color: rgba(255, 255, 255, 0.62);
  color: #fff;
}

.hero-btns .btn:not(.btn-outline) {
  background: #fff;
  border: 1px solid #fff;
  color: var(--primary-dark);
  box-shadow: 0 14px 30px -16px rgba(0, 0, 0, 0.55);
}

.hero-btns .btn:not(.btn-outline):hover {
  background: var(--gold-light);
  border-color: var(--gold-light);
  color: #4a2f13;
  transform: translateY(-1px);
}

.btn-outline.light:hover {
  background: #fff;
  border-color: #fff;
  color: var(--primary);
}

/* ---------- 快捷入口 ---------- */
.quick-bar {
  position: relative;
  z-index: 3;
  margin-top: -58px;
  display: grid;
  grid-template-columns: repeat(5, 1fr);
  gap: 1px;
  background: var(--border-light);
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  overflow: hidden;
  box-shadow: var(--shadow-hover);
}

.quick-item {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 24px 22px;
  background: #fff;
  transition: background 0.3s var(--ease), transform 0.3s var(--ease);
}

.quick-item:hover {
  background: #fffdf9;
  transform: translateY(-2px);
}

.quick-seal {
  width: 40px;
  height: 40px;
  flex: none;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 12px;
  background: var(--primary-08);
  color: var(--primary);
  font-family: var(--font-serif);
  font-size: 19px;
  font-weight: 700;
  transition: all 0.3s var(--ease);
}

.quick-item:hover .quick-seal {
  background: linear-gradient(140deg, var(--primary-light), var(--primary-dark));
  color: #fff6e8;
}

.quick-copy {
  display: flex;
  flex-direction: column;
  line-height: 1.3;
}

.quick-name {
  font-size: 15px;
  color: var(--ink);
  letter-spacing: 0.04em;
}

.quick-en {
  margin-top: 3px;
  font-size: 10px;
  letter-spacing: 0.2em;
  color: var(--text-muted);
}

/* ---------- 区块 ---------- */
.block {
  padding: 76px 0;
}

.block.tinted {
  background: linear-gradient(180deg, var(--bg-deep), #f5f1e9);
  border-top: 1px solid rgba(232, 225, 213, 0.7);
  border-bottom: 1px solid rgba(232, 225, 213, 0.7);
}

.card-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 24px;
}

.item-card {
  display: flex;
  flex-direction: column;
}

.card-cover {
  position: relative;
  overflow: hidden;
}

.card-cover img {
  width: 100%;
  height: 196px;
  object-fit: cover;
  transition: transform 0.7s var(--ease);
}

.item-card:hover .card-cover img {
  transform: scale(1.06);
}

.cover-tag {
  position: absolute;
  top: 12px;
  left: 12px;
  padding: 3px 11px;
  border-radius: var(--radius-pill);
  background: rgba(20, 32, 42, 0.55);
  backdrop-filter: blur(6px);
  color: #fff;
  font-size: 11px;
  letter-spacing: 0.06em;
}

.cover-tag.gold {
  background: rgba(201, 160, 99, 0.9);
  color: #fff;
}

.card-body {
  padding: 18px 18px 20px;
  display: flex;
  flex-direction: column;
  gap: 8px;
  flex: 1;
}

.card-body h4 {
  font-family: var(--font-serif);
  font-size: 17px;
  font-weight: 700;
  color: var(--ink);
  letter-spacing: 0.04em;
}

.card-desc {
  color: var(--text-muted);
  font-size: 13px;
  line-height: 1.7;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.card-link {
  margin-top: auto;
  font-size: 12px;
  letter-spacing: 0.12em;
  color: var(--text-muted);
  transition: color 0.25s var(--ease), letter-spacing 0.25s var(--ease);
}

.item-card:hover .card-link {
  color: var(--primary);
  letter-spacing: 0.18em;
}

.price {
  font-size: 20px;
}

/* ---------- 传承人 ---------- */
.person-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 24px;
  text-align: center;
}

.person {
  padding: 30px 16px 26px;
  border-radius: var(--radius-lg);
  background: rgba(255, 255, 255, 0.7);
  border: 1px solid transparent;
  transition: all 0.4s var(--ease);
}

.person:hover {
  background: #fff;
  border-color: var(--gold-20);
  transform: translateY(-6px);
  box-shadow: var(--shadow-hover);
}

.person-avatar {
  width: 104px;
  height: 104px;
  margin: 0 auto 16px;
  padding: 4px;
  border-radius: 50%;
  border: 1px solid var(--gold-20);
  transition: border-color 0.4s var(--ease);
}

.person:hover .person-avatar {
  border-color: var(--gold);
}

.person-avatar img {
  width: 100%;
  height: 100%;
  border-radius: 50%;
  object-fit: cover;
}

.person h4 {
  font-family: var(--font-serif);
  font-size: 17px;
  color: var(--ink);
  letter-spacing: 0.08em;
}

.person p {
  color: var(--text-muted);
  font-size: 12px;
  margin-top: 6px;
  letter-spacing: 0.06em;
}

/* ---------- 活动 / 公告 ---------- */
.two-col {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 56px;
}

.col-head {
  display: flex;
  justify-content: space-between;
  align-items: baseline;
  margin-bottom: 8px;
  padding-bottom: 14px;
  border-bottom: 1px solid var(--border);
  position: relative;
}

.col-head::after {
  content: '';
  position: absolute;
  left: 0;
  bottom: -1px;
  width: 54px;
  height: 2px;
  background: linear-gradient(90deg, var(--primary), var(--gold));
}

.col-head h3 {
  font-family: var(--font-serif);
  font-size: 22px;
  color: var(--ink);
  letter-spacing: 0.1em;
}

.more {
  color: var(--text-muted);
  font-size: 12px;
  letter-spacing: 0.08em;
}

.more:hover {
  color: var(--primary);
}

.news-list li {
  border-bottom: 1px dashed var(--border);
}

.news-list li:last-child {
  border-bottom: none;
}

.news-list a {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 14px 0;
}

.news-index {
  flex: none;
  font-family: var(--font-serif);
  font-size: 13px;
  color: var(--gold);
  letter-spacing: 0.06em;
}

.news-title {
  flex: 1;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  color: var(--text);
  transition: color 0.25s var(--ease), transform 0.25s var(--ease);
}

.news-list a:hover .news-title {
  color: var(--primary);
  transform: translateX(2px);
}

.news-date {
  flex: none;
  color: var(--text-muted);
  font-size: 12px;
  letter-spacing: 0.04em;
}

.empty.small {
  padding: 28px 0;
}

/* ---------- 响应式 ---------- */
@media (max-width: 1024px) {
  .card-grid,
  .person-grid {
    grid-template-columns: repeat(2, 1fr);
  }
  .quick-bar {
    grid-template-columns: repeat(2, 1fr);
  }
  .two-col {
    grid-template-columns: 1fr;
    gap: 40px;
  }
  .hero h1 {
    font-size: 40px;
  }
  .hero h1 span {
    font-size: 32px;
  }
  .block {
    padding: 56px 0;
  }
}

@media (max-width: 640px) {
  .card-grid,
  .person-grid,
  .quick-bar {
    grid-template-columns: 1fr;
  }
  .hero {
    min-height: 460px;
  }
  .hero-inner {
    padding: 72px 20px 104px;
  }
  .hero h1 {
    font-size: 27px;
    letter-spacing: 0.08em;
  }
  .hero h1 span {
    font-size: 21px;
  }
  .hero-desc {
    font-size: 13px;
  }
  .hero-eyebrow::before,
  .hero-eyebrow::after {
    display: none;
  }
  .quick-bar {
    margin-top: -44px;
  }
}
</style>
