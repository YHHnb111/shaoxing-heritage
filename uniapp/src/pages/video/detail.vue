<template>
  <view class="page" v-if="data">
    <!-- 播放器 -->
    <video
      class="player"
      :src="resolveUrl(data.videoUrl)"
      :poster="resolveUrl(data.coverImage)"
      controls
      object-fit="contain"
      show-fullscreen-btn
      @play="onPlay"
    />

    <view class="info card">
      <view class="title">{{ data.title }}</view>
      <view class="meta">
        <text class="cat" v-if="catName">{{ catName }}</text>
        <text class="duration" v-if="data.duration">时长 {{ data.duration }}</text>
        <text class="views">播放 {{ data.viewCount }}</text>
      </view>
    </view>

    <view class="section card" v-if="data.content">
      <view class="h-title">影像简介</view>
      <view class="content">{{ data.content }}</view>
    </view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { videoDetail } from '../../api/video'
import { videoCategoryList } from '../../api/video-category'
import { post } from '../../utils/request'
import { resolveUrl } from '../../utils/config'

const data = ref(null)
const catName = ref('')
const reported = ref(false)

onLoad((opts) => {
  const id = opts.id
  videoDetail(id).then((r) => {
    data.value = r.data
    videoCategoryList().then((cr) => {
      const hit = (cr.data || []).find((x) => x.id === r.data.categoryId)
      catName.value = hit ? hit.name : ''
    }).catch(() => {})
  })
})

function onPlay() {
  if (reported.value || !data.value) return
  reported.value = true
  post('/portal/browse-log', { targetType: 2, targetId: Number(data.value.id) }).catch(() => {})
}
</script>

<style lang="scss" scoped>
.player {
  width: 100%;
  height: 420rpx;
  background: #000;
}

.info {
  margin: -30rpx 24rpx 0;
  position: relative;
  padding: 30rpx;
}

.title {
  font-size: 34rpx;
  font-weight: 700;
  line-height: 1.4;
}

.meta {
  display: flex;
  align-items: center;
  margin-top: 16rpx;
}

.cat {
  font-size: 22rpx;
  color: #9d2933;
  background: rgba(157, 41, 51, 0.08);
  padding: 6rpx 18rpx;
  border-radius: 20rpx;
  margin-right: 16rpx;
}

.duration,
.views {
  font-size: 22rpx;
  color: #999;
  margin-right: 20rpx;
}

.section {
  margin: 24rpx;
  padding: 28rpx;
}

.h-title {
  font-size: 30rpx;
  font-weight: 700;
  border-left: 8rpx solid #9d2933;
  padding-left: 14rpx;
  margin-bottom: 16rpx;
}

.content {
  color: #555;
  font-size: 27rpx;
  line-height: 1.8;
  white-space: pre-wrap;
}
</style>
