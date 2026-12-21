<template>
  <div class="auth-page">
    <div class="ring ring-a"></div>
    <div class="ring ring-b"></div>

    <div class="auth-wrap">
      <div class="brand">
        <span class="seal">遗</span>
        <p class="eyebrow">SHAOXING HERITAGE</p>
        <h1>成为传承的<br /><em>一位见证者</em></h1>
        <p class="brand-desc">
          注册后可以收藏非遗项目、预约文化活动、<br />
          选购非遗好物，还能与 AI 助手聊聊绍兴。
        </p>
        <ul class="brand-tags">
          <li>收藏</li>
          <li>预约</li>
          <li>购物</li>
          <li>AI 问答</li>
        </ul>
      </div>

      <div class="auth-card">
        <h2>用户注册</h2>
        <p class="auth-sub">创建账号，开启非遗之旅</p>
        <form @submit.prevent="handleRegister">
          <div class="field">
            <label>用户名</label>
            <input v-model="form.username" type="text" placeholder="请输入用户名" />
          </div>
          <div class="field">
            <label>昵称</label>
            <input v-model="form.nickname" type="text" placeholder="选填，默认为用户名" />
          </div>
          <div class="field">
            <label>手机号</label>
            <input v-model="form.phone" type="text" placeholder="选填" />
          </div>
          <div class="field">
            <label>密码</label>
            <input v-model="form.password" type="password" placeholder="请输入密码" />
          </div>
          <div class="field">
            <label>确认密码</label>
            <input v-model="confirmPwd" type="password" placeholder="请再次输入密码" />
          </div>
          <button class="btn submit" type="submit" :disabled="loading">
            {{ loading ? '注册中...' : '注 册' }}
          </button>
        </form>
        <p class="auth-foot">
          已有账号？<router-link to="/login" class="link">直接登录</router-link>
        </p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { reactive, ref } from 'vue'
import { useRouter } from 'vue-router'
import { register } from '../../api/auth'
import { showToast } from '../../utils/toast'

const router = useRouter()
const loading = ref(false)
const confirmPwd = ref('')
const form = reactive({ username: '', nickname: '', phone: '', password: '' })

async function handleRegister() {
  if (!form.username || !form.password) {
    showToast('请填写用户名和密码', 'warning')
    return
  }
  if (form.password !== confirmPwd.value) {
    showToast('两次输入的密码不一致', 'warning')
    return
  }
  loading.value = true
  try {
    await register(form)
    showToast('注册成功，请登录', 'success')
    router.push('/login')
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.auth-page {
  position: relative;
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px 24px;
  overflow: hidden;
  background: radial-gradient(ellipse 55% 60% at 12% 8%, rgba(201, 160, 99, 0.18), transparent 60%),
    radial-gradient(ellipse 60% 55% at 90% 92%, rgba(18, 10, 12, 0.55), transparent 62%),
    linear-gradient(150deg, #141110 0%, #331215 48%, #5e181a 100%);
}

.auth-page::after {
  content: '';
  position: absolute;
  inset: 0;
  background-image: repeating-linear-gradient(45deg, rgba(255, 255, 255, 0.022) 0 1px, transparent 1px 8px);
  pointer-events: none;
}

.ring {
  position: absolute;
  border-radius: 50%;
  border: 1px solid rgba(201, 160, 99, 0.18);
  pointer-events: none;
}

.ring-a {
  width: 520px;
  height: 520px;
  left: -160px;
  top: -180px;
}

.ring-b {
  width: 680px;
  height: 680px;
  right: -240px;
  bottom: -300px;
  border-color: rgba(255, 255, 255, 0.08);
}

.auth-wrap {
  position: relative;
  z-index: 2;
  display: flex;
  align-items: center;
  gap: 86px;
  max-width: 1020px;
  width: 100%;
}

.brand {
  flex: 1;
  color: #fff;
  min-width: 0;
}

.seal {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 48px;
  height: 48px;
  border-radius: 12px;
  background: linear-gradient(150deg, var(--primary-light), var(--primary-dark));
  font-family: var(--font-serif);
  font-size: 23px;
  color: #fff;
  box-shadow: 0 14px 30px -16px rgba(0, 0, 0, 0.7);
}

.eyebrow {
  margin-top: 22px;
  font-size: 11px;
  letter-spacing: 0.36em;
  color: rgba(227, 196, 141, 0.85);
}

.brand h1 {
  margin-top: 14px;
  font-family: var(--font-serif);
  font-size: 38px;
  line-height: 1.34;
  letter-spacing: 0.06em;
  font-weight: 700;
}

.brand h1 em {
  font-style: normal;
  background: linear-gradient(100deg, #f0dcb8, #c9a063 62%, #a8813f);
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
}

.brand-desc {
  margin-top: 20px;
  font-size: 13.5px;
  line-height: 2;
  color: rgba(255, 255, 255, 0.66);
}

.brand-tags {
  display: flex;
  gap: 10px;
  margin-top: 28px;
}

.brand-tags li {
  padding: 6px 15px;
  border-radius: var(--radius-pill);
  border: 1px solid rgba(255, 255, 255, 0.16);
  font-size: 12px;
  letter-spacing: 0.08em;
  color: rgba(255, 255, 255, 0.78);
}

.auth-card {
  width: 396px;
  flex: none;
  padding: 34px 34px 28px;
  background: #fff;
  border-radius: 24px;
  box-shadow: 0 40px 90px -40px rgba(0, 0, 0, 0.65);
}

.auth-card h2 {
  font-family: var(--font-serif);
  font-size: 24px;
  letter-spacing: 0.08em;
  color: var(--ink);
}

.auth-sub {
  margin: 9px 0 22px;
  font-size: 12.5px;
  color: #a9a196;
  letter-spacing: 0.04em;
}

.field {
  margin-bottom: 14px;
}

.field label {
  display: block;
  margin-bottom: 7px;
  font-size: 12.5px;
  color: var(--text-light);
  letter-spacing: 0.06em;
}

.field input {
  width: 100%;
  padding: 11px 14px;
  border: 1px solid var(--border);
  border-radius: 12px;
  outline: none;
  font-size: 14px;
  color: var(--ink);
  background: #fdfcfa;
  transition: all 0.3s var(--ease);
}

.field input::placeholder {
  color: #bcb4a6;
}

.field input:focus {
  border-color: var(--gold);
  background: #fff;
  box-shadow: 0 0 0 4px rgba(201, 160, 99, 0.12);
}

.submit {
  width: 100%;
  margin-top: 8px;
  padding: 13px;
  border: none;
  border-radius: var(--radius-pill);
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  color: #fff;
  font-size: 15px;
  letter-spacing: 0.2em;
  cursor: pointer;
  box-shadow: 0 18px 34px -22px rgba(122, 27, 27, 0.9);
  transition: all 0.3s var(--ease);
}

.submit:hover:not(:disabled) {
  transform: translateY(-1px);
  filter: brightness(1.06);
}

.submit:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.auth-foot {
  margin-top: 18px;
  text-align: center;
  font-size: 12.5px;
  color: var(--text-light);
}

.link {
  color: var(--primary);
  border-bottom: 1px solid rgba(156, 43, 43, 0.3);
  padding-bottom: 1px;
}

@media (max-width: 900px) {
  .auth-wrap {
    justify-content: center;
  }

  .brand {
    display: none;
  }

  .auth-card {
    width: 100%;
    max-width: 420px;
  }
}
</style>
