<template>
  <div class="container detail" v-if="data">
    <div class="breadcrumb">
      <router-link to="/">首页</router-link> /
      <router-link to="/heritage">非遗项目</router-link> /
      <span>{{ data.name }}</span>
    </div>

    <div class="top">
      <div class="cover" @click="lightbox = true">
        <img :src="data.coverImage || defaultImg" :alt="data.name" />
        <span class="zoom-hint">⤢ 点击放大</span>
      </div>
      <div class="info">
        <h1>{{ data.name }}</h1>
        <div class="tags">
          <span class="tag">{{ data.level || '非遗项目' }}</span>
          <span class="tag light">{{ categoryName }}</span>
          <span class="arch-no">数字档案 · SXFY-{{ String(data.id).padStart(4, '0') }}</span>
        </div>
        <ul class="info-list">
          <li><label>所属地区</label><span>{{ data.region || '绍兴' }}</span></li>
          <li><label>相关传承人</label>
            <router-link v-if="data.inheritorId" :to="`/inheritor/${data.inheritorId}`">
              查看传承人
            </router-link>
            <span v-else>暂无</span>
          </li>
          <li><label>浏览次数</label><span>{{ data.viewCount || 0 }}</span></li>
        </ul>
        <p class="brief">{{ data.description || '暂无简介' }}</p>
        <div class="audio-row">
          <button class="btn-speak" :class="{ on: speaking }" @click="speak">
            <span class="wave"><i></i><i></i><i></i></span>
            {{ speaking ? '停止解说' : '听解说' }}
          </button>
          <span class="audio-tip">语音讲解 · 约 1 分钟</span>
        </div>
      </div>
    </div>

    <div class="section" id="sec-detail">
      <h3 class="h-title">项目详情</h3>
      <div class="rich-content">
        <p v-if="data.content" style="white-space: pre-wrap">{{ data.content }}</p>
        <p v-else style="color:#999">暂无详细介绍</p>
      </div>
    </div>

    <div class="section" id="sec-video" v-if="data.videoUrl">
      <h3 class="h-title">相关视频</h3>
      <video :src="data.videoUrl" :poster="data.coverImage || undefined" controls preload="metadata" class="video"></video>
    </div>

    <div class="section" id="sec-related" v-if="relatedList.length">
      <h3 class="h-title">同类非遗项目</h3>
      <div class="rel-grid">
        <router-link v-for="item in relatedList" :key="item.id"
                     :to="`/heritage/${item.id}`" class="rel-card">
          <img :src="item.coverImage || defaultImg" :alt="item.name" loading="lazy" />
          <div class="rel-body">
            <h4>{{ item.name }}</h4>
            <span>{{ item.level || '非遗项目' }}</span>
          </div>
        </router-link>
      </div>
    </div>

    <nav class="toc">
      <span class="toc-title">本页</span>
      <button :class="{ on: activeSec === 'sec-detail' }" @click="toSec('sec-detail')">项目详情</button>
      <button v-if="data.videoUrl" :class="{ on: activeSec === 'sec-video' }" @click="toSec('sec-video')">相关视频</button>
      <button v-if="relatedList.length" :class="{ on: activeSec === 'sec-related' }" @click="toSec('sec-related')">同类项目</button>
    </nav>

    <teleport to="body">
      <transition name="lb">
        <div v-if="lightbox" class="lightbox" @click.self="lightbox = false">
          <img :src="data.coverImage || defaultImg" :alt="data.name" />
          <span class="lb-cap">{{ data.name }}</span>
          <button class="lb-close" @click="lightbox = false">✕</button>
        </div>
      </transition>
    </teleport>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted, nextTick } from 'vue'
import { useRoute } from 'vue-router'
import { heritageDetail, heritagePage } from '../../api/heritage'
import { categoryList } from '../../api/category'
import request from '../../utils/request'

const defaultImg = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="500" height="340"><rect width="100%" height="100%" fill="%23ddd"/><text x="50%" y="50%" font-size="20" fill="%23999" text-anchor="middle">暂无图片</text></svg>'

const route = useRoute()
const data = ref(null)
const categories = ref([])
const relatedList = ref([])
const lightbox = ref(false)
const speaking = ref(false)
const activeSec = ref('sec-detail')
let observer = null

const categoryName = computed(() => {
  const c = categories.value.find((x) => x.id === data.value?.categoryId)
  return c ? c.name : '非遗'
})

onMounted(async () => {
  const id = route.params.id
  const res = await heritageDetail(id)
  data.value = res.data
  categoryList().then((r) => categories.value = r.data)
  // 上报浏览日志（无需登录，公开接口）
  request.post('/portal/browse-log', { targetType: 1, targetId: Number(id) }).catch(() => {})
  // 同类项目推荐
  if (res.data.categoryId) {
    heritagePage({ current: 1, size: 4, categoryId: res.data.categoryId }).then((r) => {
      relatedList.value = r.data.records.filter((x) => x.id !== res.data.id).slice(0, 3)
    })
  }
  nextTick(() => initObserver())
})

/* ---- 语音解说：浏览器原生 TTS，无需后端与音频素材 ---- */
function speak() {
  if (!('speechSynthesis' in window)) return
  if (speechSynthesis.speaking) {
    speechSynthesis.cancel()
    speaking.value = false
    return
  }
  const text = [data.value?.name, data.value?.description, (data.value?.content || '').slice(0, 520)]
    .filter(Boolean)
    .join('。')
  const u = new SpeechSynthesisUtterance(text)
  u.lang = 'zh-CN'
  u.rate = 0.92
  u.onend = () => (speaking.value = false)
  u.onerror = () => (speaking.value = false)
  speaking.value = true
  speechSynthesis.speak(u)
}

/* ---- 章节导航滚动高亮 ---- */
function initObserver() {
  const ids = ['sec-detail', 'sec-video', 'sec-related']
  observer = new IntersectionObserver(
    (entries) => {
      entries.forEach((e) => {
        if (e.isIntersecting) activeSec.value = e.target.id
      })
    },
    { rootMargin: '-130px 0px -52% 0px', threshold: 0 }
  )
  ids.forEach((id) => {
    const el = document.getElementById(id)
    if (el) observer.observe(el)
  })
}

function toSec(id) {
  const el = document.getElementById(id)
  if (el) window.scrollTo({ top: el.getBoundingClientRect().top + window.scrollY - 96, behavior: 'smooth' })
}

onUnmounted(() => {
  if (observer) observer.disconnect()
  if ('speechSynthesis' in window) speechSynthesis.cancel()
})
</script>

<style scoped>
.detail {
  padding: 24px 0 50px;
}

.breadcrumb {
  color: var(--text-muted);
  font-size: 13px;
  margin-bottom: 20px;
}

.breadcrumb a:hover {
  color: var(--primary);
}

.top {
  display: grid;
  grid-template-columns: 460px 1fr;
  gap: 36px;
  background: #fff;
  padding: 28px;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
}

.cover img {
  width: 100%;
  height: 340px;
  object-fit: cover;
  border-radius: 6px;
}

.info h1 {
  font-size: 28px;
  margin-bottom: 14px;
}

.tags {
  display: flex;
  gap: 10px;
  margin-bottom: 20px;
}

.tag {
  padding: 5px 15px;
  background: var(--primary);
  color: #fff;
  border-radius: var(--radius-pill);
  font-size: 12.5px;
  letter-spacing: 0.06em;
}

.tag.light {
  background: rgba(201, 160, 99, 0.16);
  color: #96712f;
}

.info-list {
  margin-bottom: 20px;
}

.info-list li {
  display: flex;
  padding: 8px 0;
  border-bottom: 1px dashed var(--border);
}

.info-list label {
  width: 90px;
  color: var(--text-muted);
}

.info-list a {
  color: var(--primary);
}

.brief {
  color: var(--text-light);
  line-height: 1.8;
}

.section {
  margin-top: 30px;
  background: #fff;
  padding: 28px;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
}

.h-title {
  font-size: 20px;
  padding-left: 12px;
  border-left: 4px solid var(--primary);
  margin-bottom: 18px;
}

.rich-content {
  line-height: 1.9;
  color: var(--text-light);
}

.video {
  width: 100%;
  max-height: 480px;
  background: #000;
  border-radius: 6px;
}

.rel-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 18px;
}

.rel-card {
  background: #faf8f5;
  border-radius: 6px;
  overflow: hidden;
  transition: all 0.2s;
}

.rel-card:hover {
  transform: translateY(-3px);
  box-shadow: var(--shadow);
}

.rel-card img {
  width: 100%;
  height: 150px;
  object-fit: cover;
}

.rel-body {
  padding: 12px 14px;
}

.rel-body h4 {
  font-size: 15px;
  margin-bottom: 6px;
}

.rel-body span {
  font-size: 12px;
  color: var(--gold);
}

@media (max-width: 900px) {
  .rel-grid {
    grid-template-columns: 1fr;
  }
}
/* ---------- 视觉增强 ---------- */
.detail {
  padding: 28px 0 64px;
}

.breadcrumb {
  font-size: 12.5px;
  letter-spacing: 0.04em;
  color: var(--text-muted);
  margin-bottom: 18px;
}

.top {
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-sm);
  overflow: hidden;
}

.cover img {
  border-radius: var(--radius);
}

.h-title {
  position: relative;
  font-family: var(--font-serif);
  font-size: 21px;
  font-weight: 700;
  letter-spacing: 0.12em;
  color: var(--ink);
  padding-left: 15px;
}

.h-title::before {
  content: '';
  position: absolute;
  left: 0;
  top: 50%;
  width: 3px;
  height: 17px;
  border-radius: 2px;
  transform: translateY(-50%);
  background: linear-gradient(180deg, var(--primary), var(--gold));
}

.section {
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-sm);
  padding: 28px 32px 30px;
  margin-bottom: 24px;
}

.rich-content {
  font-size: 14.5px;
  line-height: 2.05;
  color: var(--text);
}

.section .video {
  display: block;
  width: auto;
  height: auto;
  max-width: 100%;
  max-height: 540px;
  margin: 0 auto;
  border-radius: var(--radius);
  overflow: hidden;
  background: #14202a;
  box-shadow: 0 18px 40px -34px rgba(28, 24, 20, 0.7);
}

.rel-grid {
  gap: 22px;
}

.rel-card {
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius);
  overflow: hidden;
  transition: all 0.35s var(--ease);
}

.rel-card:hover {
  transform: translateY(-5px);
  border-color: var(--gold-20);
  box-shadow: var(--shadow-hover);
}

.rel-card img {
  transition: transform 0.6s var(--ease);
}

.rel-card:hover img {
  transform: scale(1.05);
}

.rel-body {
  padding: 14px 16px 16px;
}

.rel-body h4 {
  font-family: var(--font-serif);
  font-size: 15.5px;
  color: var(--ink);
}

/* ===== 数字化展示增强：图像放大 / 语音解说 / 章节导航 ===== */
.cover {
  position: relative;
  overflow: hidden;
  border-radius: var(--radius);
  cursor: zoom-in;
}

.cover img {
  transition: transform 0.7s var(--ease);
}

.cover:hover img {
  transform: scale(1.035);
}

.zoom-hint {
  position: absolute;
  right: 12px;
  bottom: 12px;
  padding: 5px 12px;
  border-radius: var(--radius-pill);
  background: rgba(20, 17, 15, 0.6);
  color: #fff;
  font-size: 11.5px;
  letter-spacing: 0.08em;
  backdrop-filter: blur(6px);
  opacity: 0;
  transform: translateY(6px);
  transition: all 0.35s var(--ease);
}

.cover:hover .zoom-hint {
  opacity: 1;
  transform: none;
}

.audio-row {
  display: flex;
  align-items: center;
  gap: 14px;
  margin-top: 18px;
}

.arch-no {
  display: inline-flex;
  align-items: center;
  padding: 5px 12px;
  border: 1px dashed rgba(168, 129, 63, 0.45);
  border-radius: var(--radius-pill);
  font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
  font-size: 10.5px;
  letter-spacing: 0.06em;
  color: #a8813f;
}

.btn-speak {
  display: inline-flex;
  align-items: center;
  gap: 9px;
  padding: 9px 20px;
  border: 1px solid rgba(156, 43, 43, 0.3);
  border-radius: var(--radius-pill);
  background: #fff;
  color: var(--primary);
  font-size: 13px;
  cursor: pointer;
  transition: all 0.3s var(--ease);
}

.btn-speak:hover {
  background: var(--primary);
  border-color: var(--primary);
  color: #fff;
  box-shadow: 0 14px 26px -20px rgba(122, 27, 27, 0.9);
}

.btn-speak.on {
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  border-color: transparent;
  color: #fff;
}

.wave {
  display: inline-flex;
  align-items: flex-end;
  gap: 2px;
  height: 12px;
}

.wave i {
  width: 2px;
  height: 5px;
  border-radius: 2px;
  background: currentColor;
  opacity: 0.55;
}

.btn-speak.on .wave i {
  opacity: 1;
  animation: waveBar 0.9s ease-in-out infinite;
}

.btn-speak.on .wave i:nth-child(2) {
  animation-delay: 0.15s;
}

.btn-speak.on .wave i:nth-child(3) {
  animation-delay: 0.3s;
}

@keyframes waveBar {
  0%,
  100% {
    height: 4px;
  }
  50% {
    height: 12px;
  }
}

.audio-tip {
  font-size: 11.5px;
  letter-spacing: 0.08em;
  color: #b3a897;
}

/* 章节导航：停靠在正文容器右侧的页面留白处，避免压住正文 */
.toc {
  position: fixed;
  left: 50%;
  margin-left: 604px;
  top: 152px;
  width: 106px;
  display: none;
  flex-direction: column;
  gap: 2px;
  padding: 10px 4px 10px 10px;
  border-left: 1px solid var(--border-light);
}

@media (min-width: 1400px) {
  .toc {
    display: flex;
  }
}

.toc-title {
  padding: 0 10px 8px;
  font-size: 11px;
  letter-spacing: 0.24em;
  color: #b3a897;
}

.toc button {
  padding: 6px 8px;
  border: none;
  background: none;
  border-radius: 8px;
  text-align: left;
  font-size: 12px;
  letter-spacing: 0.02em;
  color: #a9a196;
  cursor: pointer;
  transition: all 0.3s var(--ease);
}

.toc button:hover {
  color: var(--ink);
  background: rgba(201, 160, 99, 0.1);
}

.toc button.on {
  color: var(--primary);
  font-weight: 600;
  background: rgba(156, 43, 43, 0.06);
}

/* 灯箱 */
.lightbox {
  position: fixed;
  inset: 0;
  z-index: 3000;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 60px;
  background: rgba(14, 11, 9, 0.93);
}

.lightbox img {
  max-width: 100%;
  max-height: 100%;
  object-fit: contain;
  border-radius: 6px;
  box-shadow: 0 40px 80px -30px #000;
}

.lb-cap {
  position: absolute;
  bottom: 26px;
  left: 50%;
  transform: translateX(-50%);
  font-family: var(--font-serif);
  font-size: 14px;
  letter-spacing: 0.18em;
  color: rgba(255, 255, 255, 0.72);
}

.lb-close {
  position: absolute;
  top: 22px;
  right: 26px;
  width: 40px;
  height: 40px;
  border-radius: 50%;
  border: 1px solid rgba(255, 255, 255, 0.24);
  background: rgba(255, 255, 255, 0.06);
  color: #fff;
  font-size: 15px;
  cursor: pointer;
  transition: all 0.3s var(--ease);
}

.lb-close:hover {
  background: #fff;
  color: var(--ink);
}

.lb-enter-active,
.lb-leave-active {
  transition: opacity 0.3s ease;
}

.lb-enter-from,
.lb-leave-to {
  opacity: 0;
}
</style>
