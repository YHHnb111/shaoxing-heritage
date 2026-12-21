<template>
  <view class="login-page">
    <view class="logo-box">
      <view class="logo">遗</view>
      <view class="app-name">绍兴非遗</view>
      <view class="app-desc">数字展示平台</view>
    </view>

    <view class="form card">
      <view class="field">
        <input v-model="form.username" placeholder="请输入用户名" class="input" />
      </view>
      <view class="field">
        <input v-model="form.password" placeholder="请输入密码" password
               class="input" />
      </view>
      <button class="submit" @click="handleLogin">登 录</button>
      <view class="links">
        <text class="tip">测试账号 user / user123</text>
        <text class="register" @click="goRegister">立即注册</text>
      </view>
    </view>
  </view>
</template>

<script setup>
import { reactive } from 'vue'
import { login } from '../../api/auth'
import { useUserStore } from '../../store/user'

const userStore = useUserStore()
const form = reactive({ username: '', password: '' })

async function handleLogin() {
  if (!form.username || !form.password) {
    uni.showToast({ title: '请输入账号密码', icon: 'none' })
    return
  }
  const res = await login(form)
  userStore.setLogin(res.data)
  uni.showToast({ title: '登录成功', icon: 'success' })
  const pages = getCurrentPages()
  const redirect = pages.length > 1 ? null : null
  setTimeout(() => {
    uni.switchTab({ url: '/pages/index/index' })
  }, 500)
}

function goRegister() {
  uni.navigateTo({ url: '/pages/register/index' })
}
</script>

<style lang="scss" scoped>
.login-page {
  min-height: 100vh;
  background: linear-gradient(180deg, #9d2933 0%, #7a1f27 40%, #f7f5f0 40%);
}

.logo-box {
  text-align: center;
  padding: 90rpx 0 60rpx;
}

.logo {
  width: 120rpx;
  height: 120rpx;
  background: #fff;
  color: #9d2933;
  border-radius: 28rpx;
  font-size: 60rpx;
  font-weight: 700;
  display: inline-flex;
  align-items: center;
  justify-content: center;
}

.app-name {
  color: #fff;
  font-size: 40rpx;
  font-weight: 700;
  margin-top: 24rpx;
}

.app-desc {
  color: rgba(255, 255, 255, 0.8);
  font-size: 24rpx;
  margin-top: 8rpx;
}

.form {
  margin: 0 48rpx;
  padding: 48rpx 40rpx;
}

.field {
  margin-bottom: 30rpx;
}

.input {
  border: 1rpx solid #e8e4dc;
  border-radius: 12rpx;
  padding: 22rpx 24rpx;
  font-size: 28rpx;
}

.submit {
  background: #9d2933;
  color: #fff;
  border-radius: 44rpx;
  margin-top: 16rpx;
  font-size: 32rpx;
}

.links {
  display: flex;
  justify-content: space-between;
  margin-top: 28rpx;
}

.tip {
  font-size: 22rpx;
  color: #999;
}

.register {
  font-size: 26rpx;
  color: #9d2933;
}
</style>
