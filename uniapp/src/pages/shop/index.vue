<template>
  <view class="page">
    <view class="search-bar">
      <input v-model="name" class="search-input" placeholder="搜索商品"
             confirm-type="search" @confirm="search" />
      <view class="search-btn" @click="search">搜索</view>
    </view>

    <scroll-view scroll-x class="cat-scroll">
      <view class="cat-tab" :class="{ active: !query.categoryId }"
            @click="selectCat(null)">全部</view>
      <view class="cat-tab" v-for="c in categories" :key="c.id"
            :class="{ active: query.categoryId === c.id }"
            @click="selectCat(c.id)">{{ c.name }}</view>
    </scroll-view>

    <view class="grid">
      <view class="item card" v-for="p in list" :key="p.id"
            @click="goDetail(p.id)">
        <image class="img" :src="resolveUrl(p.coverImage)" mode="aspectFill" />
        <view class="name ellipsis-2">{{ p.name }}</view>
        <view class="bottom">
          <text class="price">¥{{ p.price }}</text>
          <text class="sales">已售{{ p.sales }}</text>
        </view>
      </view>
    </view>

    <view class="empty" v-if="!list.length && !loading">没有找到相关商品</view>
    <view class="load-tip" v-if="list.length">
      {{ noMore ? '没有更多了' : '上拉加载更多' }}
    </view>
  </view>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { onReachBottom } from '@dcloudio/uni-app'
import { productPage } from '../../api/product'
import { productCategoryList } from '../../api/product-category'
import { resolveUrl } from '../../utils/config'

const loading = ref(false)
const list = ref([])
const name = ref('')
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
    query.name = name.value
    const res = await productPage(query)
    list.value = reset ? res.data.records : list.value.concat(res.data.records)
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

function search() {
  loadData(true)
}

function goDetail(id) {
  uni.navigateTo({ url: '/pages/product/detail?id=' + id })
}

onReachBottom(() => {
  if (!noMore.value) loadData()
})

productCategoryList().then((r) => categories.value = r.data)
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
  height: 320rpx;
}

.name {
  padding: 14rpx 16rpx 0;
  font-size: 27rpx;
  height: 84rpx;
}

.bottom {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 10rpx 16rpx 18rpx;
}

.price {
  color: #9d2933;
  font-size: 32rpx;
  font-weight: 700;
}

.sales {
  font-size: 22rpx;
  color: #999;
}

.load-tip {
  text-align: center;
  color: #aaa;
  font-size: 24rpx;
  padding: 20rpx 0 40rpx;
}
</style>
