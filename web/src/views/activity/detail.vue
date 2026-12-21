<template>
  <div class="container detail" v-if="data">
    <div class="breadcrumb">
      <router-link to="/">首页</router-link> /
      <router-link to="/activity">活动</router-link> /
      <span>{{ data.title }}</span>
    </div>

    <div class="top">
      <div class="cover">
        <img :src="data.coverImage || defaultImg" :alt="data.title" />
      </div>
      <div class="info">
        <h1>{{ data.title }}</h1>
        <span class="type">{{ data.type || '文化活动' }}</span>
        <ul class="info-list">
          <li><label>活动地点</label><span>{{ data.location || '待定' }}</span></li>
          <li><label>开始时间</label><span>{{ formatDateTime(data.startTime) }}</span></li>
          <li><label>结束时间</label><span>{{ formatDateTime(data.endTime) }}</span></li>
          <li><label>报名截止</label><span>{{ formatDateTime(data.signupDeadline) }}</span></li>
          <li><label>报名人数</label><span>{{ data.signedCount || 0 }} / {{ data.maxCount || '不限' }}</span></li>
        </ul>
        <button class="btn signup" :class="{ joined: myReg }"
                :disabled="signing" @click="handleBtnClick">
          {{ buttonText }}
        </button>
      </div>
    </div>

    <div class="section">
      <h3 class="h-title">活动介绍</h3>
      <p class="rich" style="white-space: pre-wrap">{{ data.content || '暂无活动介绍' }}</p>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { activityDetail } from '../../api/activity'
import { registerActivity, myRegistration, cancelRegistration } from '../../api/registration'
import { useUserStore } from '../../stores/user'
import { showToast } from '../../utils/toast'

const defaultImg = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="500" height="340"><rect width="100%" height="100%" fill="%23ddd"/><text x="50%" y="50%" font-size="20" fill="%23999" text-anchor="middle">暂无图片</text></svg>'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const data = ref(null)
const signing = ref(false)
const myReg = ref(null)

const buttonText = computed(() => {
  if (data.value.status !== 1) return '活动已结束'
  return myReg.value ? '已报名 · 点击取消' : '立即报名'
})

function formatDateTime(d) {
  return d ? d.replace('T', ' ').slice(0, 16) : '待定'
}

async function checkMyReg() {
  if (!userStore.token) return
  const res = await myRegistration()
  const list = res.data || []
  const found = list.find(
    (r) => r.activityId === Number(route.params.id) && r.status !== 3)
  myReg.value = found ? found.id : null
}

async function handleBtnClick() {
  if (data.value.status !== 1) {
    showToast('活动已结束', 'warning')
    return
  }
  if (!userStore.token) {
    showToast('请先登录', 'warning')
    router.push({ path: '/login', query: { redirect: route.fullPath } })
    return
  }
  signing.value = true
  try {
    if (myReg.value) {
      await cancelRegistration(myReg.value)
      showToast('已取消报名', 'success')
      myReg.value = null
    } else {
      await registerActivity(data.value.id)
      showToast('报名成功', 'success')
      await checkMyReg()
    }
    const res = await activityDetail(data.value.id)
    data.value = res.data
  } finally {
    signing.value = false
  }
}

onMounted(async () => {
  const res = await activityDetail(route.params.id)
  data.value = res.data
  checkMyReg()
})
</script>

<style scoped>
.detail {
  padding: 24px 0 50px;
}

.breadcrumb {
  color: var(--text-muted);
  font-size: 13px;
  margin-bottom: 20px;
}

.breadcrumb a:hover {
  color: var(--primary);
}

.top {
  display: grid;
  grid-template-columns: 460px 1fr;
  gap: 32px;
  background: #fff;
  padding: 28px;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
}

.cover img {
  width: 100%;
  height: 340px;
  object-fit: cover;
  border-radius: 6px;
}

.info h1 {
  font-size: 26px;
  margin-bottom: 10px;
}

.type {
  display: inline-block;
  background: rgba(157, 41, 51, 0.1);
  color: var(--primary);
  padding: 4px 14px;
  border-radius: 14px;
  font-size: 13px;
  margin-bottom: 16px;
}

.info-list {
  margin-bottom: 24px;
}

.info-list li {
  display: flex;
  padding: 8px 0;
  border-bottom: 1px dashed var(--border);
}

.info-list label {
  width: 90px;
  color: var(--text-muted);
}

.signup {
  width: 100%;
  padding: 12px;
  font-size: 16px;
}

.signup.joined {
  background: #fff;
  color: var(--gold);
  border: 1px solid var(--gold);
}

.signup:disabled {
  opacity: 0.6;
}

.section {
  margin-top: 28px;
  background: #fff;
  padding: 28px;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
}

.h-title {
  font-size: 20px;
  padding-left: 12px;
  border-left: 4px solid var(--primary);
  margin-bottom: 16px;
}

.rich {
  color: var(--text-light);
  line-height: 1.9;
}
</style>
