<template>
  <div class="auth-page">
    <div class="ring ring-a"></div>
    <div class="ring ring-b"></div>

    <div class="auth-wrap">
      <div class="brand">
        <span class="seal">遗</span>
        <p class="eyebrow">SHAOXING HERITAGE</p>
        <h1>绍兴非遗<br /><em>数字展示平台</em></h1>
        <p class="brand-desc">
          以数字之器，承千年之艺。<br />
          在这里读非遗、看影像、逛商城、约活动。
        </p>
        <ul class="brand-tags">
          <li>数字展示</li>
          <li>资源管理</li>
          <li>活态传承</li>
        </ul>
      </div>

      <div class="auth-card">
        <h2>用户登录</h2>
        <p class="auth-sub">欢迎回来，继续你的非遗之旅</p>
        <form @submit.prevent="handleLogin">
          <div class="field">
            <label>用户名</label>
            <input v-model="form.username" type="text" placeholder="请输入用户名" />
          </div>
          <div class="field">
            <label>密码</label>
            <input v-model="form.password" type="password" placeholder="请输入密码" />
          </div>
          <button class="btn submit" type="submit" :disabled="loading">
            {{ loading ? '登录中...' : '登 录' }}
          </button>
        </form>
        <p class="auth-foot">
          还没有账号？<router-link to="/register" class="link">立即注册</router-link>
        </p>
        <p class="test-tip">测试账号：user / user123</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { reactive, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { login } from '../../api/auth'
import { useUserStore } from '../../stores/user'
import { showToast } from '../../utils/toast'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()
const loading = ref(false)
const form = reactive({ username: '', password: '' })

async function handleLogin() {
  if (!form.username || !form.password) {
    showToast('请输入用户名和密码', 'warning')
    return
  }
  loading.value = true
  try {
    const res = await login(form)
    if (res.data.role === 'admin') {
      showToast('管理员请使用后台管理系统', 'warning')
      return
    }
    userStore.setLogin(res.data)
    showToast('登录成功', 'success')
    router.push(route.query.redirect || '/')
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
  font-size: 40px;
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
  padding: 40px 36px 32px;
  background: #fff;
  border-radius: 24px;
  box-shadow: 0 40px 90px -40px rgba(0, 0, 0, 0.65);
}

.auth-card h2 {
  font-family: var(--font-serif);
  font-size: 26px;
  letter-spacing: 0.08em;
  color: var(--ink);
}

.auth-sub {
  margin: 10px 0 28px;
  font-size: 12.5px;
  color: #a9a196;
  letter-spacing: 0.04em;
}

.field {
  margin-bottom: 18px;
}

.field label {
  display: block;
  margin-bottom: 8px;
  font-size: 12.5px;
  color: var(--text-light);
  letter-spacing: 0.06em;
}

.field input {
  width: 100%;
  padding: 12px 15px;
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
  margin-top: 10px;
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
  margin-top: 20px;
  text-align: center;
  font-size: 12.5px;
  color: var(--text-light);
}

.link {
  color: var(--primary);
  border-bottom: 1px solid rgba(156, 43, 43, 0.3);
  padding-bottom: 1px;
}

.test-tip {
  margin-top: 16px;
  padding: 9px;
  text-align: center;
  font-size: 11.5px;
  letter-spacing: 0.06em;
  color: #96712f;
  background: rgba(201, 160, 99, 0.1);
  border: 1px dashed rgba(201, 160, 99, 0.4);
  border-radius: var(--radius-pill);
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
