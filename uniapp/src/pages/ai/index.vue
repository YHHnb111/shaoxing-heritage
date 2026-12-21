<template>
  <view class="page">
    <!-- 会话切换 -->
    <scroll-view scroll-x class="session-bar">
      <view class="add-tab" @click="newSession">＋ 新建</view>
      <view v-for="s in sessions" :key="s.id" class="session-tab"
            :class="{ active: s.id === currentSessionId }"
            @click="selectSession(s.id)">{{ s.title }}</view>
    </scroll-view>

    <!-- 消息区 -->
    <scroll-view scroll-y class="msg-list" :scroll-into-view="scrollInto"
                 :scroll-with-animation="true">
      <view v-if="!messages.length" class="welcome">
        <view class="welcome-avatar">遗</view>
        <view class="welcome-title">你好，我是越小遗</view>
        <view class="welcome-desc">绍兴非遗智能讲解员，有问题尽管问我</view>
        <view class="suggest">
          <view v-for="q in suggestions" :key="q" class="suggest-item" @click="send(q)">{{ q }}</view>
        </view>
      </view>

      <view v-for="(m, i) in messages" :key="i" :id="'msg-' + i"
            class="msg-row" :class="m.role">
        <view class="avatar">{{ m.role === 'user' ? '我' : '遗' }}</view>
        <view class="bubble">{{ m.content }}</view>
      </view>

      <view v-if="loading" id="msg-loading" class="msg-row assistant">
        <view class="avatar">遗</view>
        <view class="bubble typing">
          <text class="dot"></text><text class="dot"></text><text class="dot"></text>
        </view>
      </view>
    </scroll-view>

    <!-- 输入区 -->
    <view class="input-bar">
      <input v-model="input" class="input" placeholder="输入问题…"
             confirm-type="send" @confirm="send()" :disabled="loading" />
      <view class="send-btn" :class="{ disabled: loading || !input.trim() }" @click="send()">发送</view>
    </view>
  </view>
</template>

<script setup>
import { ref, nextTick } from 'vue'
import {
  createSession, sessionList, messageList, sendChat
} from '../../api/ai'

const suggestions = [
  '绍兴有哪些国家级非遗项目？',
  '介绍一下越剧',
  '绍兴黄酒是怎么酿造的？',
  '兰亭书法节有什么活动？'
]

const sessions = ref([])
const currentSessionId = ref(null)
const messages = ref([])
const input = ref('')
const loading = ref(false)
const scrollInto = ref('')

function scrollToEnd() {
  nextTick(() => {
    scrollInto.value = ''
    nextTick(() => {
      scrollInto.value = loading.value ? 'msg-loading' : 'msg-' + (messages.value.length - 1)
    })
  })
}

async function loadSessions() {
  const res = await sessionList()
  sessions.value = res.data
}

async function newSession() {
  const res = await createSession()
  currentSessionId.value = res.data
  messages.value = []
  await loadSessions()
}

async function selectSession(id) {
  currentSessionId.value = id
  const res = await messageList(id)
  messages.value = res.data
  scrollToEnd()
}

async function send(question) {
  const q = (typeof question === 'string' ? question : input.value).trim()
  if (!q || loading.value) return
  if (!currentSessionId.value) {
    const res = await createSession()
    currentSessionId.value = res.data
    loadSessions()
  }
  input.value = ''
  messages.value.push({ role: 'user', content: q })
  loading.value = true
  scrollToEnd()
  try {
    const res = await sendChat({ sessionId: currentSessionId.value, content: q })
    messages.value.push({ role: 'assistant', content: res.data })
    loadSessions()
  } finally {
    loading.value = false
    scrollToEnd()
  }
}

;(async function init() {
  await loadSessions()
  if (sessions.value.length) {
    selectSession(sessions.value[0].id)
  } else {
    newSession()
  }
})()
</script>

<style lang="scss" scoped>
.page {
  display: flex;
  flex-direction: column;
  height: 100vh;
  background: #f7f5f0;
}

.session-bar {
  white-space: nowrap;
  background: #fff;
  padding: 16rpx 20rpx;
  border-bottom: 1rpx solid #eee;
}

.add-tab,
.session-tab {
  display: inline-block;
  padding: 10rpx 26rpx;
  margin-right: 12rpx;
  font-size: 25rpx;
  color: #666;
  border: 1rpx solid #e0ddd6;
  border-radius: 28rpx;
  max-width: 280rpx;
  overflow: hidden;
  text-overflow: ellipsis;
}

.add-tab {
  color: #9d2933;
  border-color: #9d2933;
}

.session-tab.active {
  background: #9d2933;
  color: #fff;
  border-color: #9d2933;
}

.msg-list {
  flex: 1;
  padding: 24rpx;
  box-sizing: border-box;
}

.welcome {
  padding: 70rpx 20rpx;
  text-align: center;
}

.welcome-avatar {
  width: 110rpx;
  height: 110rpx;
  border-radius: 50%;
  background: #9d2933;
  color: #fff;
  font-size: 48rpx;
  line-height: 110rpx;
  margin: 0 auto 24rpx;
}

.welcome-title {
  font-size: 34rpx;
  font-weight: 700;
  margin-bottom: 12rpx;
}

.welcome-desc {
  font-size: 26rpx;
  color: #999;
  margin-bottom: 36rpx;
}

.suggest {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
}

.suggest-item {
  padding: 14rpx 28rpx;
  margin: 10rpx;
  background: #fff;
  border: 1rpx solid #e0ddd6;
  border-radius: 30rpx;
  font-size: 25rpx;
  color: #555;
}

.msg-row {
  display: flex;
  margin-bottom: 26rpx;
}

.msg-row.user {
  flex-direction: row-reverse;
}

.avatar {
  width: 68rpx;
  height: 68rpx;
  border-radius: 50%;
  flex-shrink: 0;
  text-align: center;
  line-height: 68rpx;
  font-size: 26rpx;
  color: #fff;
}

.msg-row.assistant .avatar {
  background: #9d2933;
}

.msg-row.user .avatar {
  background: #c8a063;
}

.bubble {
  max-width: 480rpx;
  padding: 18rpx 24rpx;
  border-radius: 16rpx;
  font-size: 28rpx;
  line-height: 1.6;
  margin: 0 16rpx;
  word-break: break-word;
}

.msg-row.assistant .bubble {
  background: #fff;
  border: 1rpx solid #e8e4dc;
}

.msg-row.user .bubble {
  background: #9d2933;
  color: #fff;
}

.typing {
  display: flex;
  align-items: center;
}

.dot {
  width: 12rpx;
  height: 12rpx;
  border-radius: 50%;
  background: #bbb;
  margin-right: 8rpx;
  animation: blink 1.2s infinite;
}

.dot:nth-child(2) {
  animation-delay: 0.2s;
}

.dot:nth-child(3) {
  animation-delay: 0.4s;
}

@keyframes blink {
  0%, 100% { opacity: 0.3; }
  50% { opacity: 1; }
}

.input-bar {
  display: flex;
  align-items: center;
  padding: 16rpx 20rpx;
  background: #fff;
  border-top: 1rpx solid #eee;
  padding-bottom: calc(16rpx + env(safe-area-inset-bottom));
}

.input {
  flex: 1;
  height: 72rpx;
  padding: 0 24rpx;
  border: 1rpx solid #e0ddd6;
  border-radius: 36rpx;
  font-size: 28rpx;
}

.send-btn {
  margin-left: 16rpx;
  padding: 0 36rpx;
  height: 72rpx;
  line-height: 72rpx;
  background: #9d2933;
  color: #fff;
  border-radius: 36rpx;
  font-size: 28rpx;
}

.send-btn.disabled {
  opacity: 0.5;
}
</style>
