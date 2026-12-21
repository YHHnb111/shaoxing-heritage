<template>
  <view class="page">
    <!-- 搜索 -->
    <view class="search-bar">
      <input v-model="query.name" class="search-input" placeholder="搜索项目名称"
             confirm-type="search" @confirm="search" />
      <view class="search-btn" @click="search">搜索</view>
    </view>

    <!-- 分类 -->
    <scroll-view scroll-x class="cat-scroll">
      <view class="cat-tab" :class="{ active: !query.categoryId }"
            @click="selectCat(null)">全部</view>
      <view class="cat-tab" v-for="c in categories" :key="c.id"
            :class="{ active: query.categoryId === c.id }"
            @click="selectCat(c.id)">{{ c.name }}</view>
    </scroll-view>

    <!-- 级别 -->
    <scroll-view scroll-x class="cat-scroll level-scroll">
      <view class="cat-tab" :class="{ active: !query.level }"
            @click="selectLevel('')">全部级别</view>
      <view class="cat-tab" :class="{ active: query.level === '国家级非物质文化遗产' }"
            @click="selectLevel('国家级非物质文化遗产')">国家级</view>
      <view class="cat-tab" :class="{ active: query.level === '浙江省级非物质文化遗产' }"
            @click="selectLevel('浙江省级非物质文化遗产')">省级</view>
    </scroll-view>

    <!-- 列表 -->
    <view class="grid">
      <view class="item card" v-for="h in list" :key="h.id"
            @click="goDetail(h.id)">
        <image class="img" :src="resolveUrl(h.coverImage)" mode="aspectFill" />
        <view class="name ellipsis">{{ h.name }}</view>
        <view class="meta">
          <text class="level">{{ h.level }}</text>
          <text class="region">{{ h.region }}</text>
        </view>
      </view>
    </view>

    <view class="empty" v-if="!list.length && !loading">没有找到相关项目</view>
    <view class="load-tip" v-if="list.length">
      {{ noMore ? '没有更多了' : '上拉加载更多' }}
    </view>
  </view>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { onReachBottom } from '@dcloudio/uni-app'
import { heritagePage } from '../../api/heritage'
import { categoryList } from '../../api/category'
import { resolveUrl } from '../../utils/config'

const loading = ref(false)
const list = ref([])
const categories = ref([])
const noMore = ref(false)
const query = reactive({ current: 1, size: 6, categoryId: null, name: '', level: '' })

async function loadData(reset = false) {
  if (loading.value) return
  if (reset) {
    query.current = 1
    noMore.value = false
    list.value = []
  }
  loading.value = true
  try {
    const res = await heritagePage(query)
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

function selectLevel(lv) {
  query.level = lv
  loadData(true)
}

function search() {
  loadData(true)
}

function goDetail(id) {
  uni.navigateTo({ url: '/pages/heritage/detail?id=' + id })
}

onReachBottom(() => {
  if (!noMore.value) loadData()
})

categoryList().then((r) => categories.value = r.data)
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

.cat-scroll {
  white-space: nowrap;
  background: #fff;
  padding: 10rpx 16rpx 20rpx;
}

.level-scroll {
  padding-top: 0;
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

.grid {
  display: flex;
  flex-wrap: wrap;
  padding: 20rpx 16rpx;
}

.item {
  width: calc(50% - 16rpx);
  margin: 8rpx;
  overflow: hidden;
}

.img {
  width: 100%;
  height: 240rpx;
}

.name {
  padding: 14rpx 16rpx 0;
  font-size: 28rpx;
  font-weight: 600;
}

.meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 10rpx 16rpx 16rpx;
}

.level {
  font-size: 20rpx;
  color: #c9a063;
}

.region {
  font-size: 20rpx;
  color: #999;
}

.load-tip {
  text-align: center;
  color: #aaa;
  font-size: 24rpx;
  padding: 20rpx 0 40rpx;
}
</style>
