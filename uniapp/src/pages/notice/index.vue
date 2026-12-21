<template>
  <view class="page">
    <view class="list card">
      <view class="item" v-for="n in list" :key="n.id"
            @click="goDetail(n.id)">
        <view class="title ellipsis">{{ n.title }}</view>
        <view class="time">{{ formatTime(n.publishTime) }}</view>
      </view>
    </view>

    <view class="empty" v-if="!list.length && !loading">暂无公告</view>
    <view class="load-tip" v-if="list.length">
      {{ noMore ? '没有更多了' : '上拉加载更多' }}
    </view>
  </view>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { onReachBottom } from '@dcloudio/uni-app'
import { noticePage } from '../../api/notice'

const loading = ref(false)
const list = ref([])
const noMore = ref(false)
const query = reactive({ current: 1, size: 10 })

async function loadData(reset = false) {
  if (loading.value) return
  if (reset) {
    query.current = 1
    noMore.value = false
    list.value = []
  }
  loading.value = true
  try {
    const res = await noticePage(query)
    list.value = reset ? res.data.records : list.value.concat(res.data.records)
    if (list.value.length >= res.data.total) noMore.value = true
    query.current += 1
  } finally {
    loading.value = false
  }
}

function formatTime(t) {
  return t ? t.replace('T', ' ').slice(0, 10) : ''
}

function goDetail(id) {
  uni.navigateTo({ url: '/pages/notice/detail?id=' + id })
}

onReachBottom(() => {
  if (!noMore.value) loadData()
})

loadData(true)
</script>

<style lang="scss" scoped>
.list {
  margin: 24rpx;
}

.item {
  padding: 28rpx 24rpx;
  border-bottom: 1rpx solid #f2efe8;
}

.item:last-child {
  border-bottom: none;
}

.title {
  font-size: 29rpx;
  font-weight: 600;
}

.time {
  font-size: 22rpx;
  color: #999;
  margin-top: 10rpx;
}

.load-tip {
  text-align: center;
  color: #aaa;
  font-size: 24rpx;
  padding: 20rpx 0 40rpx;
}
</style>
