<template>
  <view class="page">
    <!-- 提问 -->
    <view class="ask card">
      <view class="ask-title" @click="showForm = !showForm">
        {{ showForm ? '收起提问' : '我要咨询' }}
        <text class="arrow">{{ showForm ? '▲' : '▼' }}</text>
      </view>
      <view class="ask-form" v-if="showForm">
        <view class="field">
          <input v-model="form.title" class="input" placeholder="咨询标题" />
        </view>
        <view class="field">
          <textarea v-model="form.content" class="textarea" placeholder="请描述您的问题"
                    :maxlength="500" />
        </view>
        <view class="submit" @click="submit">提交咨询</view>
      </view>
    </view>

    <!-- 记录 -->
    <view class="c-list">
      <view class="c-card card" v-for="c in list" :key="c.id">
        <view class="c-top">
          <text class="c-title">{{ c.title }}</text>
          <text class="c-status" :class="c.status === 1 ? 'replied' : 'pending'">
            {{ c.status === 1 ? '已回复' : '待回复' }}
          </text>
        </view>
        <view class="c-content">{{ c.content }}</view>
        <view class="reply" v-if="c.reply">
          <view class="reply-label">回复：</view>
          <view class="reply-text">{{ c.reply }}</view>
          <view class="reply-time">{{ formatTime(c.replyTime) }}</view>
        </view>
      </view>
    </view>

    <view class="empty" v-if="!list.length && !loading">暂无咨询记录</view>
  </view>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import { consultationAdd, myConsultation } from '../../api/consultation'

const loading = ref(false)
const showForm = ref(false)
const list = ref([])
const form = reactive({ title: '', content: '' })

async function loadData() {
  loading.value = true
  try {
    const res = await myConsultation()
    list.value = res.data || []
  } finally {
    loading.value = false
  }
}

async function submit() {
  if (!form.title || !form.content) {
    uni.showToast({ title: '请填写标题和内容', icon: 'none' })
    return
  }
  await consultationAdd(form)
  uni.showToast({ title: '提交成功', icon: 'success' })
  form.title = ''
  form.content = ''
  showForm.value = false
  loadData()
}

function formatTime(t) {
  return t ? t.replace('T', ' ').slice(0, 16) : ''
}

onShow(() => {
  loadData()
})
</script>

<style lang="scss" scoped>
.ask {
  margin: 24rpx;
  padding: 26rpx 28rpx;
}

.ask-title {
  font-size: 29rpx;
  font-weight: 600;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.arrow {
  font-size: 22rpx;
  color: #999;
}

.ask-form {
  margin-top: 22rpx;
}

.field {
  margin-bottom: 18rpx;
}

.input {
  border: 1rpx solid #e8e4dc;
  border-radius: 12rpx;
  padding: 18rpx 24rpx;
  font-size: 27rpx;
}

.textarea {
  width: 100%;
  box-sizing: border-box;
  border: 1rpx solid #e8e4dc;
  border-radius: 12rpx;
  padding: 18rpx 24rpx;
  font-size: 27rpx;
  height: 180rpx;
}

.submit {
  background: #9d2933;
  color: #fff;
  text-align: center;
  border-radius: 40rpx;
  padding: 20rpx 0;
  font-size: 28rpx;
}

.c-list {
  padding: 0 24rpx;
}

.c-card {
  padding: 26rpx 28rpx;
  margin-bottom: 18rpx;
}

.c-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.c-title {
  font-size: 28rpx;
  font-weight: 600;
}

.c-status {
  font-size: 23rpx;
}

.c-status.pending {
  color: #e6a23c;
}

.c-status.replied {
  color: #67c23a;
}

.c-content {
  color: #666;
  font-size: 26rpx;
  margin-top: 14rpx;
  line-height: 1.7;
}

.reply {
  background: #f7f5f0;
  border-radius: 12rpx;
  padding: 20rpx 24rpx;
  margin-top: 16rpx;
}

.reply-label {
  font-size: 25rpx;
  font-weight: 600;
  color: #9d2933;
}

.reply-text {
  font-size: 26rpx;
  color: #555;
  margin-top: 8rpx;
  line-height: 1.7;
}

.reply-time {
  font-size: 21rpx;
  color: #aaa;
  margin-top: 10rpx;
}
</style>
