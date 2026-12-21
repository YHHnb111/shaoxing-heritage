<template>
  <view class="page" v-if="data">
    <view class="cover-wrap">
      <image class="cover" :src="resolveUrl(data.coverImage)" mode="aspectFill" @click="previewCover" />
      <text class="cover-tip">点击查看大图</text>
    </view>

    <view class="info card">
      <view class="name">{{ data.name }}</view>
      <view class="tags">
        <text class="tag red">{{ data.level }}</text>
      </view>
      <view class="row">
        <text class="label">申报地区</text>
        <text class="value">{{ data.region }}</text>
      </view>
      <view class="row" v-if="inheritor">
        <text class="label">相关传承人</text>
        <text class="link" @click="goInheritor">{{ inheritor.name }}</text>
      </view>
      <view class="row">
        <text class="label">浏览次数</text>
        <text class="value">{{ data.viewCount }}</text>
      </view>
    </view>

    <view class="section card">
      <view class="h-title">项目简介</view>
      <view class="content">{{ data.description }}</view>
    </view>

    <view class="section card">
      <view class="h-title">项目详情</view>
      <view class="content rich">{{ data.content }}</view>
    </view>

    <view class="section card" v-if="data.videoUrl">
      <view class="h-title">相关影像</view>
      <video class="video" :src="resolveUrl(data.videoUrl)" :poster="resolveUrl(data.coverImage)"
             controls object-fit="contain" show-fullscreen-btn />
    </view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { heritageDetail } from '../../api/heritage'
import { inheritorDetail } from '../../api/inheritor'
import { post } from '../../utils/request'
import { resolveUrl } from '../../utils/config'

const data = ref(null)
const inheritor = ref(null)

onLoad((opts) => {
  const id = opts.id
  heritageDetail(id).then(async (r) => {
    data.value = r.data
    if (r.data.inheritorId) {
      inheritor.value = (await inheritorDetail(r.data.inheritorId)).data
    }
  })
  post('/portal/browse-log', { targetType: 1, targetId: Number(id) }).catch(() => {})
})

function goInheritor() {
  uni.navigateTo({ url: '/pages/inheritor/detail?id=' + data.value.inheritorId })
}

/* 图片大图预览：小程序原生能力，无需额外组件 */
function previewCover() {
  if (!data.value || !data.value.coverImage) return
  const url = resolveUrl(data.value.coverImage)
  uni.previewImage({ urls: [url], current: url })
}
</script>

<style lang="scss" scoped>
.cover {
  width: 100%;
  height: 420rpx;
  display: block;
}

.cover-wrap {
  position: relative;
}

.cover-tip {
  position: absolute;
  right: 20rpx;
  bottom: 20rpx;
  padding: 6rpx 18rpx;
  border-radius: 999rpx;
  background: rgba(20, 17, 15, 0.55);
  color: rgba(255, 255, 255, 0.9);
  font-size: 19rpx;
  letter-spacing: 1rpx;
}

.info {
  margin: -40rpx 24rpx 0;
  position: relative;
  padding: 30rpx;
}

.name {
  font-size: 38rpx;
  font-weight: 700;
}

.tags {
  margin: 16rpx 0;
}

.tag {
  font-size: 22rpx;
  padding: 6rpx 18rpx;
  border-radius: 20rpx;
}

.tag.red {
  background: rgba(157, 41, 51, 0.1);
  color: #9d2933;
}

.row {
  display: flex;
  padding: 14rpx 0;
  border-bottom: 1rpx solid #f2efe8;
}

.row:last-child {
  border-bottom: none;
}

.label {
  width: 160rpx;
  color: #999;
  font-size: 26rpx;
}

.value {
  flex: 1;
  font-size: 26rpx;
}

.link {
  color: #9d2933;
  font-size: 26rpx;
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
}

.rich {
  white-space: pre-wrap;
}

.video {
  width: 100%;
  height: 400rpx;
  border-radius: 12rpx;
  background: #000;
}
</style>
