<template>
  <view class="page">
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

    <view class="empty" v-if="!list.length && !loading">暂无收藏</view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import { favoriteList } from '../../api/favorite'
import { productDetail } from '../../api/product'
import { resolveUrl } from '../../utils/config'

const loading = ref(false)
const list = ref([])

async function loadData() {
  loading.value = true
  try {
    const favs = (await favoriteList()).data || []
    const products = []
    for (const f of favs) {
      products.push((await productDetail(f.productId)).data)
    }
    list.value = products
  } finally {
    loading.value = false
  }
}

function goDetail(id) {
  uni.navigateTo({ url: '/pages/product/detail?id=' + id })
}

onShow(() => {
  loadData()
})
</script>

<style lang="scss" scoped>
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
</style>
