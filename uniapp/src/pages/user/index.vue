<template>
  <view class="page">
    <!-- 用户信息 -->
    <view class="profile">
      <view class="avatar">
        {{ userStore.userInfo ? userStore.userInfo.username.slice(0, 1) : '客' }}
      </view>
      <view class="meta" v-if="userStore.token">
        <view class="name">{{ userStore.userInfo.username }}</view>
        <view class="role">
          {{ userStore.userInfo.role === 'admin' ? '管理员' : '普通用户' }}
        </view>
      </view>
      <view class="meta" v-else @click="goLogin">
        <view class="name">未登录</view>
        <view class="role">点击登录 / 注册</view>
      </view>
    </view>

    <!-- 功能菜单 -->
    <view class="menu card">
      <view class="menu-item" v-for="m in menus" :key="m.url" @click="goPage(m.url)">
        <text class="m-icon">{{ m.icon }}</text>
        <text class="m-text">{{ m.text }}</text>
        <text class="m-arrow">›</text>
      </view>
    </view>

    <view class="logout" v-if="userStore.token" @click="handleLogout">退出登录</view>
  </view>
</template>

<script setup>
import { useUserStore } from '../../store/user'

const userStore = useUserStore()

const menus = [
  { icon: '🤖', text: 'AI智能问答', url: '/pages/ai/index' },
  { icon: '📦', text: '我的订单', url: '/pages/order/index' },
  { icon: '📝', text: '我的报名', url: '/pages/registration/index' },
  { icon: '⭐', text: '我的收藏', url: '/pages/favorite/index' },
  { icon: '💬', text: '在线咨询', url: '/pages/consultation/index' }
]

function goLogin() {
  uni.navigateTo({ url: '/pages/login/index' })
}

function goPage(url) {
  if (!userStore.token) {
    uni.showToast({ title: '请先登录', icon: 'none' })
    uni.navigateTo({ url: '/pages/login/index' })
    return
  }
  uni.navigateTo({ url })
}

function handleLogout() {
  uni.showModal({
    title: '提示',
    content: '确定退出登录吗？',
    success: (res) => {
      if (res.confirm) {
        userStore.logout()
        uni.showToast({ title: '已退出', icon: 'none' })
      }
    }
  })
}
</script>

<style lang="scss" scoped>
.profile {
  background: linear-gradient(135deg, #9d2933, #7a1f27);
  padding: 60rpx 40rpx 80rpx;
  display: flex;
  align-items: center;
}

.avatar {
  width: 120rpx;
  height: 120rpx;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.2);
  color: #fff;
  text-align: center;
  line-height: 120rpx;
  font-size: 48rpx;
}

.meta {
  margin-left: 28rpx;
}

.name {
  color: #fff;
  font-size: 36rpx;
  font-weight: 700;
}

.role {
  color: rgba(255, 255, 255, 0.8);
  font-size: 24rpx;
  margin-top: 10rpx;
}

.menu {
  margin: -40rpx 24rpx 24rpx;
  position: relative;
  padding: 10rpx 28rpx;
}

.menu-item {
  display: flex;
  align-items: center;
  padding: 30rpx 0;
  border-bottom: 1rpx solid #f2efe8;
}

.menu-item:last-child {
  border-bottom: none;
}

.m-icon {
  font-size: 36rpx;
  margin-right: 22rpx;
}

.m-text {
  flex: 1;
  font-size: 29rpx;
}

.m-arrow {
  color: #ccc;
  font-size: 38rpx;
}

.logout {
  margin: 40rpx 24rpx;
  background: #fff;
  text-align: center;
  padding: 28rpx 0;
  border-radius: 14rpx;
  color: #9d2933;
  font-size: 30rpx;
}
</style>
