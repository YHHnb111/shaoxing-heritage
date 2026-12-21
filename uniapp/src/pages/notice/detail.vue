<template>
  <view class="page" v-if="data">
    <view class="box card">
      <view class="title">{{ data.title }}</view>
      <view class="time">发布时间：{{ formatTime(data.publishTime) }}</view>
      <view class="divider"></view>
      <view class="content rich">{{ data.content }}</view>
    </view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { noticeDetail } from '../../api/notice'

const data = ref(null)

onLoad((opts) => {
  noticeDetail(opts.id).then((r) => data.value = r.data)
})

function formatTime(t) {
  return t ? t.replace('T', ' ').slice(0, 16) : ''
}
</script>

<style lang="scss" scoped>
.box {
  margin: 24rpx;
  padding: 36rpx 30rpx;
}

.title {
  font-size: 36rpx;
  font-weight: 700;
  line-height: 1.5;
}

.time {
  font-size: 23rpx;
  color: #999;
  margin-top: 16rpx;
}

.divider {
  height: 1rpx;
  background: #eee;
  margin: 26rpx 0;
}

.content {
  color: #555;
  font-size: 28rpx;
  line-height: 1.9;
}

.rich {
  white-space: pre-wrap;
}
</style>
