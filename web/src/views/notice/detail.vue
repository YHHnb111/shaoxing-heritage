<template>
  <div class="container detail" v-if="data">
    <div class="breadcrumb">
      <router-link to="/">首页</router-link> /
      <router-link to="/notice">公告</router-link> /
      <span>{{ data.title }}</span>
    </div>

    <div class="card">
      <h1 class="title">{{ data.title }}</h1>
      <p class="meta">发布时间：{{ formatDate(data.publishTime || data.createTime) }}</p>
      <div class="divider"></div>
      <p class="content" style="white-space: pre-wrap">{{ data.content }}</p>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { noticeDetail } from '../../api/notice'
import request from '../../utils/request'

const route = useRoute()
const data = ref(null)

function formatDate(d) {
  return d ? d.replace('T', ' ').slice(0, 16) : ''
}

onMounted(async () => {
  const res = await noticeDetail(route.params.id)
  data.value = res.data
  request.post('/portal/browse-log', { targetType: 6, targetId: Number(route.params.id) }).catch(() => {})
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

.card {
  background: #fff;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
  padding: 40px 48px;
}

.title {
  font-size: 26px;
  text-align: center;
}

.meta {
  text-align: center;
  color: var(--text-muted);
  font-size: 13px;
  margin-top: 12px;
}

.divider {
  height: 1px;
  background: var(--border);
  margin: 24px 0;
}

.content {
  color: var(--text-light);
  line-height: 2;
  font-size: 15px;
}
</style>
