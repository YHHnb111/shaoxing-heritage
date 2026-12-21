<template>
  <div class="container detail" v-if="data">
    <div class="breadcrumb">
      <router-link to="/">首页</router-link> /
      <router-link to="/inheritor">传承人</router-link> /
      <span>{{ data.name }}</span>
    </div>

    <div class="card">
      <div class="head">
        <img :src="data.avatar || defaultAvatar" :alt="data.name" />
        <div class="head-info">
          <h1>{{ data.name }}</h1>
          <p class="level">{{ data.level || '代表性传承人' }}</p>
          <ul class="meta">
            <li><label>性别</label><span>{{ data.gender === 1 ? '男' : data.gender === 2 ? '女' : '保密' }}</span></li>
            <li><label>地区</label><span>{{ data.region || '绍兴' }}</span></li>
            <li><label>关联项目</label>
              <router-link v-if="data.heritageId" :to="`/heritage/${data.heritageId}`">查看非遗项目</router-link>
              <span v-else>暂无</span>
            </li>
          </ul>
        </div>
      </div>

      <div class="section">
        <h3 class="h-title">人物简介</h3>
        <p class="content">{{ data.intro || '暂无简介' }}</p>
      </div>

      <div class="section">
        <h3 class="h-title">详细事迹</h3>
        <p class="content" style="white-space: pre-wrap">{{ data.content || '暂无详细事迹' }}</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { inheritorDetail } from '../../api/inheritor'
import request from '../../utils/request'

const defaultAvatar = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="120" height="120"><rect width="100%" height="100%" fill="%23d8c9b0"/><text x="50%" y="55%" font-size="40" fill="%23fff" text-anchor="middle">人</text></svg>'

const route = useRoute()
const data = ref(null)

onMounted(async () => {
  const res = await inheritorDetail(route.params.id)
  data.value = res.data
  request.post('/portal/browse-log', { targetType: 5, targetId: Number(route.params.id) }).catch(() => {})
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
  padding: 32px;
}

.head {
  display: flex;
  gap: 32px;
  padding-bottom: 28px;
  border-bottom: 1px solid var(--border);
}

.head img {
  width: 150px;
  height: 150px;
  border-radius: 50%;
  object-fit: cover;
}

.head-info h1 {
  font-size: 26px;
}

.level {
  color: var(--gold);
  margin: 6px 0 16px;
}

.meta li {
  display: flex;
  padding: 6px 0;
}

.meta label {
  width: 80px;
  color: var(--text-muted);
}

.meta a {
  color: var(--primary);
}

.section {
  margin-top: 28px;
}

.h-title {
  font-size: 19px;
  padding-left: 12px;
  border-left: 4px solid var(--primary);
  margin-bottom: 14px;
}

.content {
  color: var(--text-light);
  line-height: 1.9;
}
</style>
