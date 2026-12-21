<template>
  <div class="ai-page container">
    <!-- 会话侧边栏 -->
    <aside class="sidebar">
      <button class="new-btn" @click="newSession">＋ 新建对话</button>
      <div class="session-scroll">
        <div v-for="s in sessions" :key="s.id"
             class="session-item"
             :class="{ active: s.id === currentSessionId }"
             @click="selectSession(s.id)">
          <span class="session-title">{{ s.title }}</span>
          <span class="session-del" @click.stop="removeSession(s.id)">✕</span>
        </div>
        <p v-if="!sessions.length" class="side-empty">暂无历史对话</p>
      </div>
    </aside>

    <!-- 聊天主区 -->
    <section class="chat-box">
      <div ref="msgRef" class="messages">
        <div v-if="!messages.length" class="welcome">
          <div class="welcome-avatar">遗</div>
          <h2>你好，我是越小遗</h2>
          <p>绍兴非遗智能讲解员，有什么关于绍兴非遗的问题都可以问我</p>
          <div class="suggest">
            <button v-for="q in suggestions" :key="q" @click="send(q)">{{ q }}</button>
          </div>
        </div>

        <div v-for="(m, i) in messages" :key="i" class="msg-row" :class="m.role">
          <div class="avatar">{{ m.role === 'user' ? '我' : '遗' }}</div>
          <div class="bubble">{{ m.content }}</div>
        </div>

        <div v-if="loading" class="msg-row assistant">
          <div class="avatar">遗</div>
          <div class="bubble typing"><span></span><span></span><span></span></div>
        </div>
      </div>

      <div class="input-bar">
        <input v-model="input" type="text" placeholder="输入你的问题，回车发送…"
               @keyup.enter="send()" :disabled="loading" />
        <button class="send-btn" :disabled="loading || !input.trim()" @click="send()">发送</button>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref, nextTick, onMounted } from 'vue'
import {
  createSession, sessionList, messageList, sendChat, deleteSession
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
const msgRef = ref(null)

function scrollBottom() {
  nextTick(() => {
    if (msgRef.value) {
      msgRef.value.scrollTop = msgRef.value.scrollHeight
    }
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
  scrollBottom()
}

async function send(question) {
  const q = (typeof question === 'string' ? question : input.value).trim()
  if (!q || loading.value) return
  if (!currentSessionId.value) {
    await newSession()
  }
  input.value = ''
  messages.value.push({ role: 'user', content: q })
  loading.value = true
  scrollBottom()
  try {
    const res = await sendChat({ sessionId: currentSessionId.value, content: q })
    messages.value.push({ role: 'assistant', content: res.data })
    loadSessions()
  } finally {
    loading.value = false
    scrollBottom()
  }
}

async function removeSession(id) {
  await deleteSession(id)
  if (currentSessionId.value === id) {
    await loadSessions()
    if (sessions.value.length) {
      selectSession(sessions.value[0].id)
    } else {
      currentSessionId.value = null
      messages.value = []
    }
  } else {
    loadSessions()
  }
}

onMounted(async () => {
  await loadSessions()
  if (sessions.value.length) {
    selectSession(sessions.value[0].id)
  } else {
    newSession()
  }
})
</script>

<style scoped>
.ai-page {
  display: flex;
  gap: 18px;
  padding: 24px 0 40px;
  height: calc(100vh - 64px);
}

.sidebar {
  width: 260px;
  flex-shrink: 0;
  background: #fff;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
  display: flex;
  flex-direction: column;
  padding: 16px;
}

.new-btn {
  width: 100%;
  padding: 11px;
  background: var(--primary);
  color: #fff;
  border-radius: 8px;
  margin-bottom: 14px;
}

.session-scroll {
  flex: 1;
  overflow-y: auto;
}

.session-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 10px 12px;
  border-radius: 8px;
  cursor: pointer;
  margin-bottom: 4px;
}

.session-item:hover {
  background: #f5f5f5;
}

.session-item.active {
  background: rgba(157, 41, 51, 0.1);
}

.session-title {
  font-size: 14px;
  color: var(--text-light);
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.session-item.active .session-title {
  color: var(--primary);
  font-weight: 600;
}

.session-del {
  color: #bbb;
  font-size: 12px;
  padding: 2px 6px;
  opacity: 0;
}

.session-item:hover .session-del {
  opacity: 1;
}

.session-del:hover {
  color: var(--primary);
}

.side-empty {
  text-align: center;
  color: var(--text-muted);
  font-size: 13px;
  padding-top: 30px;
}

.chat-box {
  flex: 1;
  background: #fff;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.messages {
  flex: 1;
  overflow-y: auto;
  padding: 26px;
  background: #faf9f7;
}

.welcome {
  text-align: center;
  padding: 60px 20px;
}

.welcome-avatar {
  width: 64px;
  height: 64px;
  border-radius: 50%;
  background: var(--primary);
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 28px;
  margin: 0 auto 18px;
}

.welcome h2 {
  font-size: 22px;
  margin-bottom: 8px;
}

.welcome p {
  color: var(--text-muted);
  font-size: 14px;
  margin-bottom: 26px;
}

.suggest {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  justify-content: center;
}

.suggest button {
  padding: 8px 16px;
  border: 1px solid var(--border);
  background: #fff;
  border-radius: 20px;
  font-size: 13px;
  color: var(--text-light);
}

.suggest button:hover {
  border-color: var(--primary);
  color: var(--primary);
}

.msg-row {
  display: flex;
  gap: 10px;
  margin-bottom: 18px;
}

.msg-row.user {
  flex-direction: row-reverse;
}

.avatar {
  width: 38px;
  height: 38px;
  border-radius: 50%;
  flex-shrink: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 15px;
  color: #fff;
}

.msg-row.assistant .avatar {
  background: var(--primary);
}

.msg-row.user .avatar {
  background: var(--gold, #c8a063);
}

.bubble {
  max-width: 70%;
  padding: 11px 15px;
  border-radius: 10px;
  font-size: 14px;
  line-height: 1.7;
  white-space: pre-wrap;
  word-break: break-word;
}

.msg-row.assistant .bubble {
  background: #fff;
  border: 1px solid var(--border);
}

.msg-row.user .bubble {
  background: var(--primary);
  color: #fff;
}

.typing {
  display: flex;
  gap: 5px;
  align-items: center;
}

.typing span {
  width: 7px;
  height: 7px;
  border-radius: 50%;
  background: #bbb;
  animation: blink 1.2s infinite;
}

.typing span:nth-child(2) {
  animation-delay: 0.2s;
}

.typing span:nth-child(3) {
  animation-delay: 0.4s;
}

@keyframes blink {
  0%, 100% { opacity: 0.3; }
  50% { opacity: 1; }
}

.input-bar {
  display: flex;
  gap: 12px;
  padding: 16px 20px;
  border-top: 1px solid var(--border);
}

.input-bar input {
  flex: 1;
  padding: 11px 16px;
  border: 1px solid var(--border);
  border-radius: 8px;
  font-size: 14px;
}

.input-bar input:focus {
  border-color: var(--primary);
}

.send-btn {
  padding: 0 28px;
  background: var(--primary);
  color: #fff;
  border-radius: 8px;
}

.send-btn:disabled {
  opacity: 0.5;
}
/* ===== 视觉增强：朱砂 · 鎏金 · 墨纸 ===== */
.sidebar {
  width: 268px;
  padding: 16px 14px;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: 0 20px 46px -44px rgba(28, 24, 20, 0.55);
}

.new-btn {
  padding: 12px;
  border-radius: var(--radius-pill);
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  font-size: 13px;
  letter-spacing: 0.14em;
  box-shadow: 0 14px 26px -20px rgba(122, 27, 27, 0.85);
  transition: all 0.3s var(--ease);
}

.new-btn:hover {
  filter: brightness(1.06);
}

.session-item {
  padding: 11px 12px;
  border-radius: 12px;
  transition: all 0.3s var(--ease);
}

.session-item:hover {
  background: rgba(201, 160, 99, 0.1);
}

.session-item.active {
  background: linear-gradient(120deg, rgba(201, 160, 99, 0.16), rgba(156, 43, 43, 0.07));
}

.welcome-avatar {
  font-family: var(--font-serif);
  font-size: 27px;
  background: linear-gradient(150deg, var(--primary-light), var(--primary-dark));
  box-shadow: 0 0 0 1px rgba(201, 160, 99, 0.6), 0 0 0 8px rgba(201, 160, 99, 0.1);
}

.welcome h2 {
  font-family: var(--font-serif);
  letter-spacing: 0.06em;
  color: var(--ink);
}

.suggest button {
  padding: 9px 18px;
  border-radius: var(--radius-pill);
  transition: all 0.3s var(--ease);
}

.suggest button:hover {
  transform: translateY(-2px);
  box-shadow: 0 12px 24px -20px rgba(122, 27, 27, 0.8);
}

.input-bar {
  padding: 16px 18px 18px;
  border-top: 1px solid var(--border-light);
  background: #fff;
}

.input-bar input {
  padding: 13px 20px;
  border: 1px solid transparent;
  border-radius: var(--radius-pill);
  background: var(--bg);
  transition: all 0.3s var(--ease);
}

.input-bar input::placeholder {
  color: #b6ae9f;
}

.input-bar input:focus {
  background: #fff;
  border-color: var(--gold);
  box-shadow: 0 0 0 4px rgba(201, 160, 99, 0.12);
}

.send-btn {
  padding: 0 30px;
  border-radius: var(--radius-pill);
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  font-size: 13.5px;
  letter-spacing: 0.16em;
  transition: all 0.3s var(--ease);
}

.send-btn:disabled {
  opacity: 0.42;
}
</style>
