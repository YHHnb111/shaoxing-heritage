<template>
  <view class="register-page">
    <view class="title">用户注册</view>
    <view class="form card">
      <view class="field">
        <input v-model="form.username" placeholder="请输入用户名" class="input" />
      </view>
      <view class="field">
        <input v-model="form.nickname" placeholder="昵称（选填，默认为用户名）" class="input" />
      </view>
      <view class="field">
        <input v-model="form.phone" placeholder="手机号（选填）" class="input" type="number" />
      </view>
      <view class="field">
        <input v-model="form.password" placeholder="请输入密码" password class="input" />
      </view>
      <view class="field">
        <input v-model="confirmPwd" placeholder="请再次输入密码" password class="input" />
      </view>
      <button class="submit" @click="handleRegister">注 册</button>
      <view class="login-link" @click="goLogin">已有账号？直接登录</view>
    </view>
  </view>
</template>

<script setup>
import { reactive, ref } from 'vue'
import { register } from '../../api/auth'

const form = reactive({ username: '', nickname: '', phone: '', password: '' })
const confirmPwd = ref('')

async function handleRegister() {
  if (!form.username || !form.password) {
    uni.showToast({ title: '请填写用户名和密码', icon: 'none' })
    return
  }
  if (form.password !== confirmPwd.value) {
    uni.showToast({ title: '两次密码不一致', icon: 'none' })
    return
  }
  await register(form)
  uni.showToast({ title: '注册成功', icon: 'success' })
  setTimeout(() => {
    uni.redirectTo({ url: '/pages/login/index' })
  }, 600)
}

function goLogin() {
  uni.redirectTo({ url: '/pages/login/index' })
}
</script>

<style lang="scss" scoped>
.register-page {
  min-height: 100vh;
  background: linear-gradient(180deg, #9d2933 0%, #7a1f27 30%, #f7f5f0 30%);
}

.title {
  text-align: center;
  color: #fff;
  font-size: 40rpx;
  font-weight: 700;
  padding: 80rpx 0 50rpx;
}

.form {
  margin: 0 48rpx;
  padding: 44rpx 40rpx;
}

.field {
  margin-bottom: 26rpx;
}

.input {
  border: 1rpx solid #e8e4dc;
  border-radius: 12rpx;
  padding: 20rpx 24rpx;
  font-size: 28rpx;
}

.submit {
  background: #9d2933;
  color: #fff;
  border-radius: 44rpx;
  margin-top: 14rpx;
  font-size: 32rpx;
}

.login-link {
  text-align: center;
  margin-top: 28rpx;
  font-size: 26rpx;
  color: #9d2933;
}
</style>
