<template>
  <view class="page">
    <view class="reg-list">
      <view class="reg-card card" v-for="r in list" :key="r.id">
        <view class="reg-top">
          <text class="reg-title" @click="goActivity(r.activityId)">
            {{ r.activityTitle || ('活动 #' + r.activityId) }}
          </text>
          <text class="reg-status" :class="'st-' + r.status">
            {{ statusText[r.status] }}
          </text>
        </view>
        <view class="reg-time">报名时间：{{ formatTime(r.createTime) }}</view>
        <view class="reg-actions">
          <view class="mini" v-if="r.status === 0 || r.status === 1"
                @click="doCancel(r)">取消报名</view>
        </view>
      </view>
    </view>

    <view class="empty" v-if="!list.length && !loading">暂无报名记录</view>
  </view>
</template>

<script setup>
import { ref } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import { myRegistration, cancelRegistration } from '../../api/registration'
import { activityDetail } from '../../api/activity'

const statusText = ['待审核', '已通过', '已拒绝', '已取消']
const loading = ref(false)
const list = ref([])

async function loadData() {
  loading.value = true
  try {
    const res = await myRegistration()
    const data = []
    for (const r of res.data || []) {
      let title = ''
      try {
        title = (await activityDetail(r.activityId)).data.title
      } catch (e) { /* ignore */ }
      data.push({ ...r, activityTitle: title })
    }
    list.value = data
  } finally {
    loading.value = false
  }
}

async function doCancel(r) {
  await cancelRegistration(r.id)
  uni.showToast({ title: '已取消报名', icon: 'success' })
  loadData()
}

function goActivity(id) {
  uni.navigateTo({ url: '/pages/activity/detail?id=' + id })
}

function formatTime(t) {
  return t ? t.replace('T', ' ').slice(0, 16) : ''
}

onShow(() => {
  loadData()
})
</script>

<style lang="scss" scoped>
.reg-list {
  padding: 20rpx 24rpx;
}

.reg-card {
  padding: 26rpx 28rpx;
  margin-bottom: 18rpx;
}

.reg-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.reg-title {
  font-size: 28rpx;
  font-weight: 600;
  flex: 1;
}

.reg-status {
  font-size: 24rpx;
}

.st-0 { color: #e6a23c; }
.st-1 { color: #67c23a; }
.st-2 { color: #f56c6c; }
.st-3 { color: #909399; }

.reg-time {
  color: #999;
  font-size: 23rpx;
  margin-top: 14rpx;
}

.reg-actions {
  display: flex;
  justify-content: flex-end;
  margin-top: 14rpx;
}

.mini {
  border: 1rpx solid #ddd;
  border-radius: 28rpx;
  padding: 10rpx 28rpx;
  font-size: 24rpx;
  color: #666;
}
</style>
