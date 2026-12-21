<template>
  <view class="page">
    <scroll-view scroll-x class="status-scroll">
      <view class="status-tab" :class="{ active: status === null }"
            @click="selectStatus(null)">全部</view>
      <view class="status-tab" v-for="t in statusTabs" :key="t.value"
            :class="{ active: status === t.value }"
            @click="selectStatus(t.value)">{{ t.label }}</view>
    </scroll-view>

    <view class="order-list">
      <view class="order-card card" v-for="o in list" :key="o.id">
        <view class="order-top">
          <text class="order-no">{{ o.orderNo }}</text>
          <text class="order-status" :style="{ color: statusColor[o.status] }">
            {{ statusText[o.status] }}
          </text>
        </view>
        <view class="order-body">
          <text class="amount">实付 ¥{{ o.payAmount }}</text>
          <text class="time">{{ formatTime(o.createTime) }}</text>
        </view>
        <view class="order-actions">
          <view class="mini" v-if="o.status === 0" @click="doCancel(o)">取消订单</view>
          <view class="mini primary" v-if="o.status === 0" @click="doPay(o)">模拟支付</view>
          <view class="mini primary" v-if="o.status === 2" @click="doConfirm(o)">确认收货</view>
        </view>
      </view>
    </view>

    <view class="empty" v-if="!list.length && !loading">暂无订单</view>
  </view>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { onReachBottom } from '@dcloudio/uni-app'
import { orderPage, cancelOrder, confirmOrder, mockPay } from '../../api/order'

const statusText = ['待付款', '待发货', '待收货', '已完成', '退款', '已取消']
const statusColor = ['#e6a23c', '#409eff', '#409eff', '#67c23a', '#f56c6c', '#909399']
const statusTabs = [
  { label: '待付款', value: 0 },
  { label: '待发货', value: 1 },
  { label: '待收货', value: 2 },
  { label: '已完成', value: 3 },
  { label: '已取消', value: 5 }
]

const loading = ref(false)
const list = ref([])
const status = ref(null)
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
    query.status = status.value
    const res = await orderPage(query)
    list.value = reset ? res.data.records : list.value.concat(res.data.records)
    if (list.value.length >= res.data.total) noMore.value = true
    query.current += 1
  } finally {
    loading.value = false
  }
}

function selectStatus(v) {
  status.value = v
  loadData(true)
}

async function doPay(o) {
  await mockPay(o.id)
  uni.showToast({ title: '支付成功', icon: 'success' })
  loadData(true)
}

async function doCancel(o) {
  await cancelOrder(o.id)
  uni.showToast({ title: '已取消', icon: 'success' })
  loadData(true)
}

async function doConfirm(o) {
  await confirmOrder(o.id)
  uni.showToast({ title: '已确认收货', icon: 'success' })
  loadData(true)
}

function formatTime(t) {
  return t ? t.replace('T', ' ').slice(0, 16) : ''
}

onReachBottom(() => {
  if (!noMore.value) loadData()
})

loadData(true)
</script>

<style lang="scss" scoped>
.status-scroll {
  white-space: nowrap;
  background: #fff;
  padding: 16rpx;
}

.status-tab {
  display: inline-block;
  padding: 12rpx 30rpx;
  margin: 0 8rpx;
  font-size: 26rpx;
  color: #666;
  border-radius: 28rpx;
  border: 1rpx solid #e8e4dc;
}

.status-tab.active {
  background: #9d2933;
  color: #fff;
  border-color: #9d2933;
}

.order-list {
  padding: 20rpx 24rpx;
}

.order-card {
  padding: 26rpx 28rpx;
  margin-bottom: 18rpx;
}

.order-top {
  display: flex;
  justify-content: space-between;
  margin-bottom: 14rpx;
}

.order-no {
  font-size: 25rpx;
  font-weight: 600;
}

.order-status {
  font-size: 25rpx;
}

.order-body {
  display: flex;
  justify-content: space-between;
}

.amount {
  color: #9d2933;
  font-weight: 600;
  font-size: 27rpx;
}

.time {
  color: #999;
  font-size: 23rpx;
}

.order-actions {
  display: flex;
  justify-content: flex-end;
  margin-top: 16rpx;
}

.mini {
  border: 1rpx solid #ddd;
  border-radius: 28rpx;
  padding: 10rpx 28rpx;
  font-size: 24rpx;
  color: #666;
  margin-left: 16rpx;
}

.mini.primary {
  background: #9d2933;
  color: #fff;
  border-color: #9d2933;
}
</style>
