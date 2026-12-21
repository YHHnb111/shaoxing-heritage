<template>
  <div class="login-page">
    <!-- 品牌区 -->
    <section class="brand-side">
      <span class="ring ring-a"></span>
      <span class="ring ring-b"></span>
      <div class="brand-inner">
        <div class="brand-top">
          <span class="seal">遗</span>
          <span class="brand-name">绍兴非遗</span>
        </div>
        <p class="eyebrow">SHAOXING INTANGIBLE CULTURAL HERITAGE</p>
        <h1>文化遗产的<br />数字档案</h1>
        <p class="desc">
          统一管理非遗项目、传承人、活动与文创商品，<br />
          让千年技艺在数字空间中被记录、被看见。
        </p>
        <div class="brand-points">
          <span>资源管理</span>
          <span>数据统计</span>
          <span>内容运营</span>
        </div>
      </div>
      <p class="brand-foot">© 2026 绍兴非遗数字展示及资源管理系统</p>
    </section>

    <!-- 表单区 -->
    <section class="form-side">
      <div class="form-card">
        <h2>登录管理后台</h2>
        <p class="form-sub">请使用管理员账号进入资源管理界面</p>
        <el-form ref="formRef" :model="form" :rules="rules" class="form">
          <el-form-item prop="username">
            <el-input v-model="form.username" placeholder="请输入账号" :prefix-icon="User" size="large" />
          </el-form-item>
          <el-form-item prop="password">
            <el-input v-model="form.password" type="password" placeholder="请输入密码"
                      :prefix-icon="Lock" size="large" show-password
                      @keyup.enter="handleLogin" />
          </el-form-item>
          <el-form-item>
            <el-button type="primary" size="large" class="login-btn"
                       :loading="loading" @click="handleLogin">登 录</el-button>
          </el-form-item>
        </el-form>
        <p class="tip">默认账号 admin / admin123</p>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { User, Lock } from '@element-plus/icons-vue'
import { login } from '../../api/auth'
import { useUserStore } from '../../stores/user'

const router = useRouter()
const userStore = useUserStore()
const formRef = ref()
const loading = ref(false)
const form = reactive({ username: 'admin', password: 'admin123' })

const rules = {
  username: [{ required: true, message: '请输入账号', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }]
}

function handleLogin() {
  formRef.value.validate(async (valid) => {
    if (!valid) return
    loading.value = true
    try {
      const res = await login(form)
      userStore.setLogin(res.data)
      ElMessage.success('登录成功')
      router.push('/')
    } finally {
      loading.value = false
    }
  })
}
</script>

<style scoped>
.login-page {
  display: flex;
  min-height: 100vh;
  background: var(--paper);
}

/* ---------- 左侧品牌 ---------- */
.brand-side {
  position: relative;
  flex: 1.15;
  display: flex;
  flex-direction: column;
  justify-content: center;
  padding: 64px 72px;
  overflow: hidden;
  color: #fff;
  background: radial-gradient(ellipse 60% 70% at 14% 10%, rgba(201, 160, 99, 0.2), transparent 58%),
    radial-gradient(ellipse 70% 60% at 92% 96%, rgba(18, 10, 12, 0.55), transparent 62%),
    linear-gradient(150deg, #16110f 0%, #3d1216 46%, #6a1a1c 100%);
}

.brand-side::before {
  content: '';
  position: absolute;
  inset: 0;
  background-image: repeating-linear-gradient(
    135deg,
    rgba(255, 255, 255, 0.04) 0px,
    rgba(255, 255, 255, 0.04) 1px,
    transparent 1px,
    transparent 10px
  );
}

.ring {
  position: absolute;
  border: 1px solid rgba(227, 196, 141, 0.22);
  border-radius: 50%;
}

.ring-a {
  width: 520px;
  height: 520px;
  right: -170px;
  top: -120px;
}

.ring-b {
  width: 340px;
  height: 340px;
  left: -120px;
  bottom: -80px;
  border-color: rgba(255, 255, 255, 0.12);
}

.brand-inner {
  position: relative;
  z-index: 2;
  max-width: 460px;
}

.brand-top {
  display: flex;
  align-items: center;
  gap: 11px;
  margin-bottom: 40px;
}

.seal {
  width: 38px;
  height: 38px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 10px;
  background: linear-gradient(140deg, #b8433a, #7a1b1b);
  color: #fff3e2;
  font-family: var(--font-serif);
  font-size: 20px;
  font-weight: 700;
  box-shadow: inset 0 0 0 1px rgba(227, 196, 141, 0.55);
}

.brand-name {
  font-family: var(--font-serif);
  font-size: 17px;
  letter-spacing: 0.2em;
}

.eyebrow {
  font-size: 10.5px;
  letter-spacing: 0.34em;
  color: rgba(255, 255, 255, 0.55);
  margin-bottom: 18px;
}

.brand-inner h1 {
  font-family: var(--font-serif);
  font-size: 44px;
  font-weight: 700;
  line-height: 1.35;
  letter-spacing: 0.1em;
  text-shadow: 0 16px 36px rgba(0, 0, 0, 0.35);
}

.desc {
  margin: 24px 0 34px;
  font-size: 13.5px;
  line-height: 2;
  color: rgba(255, 255, 255, 0.72);
}

.brand-points {
  display: flex;
  gap: 10px;
  flex-wrap: wrap;
}

.brand-points span {
  padding: 5px 16px;
  border: 1px solid rgba(227, 196, 141, 0.4);
  border-radius: 999px;
  font-size: 12px;
  letter-spacing: 0.12em;
  color: rgba(255, 245, 228, 0.9);
}

.brand-foot {
  position: relative;
  z-index: 2;
  margin-top: 48px;
  font-size: 11.5px;
  letter-spacing: 0.06em;
  color: rgba(255, 255, 255, 0.32);
}

/* ---------- 右侧表单 ---------- */
.form-side {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 48px 32px;
  background: radial-gradient(circle at 90% 10%, rgba(201, 160, 99, 0.14), transparent 45%), var(--paper);
}

.form-card {
  width: 100%;
  max-width: 380px;
}

.form-card h2 {
  font-family: var(--font-serif);
  font-size: 26px;
  font-weight: 700;
  letter-spacing: 0.1em;
  color: var(--ink);
}

.form-sub {
  margin: 10px 0 32px;
  font-size: 13px;
  color: var(--el-text-color-secondary);
}

.form :deep(.el-form-item) {
  margin-bottom: 20px;
}

.form :deep(.el-input__wrapper) {
  padding: 4px 14px;
  background: #fff;
  border-radius: 10px;
}

.login-btn {
  width: 100%;
  height: 46px;
  border-radius: 10px;
  font-size: 15px;
  letter-spacing: 0.3em;
  margin-top: 6px;
}

.tip {
  margin-top: 22px;
  font-size: 12px;
  letter-spacing: 0.04em;
  color: var(--el-text-color-placeholder);
}

@media (max-width: 900px) {
  .brand-side {
    display: none;
  }
  .form-side {
    padding: 32px 20px;
  }
}
</style>
