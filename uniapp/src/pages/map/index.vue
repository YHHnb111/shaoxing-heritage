<template>
  <view class="page">
    <!-- 顶部 -->
    <view class="hero">
      <text class="hero-eyebrow">DIGITAL ATLAS · 数字图谱</text>
      <text class="hero-title">非遗数字地图</text>
      <text class="hero-sub">以六区县为坐标，看非遗如何分布在水乡</text>
      <view class="hero-stats">
        <view class="st">
          <text class="n">6</text>
          <text class="l">区县</text>
        </view>
        <view class="st">
          <text class="n">{{ heritages.length }}</text>
          <text class="l">非遗项目</text>
        </view>
        <view class="st">
          <text class="n">{{ activities.length }}</text>
          <text class="l">文化活动</text>
        </view>
      </view>
    </view>

    <!-- 图层切换 -->
    <view class="layer-tabs">
      <view class="lt" :class="{ on: layer === 'heritage' }" @click="layer = 'heritage'">非遗项目</view>
      <view class="lt" :class="{ on: layer === 'activity' }" @click="layer = 'activity'">文化活动</view>
    </view>

    <!-- 地图 -->
    <view class="map-card card">
      <view class="map-wrap">
        <image class="map-img" src="/static/map/shaoxing-map.png" mode="widthFix" />
        <view
          v-for="r in regions"
          :key="r.name"
          class="pin"
          :class="{ on: active === r.name }"
          :style="{ left: r.x + '%', top: r.y + '%' }"
          @click="select(r.name)"
        >
          <text class="pin-num">{{ counts[r.name] || 0 }}</text>
          <text class="pin-name">{{ r.short }}</text>
        </view>
      </view>
      <text class="map-tip">点击区县查看收录 · 再次点击取消</text>
    </view>

    <!-- 排行榜 -->
    <view class="rank card" v-if="!active">
      <text class="rank-title">六区县速览</text>
      <view class="rank-row" v-for="r in ranked" :key="r.name" @click="select(r.name)">
        <text class="rn">{{ r.name }}</text>
        <view class="rbar"><view class="rbar-i" :style="{ width: r.pct + '%' }"></view></view>
        <text class="rv">{{ r.count }}</text>
      </view>
      <text class="rank-note">区县归属依据项目申报地整理，「绍兴市」本级项目计入越城区。</text>
    </view>

    <!-- 选中区县 -->
    <view v-else>
      <view class="sel-head">
        <view class="sel-seal">{{ active.substring(0, 1) }}</view>
        <view class="sel-copy">
          <text class="sel-name">{{ active }}</text>
          <text class="sel-tag">{{ taglines[active] }}</text>
        </view>
        <text class="sel-reset" @click="active = ''">全部</text>
      </view>

      <view class="stat-row">
        <view class="stat-box">
          <text class="sb-n">{{ regionHeritages.length }}</text>
          <text class="sb-l">非遗项目</text>
        </view>
        <view class="stat-box">
          <text class="sb-n">{{ regionActivities.length }}</text>
          <text class="sb-l">文化活动</text>
        </view>
      </view>

      <block v-if="regionHeritages.length">
        <view class="section-title">收录项目</view>
        <view class="card list">
          <view class="p-item" v-for="h in regionHeritages" :key="h.id" @click="goDetail(h.id)">
            <image class="p-img" :src="resolveUrl(h.coverImage)" mode="aspectFill" />
            <view class="p-body">
              <text class="p-name ellipsis">{{ h.name }}</text>
              <view class="p-meta">
                <text class="tag">{{ levelShort(h.level) }}</text>
                <text class="p-region">{{ h.region }}</text>
              </view>
            </view>
            <text class="p-go">›</text>
          </view>
        </view>
      </block>

      <block v-if="regionActivities.length">
        <view class="section-title">文化活动</view>
        <view class="card list">
          <view class="a-item" v-for="a in regionActivities" :key="a.id" @click="goActivity(a.id)">
            <text class="a-name ellipsis">{{ a.title }}</text>
            <text class="a-loc ellipsis">{{ a.location }}</text>
          </view>
        </view>
      </block>

      <view class="empty-box" v-if="!regionHeritages.length && !regionActivities.length">
        <view class="empty-seal">遗</view>
        <text class="empty-txt">该区县暂未收录展示条目</text>
        <view class="btn-outline empty-btn" @click="goHeritage">去非遗项目看看</view>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { heritagePage } from '../../api/heritage'
import { activityPage } from '../../api/activity'
import { resolveUrl } from '../../utils/config'

const regions = [
  { name: '越城区', short: '越城', x: 57.5, y: 24.6 },
  { name: '柯桥区', short: '柯桥', x: 49.2, y: 33.4 },
  { name: '上虞区', short: '上虞', x: 73.6, y: 32.4 },
  { name: '诸暨市', short: '诸暨', x: 30.1, y: 55.3 },
  { name: '嵊州市', short: '嵊州', x: 63.7, y: 64.4 },
  { name: '新昌县', short: '新昌', x: 78.5, y: 79.4 }
]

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
const layer = ref('heritage')
const active = ref('')

function regionKey(text) {
  const t = text || ''
  if (t.indexOf('柯桥') > -1 || t.indexOf('柯岩') > -1) return '柯桥区'
  if (t.indexOf('上虞') > -1) return '上虞区'
  if (t.indexOf('诸暨') > -1) return '诸暨市'
  if (t.indexOf('嵊州') > -1) return '嵊州市'
  if (t.indexOf('新昌') > -1) return '新昌县'
  return '越城区'
}

function levelShort(level) {
  if (!level) return '非遗项目'
  if (level.indexOf('国家') > -1) return '国家级'
  if (level.indexOf('省') > -1) return '省级'
  if (level.indexOf('市') > -1) return '市级'
  return level
}

const counts = computed(() => {
  const map = {}
  regions.forEach((r) => (map[r.name] = 0))
  if (layer.value === 'heritage') {
    heritages.value.forEach((h) => {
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

const ranked = computed(() => {
  const max = Math.max(1, ...Object.values(counts.value))
  return regions.map((r) => ({
    name: r.name,
    count: counts.value[r.name] || 0,
    pct: Math.round(((counts.value[r.name] || 0) / max) * 100)
  })).sort((a, b) => b.count - a.count)
})

const regionHeritages = computed(() => heritages.value.filter((h) => regionKey(h.region) === active.value))
const regionActivities = computed(() => activities.value.filter((a) => regionKey(a.location) === active.value))

function select(name) {
  active.value = active.value === name ? '' : name
}

function goDetail(id) {
  uni.navigateTo({ url: '/pages/heritage/detail?id=' + id })
}

function goActivity(id) {
  uni.navigateTo({ url: '/pages/activity/detail?id=' + id })
}

function goHeritage() {
  uni.navigateTo({ url: '/pages/heritage/index' })
}

onLoad(async (options) => {
  const want = options && options.region ? decodeURIComponent(options.region) : ''
  if (want && regions.some((r) => r.name === want)) active.value = want
  try {
    const [h, a] = await Promise.all([
      heritagePage({ current: 1, size: 100 }),
      activityPage({ current: 1, size: 100 })
    ])
    heritages.value = h.data.records || []
    activities.value = (a.data.records || []).filter((x) => x.status === 1)
  } catch (e) {
    // 请求封装已统一提示
  }
})
</script>

<style scoped>
.page {
  padding-bottom: 40rpx;
}

/* 顶部 */
.hero {
  padding: 40rpx 32rpx 44rpx;
  background: linear-gradient(135deg, #16110f 0%, #3a1a1c 55%, #7a1b1b 100%);
}

.hero-eyebrow {
  display: block;
  font-size: 18rpx;
  letter-spacing: 6rpx;
  color: rgba(227, 196, 141, 0.82);
}

.hero-title {
  display: block;
  margin-top: 14rpx;
  font-family: 'Songti SC', 'STSong', serif;
  font-size: 48rpx;
  font-weight: 600;
  letter-spacing: 6rpx;
  color: #fff;
}

.hero-sub {
  display: block;
  margin-top: 10rpx;
  font-size: 22rpx;
  letter-spacing: 2rpx;
  color: rgba(255, 255, 255, 0.58);
}

.hero-stats {
  display: flex;
  margin-top: 26rpx;
}

.st {
  margin-right: 56rpx;
}

.st .n {
  display: block;
  font-family: 'Songti SC', 'STSong', serif;
  font-size: 40rpx;
  color: #fdf6e9;
}

.st .l {
  font-size: 18rpx;
  letter-spacing: 3rpx;
  color: rgba(255, 255, 255, 0.45);
}

/* 图层切换 */
.layer-tabs {
  position: relative;
  z-index: 2;
  display: flex;
  margin: -30rpx 24rpx 0;
  padding: 8rpx;
  background: #fff;
  border-radius: 999rpx;
  box-shadow: 0 10rpx 26rpx rgba(28, 24, 20, 0.08);
}

.lt {
  flex: 1;
  padding: 14rpx 0;
  text-align: center;
  font-size: 26rpx;
  letter-spacing: 2rpx;
  color: #7a746a;
  border-radius: 999rpx;
}

.lt.on {
  background: linear-gradient(135deg, #b8433a, #7a1b1b);
  color: #fff;
  font-weight: 600;
}

/* 地图 */
.map-card {
  margin: 24rpx;
  padding: 14rpx 14rpx 0;
}

.map-wrap {
  position: relative;
  width: 100%;
}

.map-img {
  width: 100%;
  display: block;
}

.pin {
  position: absolute;
  width: 46rpx;
  height: 46rpx;
  margin: 0;
  transform: translate(-50%, -50%);
  border-radius: 50%;
  background: #fffdf9;
  border: 2rpx solid rgba(156, 43, 43, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 4rpx 10rpx rgba(28, 24, 20, 0.12);
  transition: all 0.3s ease;
}

.pin-num {
  font-size: 21rpx;
  font-weight: 600;
  color: #9c2b2b;
  line-height: 1;
}

.pin-name {
  position: absolute;
  top: 100%;
  left: 50%;
  margin-top: 4rpx;
  transform: translateX(-50%);
  font-size: 18rpx;
  letter-spacing: 1rpx;
  color: #5d574e;
  white-space: nowrap;
}

.pin.on {
  background: linear-gradient(135deg, #b8433a, #7a1b1b);
  border-color: #e3c48d;
  transform: translate(-50%, -50%) scale(1.2);
  box-shadow: 0 0 0 8rpx rgba(201, 160, 99, 0.18);
}

.pin.on .pin-num {
  color: #fff;
}

.pin.on .pin-name {
  color: #7a1b1b;
  font-weight: 600;
}

.map-tip {
  display: block;
  margin-top: 22rpx;
  padding: 14rpx 0 18rpx;
  border-top: 1rpx solid #f4eee4;
  text-align: center;
  font-size: 19rpx;
  letter-spacing: 1rpx;
  color: #b3a897;
}

/* 排行 */
.rank {
  margin: 0 24rpx;
  padding: 6rpx 24rpx 22rpx;
}

.rank-title {
  display: block;
  padding: 22rpx 0 12rpx;
  font-family: 'Songti SC', 'STSong', serif;
  font-size: 28rpx;
  font-weight: 600;
  letter-spacing: 3rpx;
  color: #1b232b;
}

.rank-row {
  display: flex;
  align-items: center;
  padding: 18rpx 0;
  border-bottom: 1rpx dashed #f0eae0;
}

.rank-row:last-child {
  border-bottom: none;
}

.rn {
  width: 132rpx;
  font-size: 26rpx;
  color: #3a3733;
}

.rbar {
  flex: 1;
  height: 10rpx;
  margin: 0 18rpx;
  border-radius: 999rpx;
  background: #f0eae0;
  overflow: hidden;
}

.rbar-i {
  height: 100%;
  border-radius: 999rpx;
  background: linear-gradient(90deg, #c9a063, #9c2b2b);
}

.rv {
  width: 40rpx;
  text-align: right;
  font-size: 26rpx;
  color: #9c2b2b;
}

.rank-note {
  display: block;
  margin-top: 16rpx;
  padding: 16rpx 18rpx;
  background: #f7f4ee;
  border-radius: 16rpx;
  font-size: 20rpx;
  line-height: 1.8;
  color: #a9a196;
}

/* 选中区县 */
.sel-head {
  display: flex;
  align-items: center;
  margin: 10rpx 24rpx 0;
  padding: 22rpx 24rpx;
  background: #fff;
  border-radius: 24rpx;
  border: 1rpx solid #f0eae0;
}

.sel-seal {
  width: 76rpx;
  height: 76rpx;
  margin-right: 20rpx;
  border-radius: 18rpx;
  background: linear-gradient(150deg, #b8433a, #7a1b1b);
  color: #fff;
  font-family: 'Songti SC', 'STSong', serif;
  font-size: 34rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}

.sel-copy {
  flex: 1;
}

.sel-name {
  display: block;
  font-family: 'Songti SC', 'STSong', serif;
  font-size: 34rpx;
  font-weight: 600;
  letter-spacing: 3rpx;
  color: #1b232b;
}

.sel-tag {
  display: block;
  margin-top: 4rpx;
  font-size: 20rpx;
  letter-spacing: 1rpx;
  color: #a9a196;
}

.sel-reset {
  padding: 8rpx 22rpx;
  border: 1rpx solid #ece5d8;
  border-radius: 999rpx;
  font-size: 22rpx;
  color: #7a746a;
}

.stat-row {
  display: flex;
  margin: 20rpx 24rpx 0;
}

.stat-box {
  flex: 1;
  margin-right: 16rpx;
  padding: 20rpx 22rpx;
  background: linear-gradient(180deg, #fdfbf7, #f7f2e9);
  border: 1rpx solid #f0eae0;
  border-radius: 20rpx;
}

.stat-box:last-child {
  margin-right: 0;
}

.sb-n {
  display: block;
  font-family: 'Songti SC', 'STSong', serif;
  font-size: 40rpx;
  color: #9c2b2b;
}

.sb-l {
  font-size: 19rpx;
  letter-spacing: 2rpx;
  color: #a9a196;
}

/* 列表 */
.list {
  margin: 0 24rpx;
  overflow: hidden;
}

.p-item {
  display: flex;
  align-items: center;
  padding: 20rpx 22rpx;
  border-bottom: 1rpx solid #f8f3ea;
}

.p-item:last-child {
  border-bottom: none;
}

.p-img {
  width: 120rpx;
  height: 120rpx;
  margin-right: 20rpx;
  border-radius: 16rpx;
  background: #eae3d6;
}

.p-body {
  flex: 1;
  min-width: 0;
}

.p-name {
  display: block;
  font-family: 'Songti SC', 'STSong', serif;
  font-size: 28rpx;
  color: #1b232b;
}

.p-meta {
  display: flex;
  align-items: center;
  margin-top: 10rpx;
}

.p-region {
  margin-left: 12rpx;
  font-size: 20rpx;
  color: #a9a196;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.p-go {
  font-size: 32rpx;
  color: #cdc4b6;
  margin-left: 12rpx;
}

.a-item {
  padding: 22rpx 22rpx 22rpx 24rpx;
  border-bottom: 1rpx solid #f8f3ea;
  border-left: 4rpx solid rgba(201, 160, 99, 0.5);
}

.a-item:last-child {
  border-bottom: none;
}

.a-name {
  display: block;
  font-family: 'Songti SC', 'STSong', serif;
  font-size: 27rpx;
  color: #1b232b;
}

.a-loc {
  display: block;
  margin-top: 6rpx;
  font-size: 20rpx;
  color: #a9a196;
}

/* 空态 */
.empty-box {
  margin: 40rpx 24rpx 0;
  padding: 50rpx 24rpx;
  background: #fff;
  border: 1rpx solid #f0eae0;
  border-radius: 24rpx;
  text-align: center;
}

.empty-seal {
  width: 96rpx;
  height: 96rpx;
  margin: 0 auto;
  border-radius: 22rpx;
  background: linear-gradient(150deg, #b8433a, #7a1b1b);
  color: #fff;
  font-family: 'Songti SC', 'STSong', serif;
  font-size: 40rpx;
  display: flex;
  align-items: center;
  justify-content: center;
}

.empty-txt {
  display: block;
  margin-top: 20rpx;
  font-size: 24rpx;
  color: #a9a196;
}

.empty-btn {
  width: 320rpx;
  margin: 26rpx auto 0;
}
</style>
