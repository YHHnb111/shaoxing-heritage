<template>
  <div class="container detail" v-if="data">
    <div class="breadcrumb">
      <router-link to="/">首页</router-link> /
      <router-link to="/video">影像</router-link> /
      <span>{{ data.title }}</span>
    </div>

    <div class="player-box">
      <video :src="data.videoUrl" :poster="data.coverImage" controls autoplay class="player"></video>
    </div>

    <div class="info-card">
      <h1 class="title">{{ data.title }}</h1>
      <div class="meta">
        <span>时长 {{ data.duration || '-' }}</span>
        <span>播放 {{ data.viewCount || 0 }}</span>
      </div>
      <div class="divider"></div>
      <p class="content" style="white-space: pre-wrap">{{ data.content || '暂无简介' }}</p>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { videoDetail } from '../../api/video'
import request from '../../utils/request'

const route = useRoute()
const data = ref(null)

onMounted(async () => {
  const id = route.params.id
  data.value = (await videoDetail(id)).data
  request.post('/portal/browse-log', { targetType: 2, targetId: Number(id) }).catch(() => {})
})
</script>

<style scoped>
.detail {
  padding: 24px 0 50px;
}

.breadcrumb {
  color: var(--text-muted);
  font-size: 13px;
  margin-bottom: 18px;
}

.breadcrumb a:hover {
  color: var(--primary);
}

.player-box {
  background: #000;
  border-radius: var(--radius);
  overflow: hidden;
}

.player {
  width: 100%;
  max-height: 560px;
  display: block;
}

.info-card {
  margin-top: 24px;
  background: #fff;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
  padding: 28px;
}

.title {
  font-size: 22px;
}

.meta {
  display: flex;
  gap: 20px;
  color: var(--text-muted);
  font-size: 13px;
  margin-top: 10px;
}

.divider {
  height: 1px;
  background: var(--border);
  margin: 18px 0;
}

.content {
  color: var(--text-light);
  line-height: 1.9;
}
</style>
