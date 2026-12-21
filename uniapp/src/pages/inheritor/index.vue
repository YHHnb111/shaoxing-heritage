<template>
  <view class="page">
    <view class="search-bar">
      <input v-model="name" class="search-input" placeholder="搜索传承人姓名"
             confirm-type="search" @confirm="search" />
      <view class="search-btn" @click="search">搜索</view>
    </view>

    <view class="grid">
      <view class="item card" v-for="p in list" :key="p.id"
            @click="goDetail(p.id)">
        <image class="avatar" :src="resolveUrl(p.avatar)" mode="aspectFill" />
        <view class="name ellipsis">{{ p.name }}</view>
        <view class="level">{{ p.level }}</view>
        <view class="region">{{ p.region }}</view>
      </view>
    </view>

    <view class="empty" v-if="!list.length && !loading">没有找到相关传承人</view>
    <view class="load-tip" v-if="list.length">
      {{ noMore ? '没有更多了' : '上拉加载更多' }}
    </view>
  </view>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { onReachBottom } from '@dcloudio/uni-app'
import { inheritorPage } from '../../api/inheritor'
import { resolveUrl } from '../../utils/config'

const loading = ref(false)
const list = ref([])
const name = ref('')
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
    query.name = name.value
    const res = await inheritorPage(query)
    list.value = reset ? res.data.records : list.value.concat(res.data.records)
    if (list.value.length >= res.data.total) noMore.value = true
    query.current += 1
  } finally {
    loading.value = false
  }
}

function search() {
  loadData(true)
}

function goDetail(id) {
  uni.navigateTo({ url: '/pages/inheritor/detail?id=' + id })
}

onReachBottom(() => {
  if (!noMore.value) loadData()
})

loadData(true)
</script>

<style lang="scss" scoped>
.search-bar {
  display: flex;
  align-items: center;
  padding: 20rpx 24rpx;
  background: #fff;
}

.search-input {
  flex: 1;
  background: #f4f1ea;
  border-radius: 32rpx;
  padding: 14rpx 28rpx;
  font-size: 26rpx;
}

.search-btn {
  color: #9d2933;
  font-size: 28rpx;
  margin-left: 24rpx;
}

.grid {
  display: flex;
  flex-wrap: wrap;
  padding: 20rpx 16rpx;
}

.item {
  width: calc(50% - 16rpx);
  margin: 8rpx;
  padding: 30rpx 16rpx;
  text-align: center;
}

.avatar {
  width: 140rpx;
  height: 140rpx;
  border-radius: 50%;
}

.name {
  font-size: 30rpx;
  font-weight: 600;
  margin-top: 16rpx;
}

.level {
  font-size: 22rpx;
  color: #c9a063;
  margin-top: 8rpx;
}

.region {
  font-size: 22rpx;
  color: #999;
  margin-top: 4rpx;
}

.load-tip {
  text-align: center;
  color: #aaa;
  font-size: 24rpx;
  padding: 20rpx 0 40rpx;
}
</style>
