<template>
  <view class="page" v-if="data">
    <view class="head card">
      <image class="avatar" :src="resolveUrl(data.avatar)" mode="aspectFill" />
      <view class="base">
        <view class="name">{{ data.name }}</view>
        <view class="level">{{ data.level }}</view>
        <view class="info-row">
          <text class="label">性别</text>
          <text class="value">{{ data.gender === 1 ? '男' : data.gender === 2 ? '女' : '未知' }}</text>
        </view>
        <view class="info-row">
          <text class="label">地区</text>
          <text class="value">{{ data.region }}</text>
        </view>
        <view class="info-row" v-if="data.heritageId">
          <text class="label">代表项目</text>
          <text class="link" @click="goHeritage">查看项目</text>
        </view>
      </view>
    </view>

    <view class="section card">
      <view class="h-title">人物简介</view>
      <view class="content">{{ data.intro }}</view>
    </view>

    <view class="section card">
      <view class="h-title">详细事迹</view>
      <view class="content rich">{{ data.content }}</view>
    </view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { inheritorDetail } from '../../api/inheritor'
import { resolveUrl } from '../../utils/config'

const data = ref(null)

onLoad((opts) => {
  inheritorDetail(opts.id).then((r) => data.value = r.data)
})

function goHeritage() {
  uni.navigateTo({ url: '/pages/heritage/detail?id=' + data.value.heritageId })
}
</script>

<style lang="scss" scoped>
.head {
  margin: 24rpx;
  padding: 30rpx;
  display: flex;
}

.avatar {
  width: 180rpx;
  height: 180rpx;
  border-radius: 50%;
}

.base {
  flex: 1;
  margin-left: 28rpx;
}

.name {
  font-size: 36rpx;
  font-weight: 700;
}

.level {
  font-size: 24rpx;
  color: #c9a063;
  margin: 8rpx 0 16rpx;
}

.info-row {
  display: flex;
  padding: 8rpx 0;
}

.label {
  width: 130rpx;
  color: #999;
  font-size: 26rpx;
}

.value {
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
</style>
