<template>
  <view class="page">
    <view class="list">
      <view class="item card" v-for="a in list" :key="a.id"
            @click="goDetail(a.id)">
        <image class="img" :src="resolveUrl(a.coverImage)" mode="aspectFill" />
        <view class="info">
          <view class="title ellipsis">{{ a.title }}</view>
          <view class="type">{{ a.type }}</view>
          <view class="meta ellipsis">{{ formatTime(a.startTime) }} · {{ a.location }}</view>
          <view class="count">已报名 {{ a.signedCount }}/{{ a.maxCount }}</view>
        </view>
      </view>
    </view>

    <view class="empty" v-if="!list.length && !loading">暂无活动</view>
    <view class="load-tip" v-if="list.length">
      {{ noMore ? '没有更多了' : '上拉加载更多' }}
    </view>
  </view>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { onReachBottom } from '@dcloudio/uni-app'
import { activityPage } from '../../api/activity'
import { resolveUrl } from '../../utils/config'

const loading = ref(false)
const list = ref([])
const noMore = ref(false)
const query = reactive({ current: 1, size: 6 })

async function loadData(reset = false) {
  if (loading.value) return
  if (reset) {
    query.current = 1
    noMore.value = false
    list.value = []
  }
  loading.value = true
  try {
    const res = await activityPage(query)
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
  uni.navigateTo({ url: '/pages/activity/detail?id=' + id })
}

onReachBottom(() => {
  if (!noMore.value) loadData()
})

loadData(true)
</script>

<style lang="scss" scoped>
.list {
  padding: 20rpx 24rpx;
}

.item {
  display: flex;
  padding: 18rpx;
  margin-bottom: 18rpx;
}

.img {
  width: 220rpx;
  height: 180rpx;
  border-radius: 10rpx;
}

.info {
  flex: 1;
  margin-left: 22rpx;
  display: flex;
  flex-direction: column;
}

.title {
  font-size: 30rpx;
  font-weight: 600;
}

.type {
  display: inline-block;
  font-size: 20rpx;
  color: #9d2933;
  background: rgba(157, 41, 51, 0.1);
  padding: 4rpx 14rpx;
  border-radius: 16rpx;
  margin: 10rpx 0;
  align-self: flex-start;
}

.meta {
  font-size: 22rpx;
  color: #888;
}

.count {
  font-size: 22rpx;
  color: #c9a063;
  margin-top: auto;
}

.load-tip {
  text-align: center;
  color: #aaa;
  font-size: 24rpx;
  padding: 20rpx 0 40rpx;
}
</style>
