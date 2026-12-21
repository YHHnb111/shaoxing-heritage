<template>
  <view class="page" v-if="data">
    <image class="cover" :src="resolveUrl(data.coverImage)" mode="aspectFill" />

    <view class="info card">
      <view class="title">{{ data.title }}</view>
      <view class="type">{{ data.type }}</view>
      <view class="row">
        <text class="label">活动地点</text><text class="value">{{ data.location }}</text>
      </view>
      <view class="row">
        <text class="label">开始时间</text><text class="value">{{ formatTime(data.startTime) }}</text>
      </view>
      <view class="row">
        <text class="label">结束时间</text><text class="value">{{ formatTime(data.endTime) }}</text>
      </view>
      <view class="row">
        <text class="label">报名截止</text><text class="value">{{ formatTime(data.signupDeadline) }}</text>
      </view>
      <view class="row">
        <text class="label">报名人数</text>
        <text class="value">{{ data.signedCount }} / {{ data.maxCount }}</text>
      </view>
    </view>

    <view class="section card">
      <view class="h-title">活动介绍</view>
      <view class="content rich">{{ data.content }}</view>
    </view>

    <view class="bottom-bar">
      <view class="bar-btn" :class="{ joined: myReg }" @click="handleClick">
        {{ buttonText }}
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed } from 'vue'
import { onLoad } from '@dcloudio/uni-app'
import { activityDetail } from '../../api/activity'
import { registerActivity, myRegistration, cancelRegistration } from '../../api/registration'
import { useUserStore } from '../../store/user'
import { resolveUrl } from '../../utils/config'

const userStore = useUserStore()
const data = ref(null)
const myReg = ref(null)

const buttonText = computed(() => {
  if (data.value.status !== 1) return '活动已结束'
  return myReg.value ? '已报名 · 点击取消' : '立即报名'
})

function formatTime(t) {
  return t ? t.replace('T', ' ').slice(0, 16) : '待定'
}

async function checkReg() {
  if (!userStore.token) return
  const res = await myRegistration()
  const found = (res.data || []).find(
    (r) => r.activityId === data.value.id && r.status !== 3)
  myReg.value = found ? found.id : null
}

async function handleClick() {
  if (data.value.status !== 1) {
    uni.showToast({ title: '活动已结束', icon: 'none' })
    return
  }
  if (!userStore.token) {
    uni.showToast({ title: '请先登录', icon: 'none' })
    uni.navigateTo({ url: '/pages/login/index' })
    return
  }
  if (myReg.value) {
    await cancelRegistration(myReg.value)
    uni.showToast({ title: '已取消报名', icon: 'success' })
    myReg.value = null
  } else {
    await registerActivity(data.value.id)
    uni.showToast({ title: '报名成功', icon: 'success' })
    await checkReg()
  }
  data.value = (await activityDetail(data.value.id)).data
}

onLoad((opts) => {
  activityDetail(opts.id).then(async (r) => {
    data.value = r.data
    checkReg()
  })
})
</script>

<style lang="scss" scoped>
.cover {
  width: 100%;
  height: 380rpx;
}

.info {
  margin: -40rpx 24rpx 0;
  position: relative;
  padding: 28rpx;
}

.title {
  font-size: 36rpx;
  font-weight: 700;
}

.type {
  font-size: 22rpx;
  color: #9d2933;
  margin: 12rpx 0;
}

.row {
  display: flex;
  padding: 12rpx 0;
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

.bottom-bar {
  height: 120rpx;
  padding: 16rpx 24rpx;
}

.bar-btn {
  background: #9d2933;
  color: #fff;
  border-radius: 44rpx;
  text-align: center;
  padding: 22rpx 0;
  font-size: 30rpx;
}

.bar-btn.joined {
  background: #fff;
  color: #c9a063;
  border: 1rpx solid #c9a063;
}
</style>
