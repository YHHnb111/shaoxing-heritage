<template>
  <view class="page">
    <!-- 分类 -->
    <scroll-view scroll-x class="cat-scroll">
      <view class="cat-tab" :class="{ active: !query.categoryId }"
            @click="selectCat(null)">全部</view>
      <view class="cat-tab" v-for="c in categories" :key="c.id"
            :class="{ active: query.categoryId === c.id }"
            @click="selectCat(c.id)">{{ c.name }}</view>
    </scroll-view>

    <!-- 影像列表 -->
    <view class="list">
      <view class="item card" v-for="v in list" :key="v.id" @click="goDetail(v.id)">
        <view class="cover-wrap">
          <image class="cover" :src="resolveUrl(v.coverImage)" mode="aspectFill" />
          <view class="play-mask">
            <text class="play-icon">▶</text>
          </view>
          <text class="duration" v-if="v.duration">{{ v.duration }}</text>
        </view>
        <view class="info">
          <view class="title ellipsis">{{ v.title }}</view>
          <view class="meta">
            <text class="cat" v-if="v.categoryName">{{ v.categoryName }}</text>
            <text class="views">播放 {{ v.viewCount }}</text>
          </view>
        </view>
      </view>
    </view>

    <view class="empty" v-if="!list.length && !loading">暂无非遗影像</view>
    <view class="load-tip" v-if="list.length">
      {{ noMore ? '没有更多了' : '上拉加载更多' }}
    </view>
  </view>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { onReachBottom } from '@dcloudio/uni-app'
import { videoPage } from '../../api/video'
import { videoCategoryList } from '../../api/video-category'
import { resolveUrl } from '../../utils/config'

const loading = ref(false)
const list = ref([])
const categories = ref([])
const noMore = ref(false)
const query = reactive({ current: 1, size: 6, categoryId: null })

async function loadData(reset = false) {
  if (loading.value) return
  if (reset) {
    query.current = 1
    noMore.value = false
    list.value = []
  }
  loading.value = true
  try {
    const res = await videoPage(query)
    const records = res.data.records
    list.value = reset ? records : list.value.concat(records)
    if (list.value.length >= res.data.total) noMore.value = true
    query.current += 1
  } finally {
    loading.value = false
  }
}

function selectCat(id) {
  query.categoryId = id
  loadData(true)
}

function goDetail(id) {
  uni.navigateTo({ url: '/pages/video/detail?id=' + id })
}

onReachBottom(() => {
  if (!noMore.value) loadData()
})

videoCategoryList().then((r) => categories.value = r.data || []).catch(() => {})
loadData(true)
</script>

<style lang="scss" scoped>
.cat-scroll {
  white-space: nowrap;
  background: #fff;
  padding: 20rpx 16rpx;
}

.cat-tab {
  display: inline-block;
  padding: 12rpx 32rpx;
  margin: 0 8rpx;
  font-size: 26rpx;
  color: #666;
  border-radius: 28rpx;
  border: 1rpx solid #e8e4dc;
}

.cat-tab.active {
  background: #9d2933;
  color: #fff;
  border-color: #9d2933;
}

.list {
  padding: 20rpx 24rpx;
}

.item {
  margin-bottom: 24rpx;
  overflow: hidden;
}

.cover-wrap {
  position: relative;
}

.cover {
  width: 100%;
  height: 380rpx;
}

.play-mask {
  position: absolute;
  left: 0;
  top: 0;
  right: 0;
  bottom: 0;
  display: flex;
  align-items: center;
  justify-content: center;
}

.play-icon {
  width: 88rpx;
  height: 88rpx;
  line-height: 88rpx;
  text-align: center;
  border-radius: 50%;
  background: rgba(0, 0, 0, 0.45);
  color: #fff;
  font-size: 32rpx;
}

.duration {
  position: absolute;
  right: 16rpx;
  bottom: 16rpx;
  padding: 4rpx 14rpx;
  border-radius: 8rpx;
  background: rgba(0, 0, 0, 0.6);
  color: #fff;
  font-size: 22rpx;
}

.info {
  padding: 20rpx 24rpx 24rpx;
}

.title {
  font-size: 30rpx;
  font-weight: 600;
}

.meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 12rpx;
}

.cat {
  font-size: 22rpx;
  color: #c9a063;
}

.views {
  font-size: 22rpx;
  color: #999;
}

.load-tip {
  text-align: center;
  color: #aaa;
  font-size: 24rpx;
  padding: 10rpx 0 40rpx;
}
</style>
