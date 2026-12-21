<template>
  <view class="home">
    <!-- 顶部横幅 -->
    <view class="banner">
      <view class="banner-ring ring-a"></view>
      <view class="banner-ring ring-b"></view>
      <view class="banner-inner">
        <view class="banner-eyebrow">SHAOXING HERITAGE</view>
        <view class="banner-title">传承千年文脉</view>
        <view class="banner-title gold">品味绍兴非遗</view>
        <view class="banner-sub">数字化展示绍兴非物质文化遗产</view>
      </view>
    </view>

    <!-- 快捷入口 -->
    <view class="quick card">
      <view class="quick-item" v-for="q in quicks" :key="q.url" @click="go(q.url)">
        <view class="quick-icon" :style="{ background: q.color }">{{ q.icon }}</view>
        <text class="quick-text">{{ q.label }}</text>
      </view>
    </view>

    <!-- 非遗项目 -->
    <view class="section-title">非遗项目</view>
    <view class="heritage-grid">
      <view class="heritage-card card" v-for="h in heritages" :key="h.id"
            @click="go('/pages/heritage/detail?id=' + h.id)">
        <view class="heritage-cover">
          <image class="heritage-img" :src="resolveUrl(h.coverImage)" mode="aspectFill" />
          <view class="heritage-badge" v-if="h.level">{{ h.level }}</view>
        </view>
        <view class="heritage-name ellipsis">{{ h.name }}</view>
        <view class="heritage-desc ellipsis">{{ h.description || '绍兴非物质文化遗产' }}</view>
      </view>
    </view>
    <view class="empty" v-if="!heritages.length">暂无非遗项目</view>

    <!-- 最新活动 -->
    <view class="section-title">最新活动</view>
    <view class="act-list">
      <view class="act-card card" v-for="a in activities" :key="a.id"
            @click="go('/pages/activity/detail?id=' + a.id)">
        <image class="act-img" :src="resolveUrl(a.coverImage)" mode="aspectFill" />
        <view class="act-info">
          <view class="act-name ellipsis">{{ a.title }}</view>
          <view class="act-meta">{{ formatTime(a.startTime) }} · {{ a.location }}</view>
          <view class="act-progress">
            <view class="act-bar">
              <view class="act-bar-inner" :style="{ width: percent(a) }"></view>
            </view>
            <text class="act-count">{{ a.signedCount }}/{{ a.maxCount }}</text>
          </view>
        </view>
      </view>
    </view>
    <view class="empty" v-if="!activities.length">暂无活动</view>

    <!-- 猜你喜欢 -->
    <view class="rec-head">
      <view class="section-title inline">猜你喜欢</view>
      <text class="rec-tip" v-if="recLabel">依据 {{ recLabel }}</text>
    </view>
    <view class="heritage-grid">
      <view class="heritage-card card" v-for="h in recommends" :key="h.id"
            @click="go('/pages/heritage/detail?id=' + h.id)">
        <view class="heritage-cover">
          <image class="heritage-img" :src="resolveUrl(h.coverImage)" mode="aspectFill" />
          <view class="heritage-badge gold" v-if="h.level">{{ h.level }}</view>
        </view>
        <view class="heritage-name ellipsis">{{ h.name }}</view>
        <view class="heritage-desc ellipsis">{{ h.description || '绍兴非物质文化遗产' }}</view>
      </view>
    </view>

    <!-- 平台公告 -->
    <view class="section-title">平台公告</view>
    <view class="notice-box card">
      <view class="notice-item" v-for="n in notices" :key="n.id"
            @click="go('/pages/notice/detail?id=' + n.id)">
        <text class="notice-dot">●</text>
        <text class="notice-title ellipsis">{{ n.title }}</text>
        <text class="notice-arrow">›</text>
      </view>
    </view>
    <view class="empty" v-if="!notices.length">暂无公告</view>
  </view>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { heritagePage } from '../../api/heritage'
import { activityPage } from '../../api/activity'
import { noticePage } from '../../api/notice'
import { recommendHeritage } from '../../api/recommend'
import { resolveUrl } from '../../utils/config'

const heritages = ref([])
const activities = ref([])
const notices = ref([])
const recommends = ref([])
const recLabel = ref('')

const quicks = [
  { label: '非遗', icon: '遗', color: 'linear-gradient(140deg,#b8433a,#7a1b1b)', url: '/pages/heritage/index' },
  { label: '地图', icon: '图', color: 'linear-gradient(140deg,#4a6060,#22343a)', url: '/pages/map/index' },
  { label: '传承人', icon: '承', color: 'linear-gradient(140deg,#e3c48d,#c9a063)', url: '/pages/inheritor/index' },
  { label: '活动', icon: '动', color: 'linear-gradient(140deg,#c1705a,#9c3f31)', url: '/pages/activity/index' },
  { label: '影像', icon: '影', color: 'linear-gradient(140deg,#5b6f8a,#2f4358)', url: '/pages/video/index' },
  { label: '公告', icon: '告', color: 'linear-gradient(140deg,#8b9c7c,#5f7052)', url: '/pages/notice/index' }
]

function go(url) {
  uni.navigateTo({ url })
}

function formatTime(t) {
  return t ? t.replace('T', ' ').slice(0, 10) : ''
}

function percent(a) {
  const max = a.maxCount || 0
  if (!max) return '0%'
  const p = Math.min(100, Math.round(((a.signedCount || 0) / max) * 100))
  return p + '%'
}

onMounted(async () => {
  heritagePage({ current: 1, size: 4 }).then((r) => heritages.value = r.data.records)
  activityPage({ current: 1, size: 3 }).then((r) => activities.value = r.data.records)
  noticePage({ current: 1, size: 5 }).then((r) => notices.value = r.data.records)
  recommendHeritage(4).then((r) => {
    recommends.value = r.data.list || []
    recLabel.value = r.data.label || ''
  }).catch(() => {})
})
</script>

<style lang="scss" scoped>
.home {
  padding-bottom: 40rpx;
}

/* ---------- 横幅 ---------- */
.banner {
  position: relative;
  padding: 80rpx 40rpx 110rpx;
  overflow: hidden;
  background: radial-gradient(circle at 85% 12%, rgba(201, 160, 99, 0.35), transparent 48%),
    linear-gradient(140deg, #1c1517 0%, #5d171c 58%, #8a2020 100%);
}

.banner-ring {
  position: absolute;
  border: 1rpx solid rgba(227, 196, 141, 0.24);
  border-radius: 50%;
}

.ring-a {
  width: 420rpx;
  height: 420rpx;
  right: -150rpx;
  top: -120rpx;
}

.ring-b {
  width: 260rpx;
  height: 260rpx;
  left: -90rpx;
  bottom: -80rpx;
  border-color: rgba(255, 255, 255, 0.14);
}

.banner-inner {
  position: relative;
  z-index: 2;
}

.banner-eyebrow {
  font-size: 18rpx;
  letter-spacing: 8rpx;
  color: rgba(255, 255, 255, 0.6);
  margin-bottom: 18rpx;
}

.banner-title {
  font-family: "Songti SC", "Noto Serif SC", "STSong", serif;
  color: #fff;
  font-size: 48rpx;
  font-weight: 700;
  letter-spacing: 8rpx;
  line-height: 1.4;
}

.banner-title.gold {
  color: #e3c48d;
  font-size: 38rpx;
  letter-spacing: 12rpx;
}

.banner-sub {
  color: rgba(255, 255, 255, 0.78);
  font-size: 24rpx;
  letter-spacing: 2rpx;
  margin-top: 20rpx;
}

/* ---------- 快捷入口 ---------- */
.quick {
  margin: -64rpx 24rpx 0;
  padding: 34rpx 0 26rpx;
  display: flex;
  position: relative;
  z-index: 3;
  box-shadow: 0 16rpx 40rpx -20rpx rgba(28, 24, 20, 0.35);
}

.quick-item {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
}

.quick-item:active {
  opacity: 0.75;
}

.quick-icon {
  width: 80rpx;
  height: 80rpx;
  border-radius: 24rpx;
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-family: "Songti SC", serif;
  font-size: 32rpx;
  box-shadow: 0 10rpx 20rpx -12rpx rgba(28, 24, 20, 0.6);
}

.quick-text {
  font-size: 23rpx;
  margin-top: 14rpx;
  color: #5a544c;
  letter-spacing: 1rpx;
}

/* ---------- 非遗卡片 ---------- */
.heritage-grid {
  display: flex;
  flex-wrap: wrap;
  padding: 0 16rpx;
}

.heritage-card {
  width: calc(50% - 16rpx);
  margin: 8rpx;
  overflow: hidden;
}

.heritage-card:active {
  transform: scale(0.985);
}

.heritage-cover {
  position: relative;
}

.heritage-img {
  width: 100%;
  height: 220rpx;
  display: block;
}

.heritage-badge {
  position: absolute;
  left: 12rpx;
  top: 12rpx;
  padding: 4rpx 14rpx;
  border-radius: 999rpx;
  background: rgba(20, 32, 42, 0.55);
  color: #fff;
  font-size: 18rpx;
  letter-spacing: 1rpx;
}

.heritage-badge.gold {
  background: rgba(201, 160, 99, 0.92);
}

.heritage-name {
  padding: 18rpx 18rpx 0;
  font-family: "Songti SC", "Noto Serif SC", serif;
  font-size: 29rpx;
  font-weight: 600;
  color: #1b232b;
  letter-spacing: 1rpx;
}

.heritage-desc {
  padding: 6rpx 18rpx 20rpx;
  font-size: 21rpx;
  color: #9c968c;
}

/* ---------- 活动 ---------- */
.act-list {
  padding: 0 24rpx;
}

.act-card {
  display: flex;
  padding: 16rpx;
  margin-bottom: 18rpx;
}

.act-card:active {
  opacity: 0.85;
}

.act-img {
  width: 210rpx;
  height: 160rpx;
  border-radius: 16rpx;
  flex: none;
}

.act-info {
  flex: 1;
  margin-left: 20rpx;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  min-width: 0;
}

.act-name {
  font-size: 28rpx;
  font-weight: 600;
  color: #1b232b;
}

.act-meta {
  font-size: 21rpx;
  color: #9c968c;
  margin-top: 6rpx;
}

.act-progress {
  display: flex;
  align-items: center;
  gap: 12rpx;
  margin-top: 10rpx;
}

.act-bar {
  flex: 1;
  height: 6rpx;
  border-radius: 999rpx;
  background: #f2ece2;
  overflow: hidden;
}

.act-bar-inner {
  height: 100%;
  border-radius: 999rpx;
  background: linear-gradient(90deg, #c9a063, #9c2b2b);
}

.act-count {
  flex: none;
  font-size: 20rpx;
  color: #9c2b2b;
}

/* ---------- 猜你喜欢 ---------- */
.rec-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-right: 24rpx;
}

.section-title.inline {
  margin-right: 0;
}

.rec-tip {
  font-size: 20rpx;
  color: #9c968c;
  letter-spacing: 1rpx;
}

/* ---------- 公告 ---------- */
.notice-box {
  margin: 0 24rpx;
  padding: 8rpx 24rpx;
}

.notice-item {
  display: flex;
  align-items: center;
  padding: 22rpx 0;
  border-bottom: 1rpx solid #f2ece2;
}

.notice-item:last-child {
  border-bottom: none;
}

.notice-dot {
  color: #c9a063;
  font-size: 14rpx;
  margin-right: 14rpx;
}

.notice-title {
  flex: 1;
  font-size: 26rpx;
  color: #3a3733;
}

.notice-arrow {
  color: #c8c0b4;
  font-size: 28rpx;
  margin-left: 12rpx;
}
</style>
