<template>
  <div class="container content">
    <h2 class="page-title">在线咨询</h2>

    <div class="layout-grid">
      <!-- 提交咨询 -->
      <div class="card form-card">
        <h3>我要咨询</h3>
        <div class="field">
          <label>咨询标题</label>
          <input v-model="form.title" placeholder="请简要描述问题" />
        </div>
        <div class="field">
          <label>详细内容</label>
          <textarea v-model="form.content" rows="6" placeholder="请详细描述你想了解的内容"></textarea>
        </div>
        <button class="btn" @click="submit">提交咨询</button>
      </div>

      <!-- 我的咨询 -->
      <div class="card list-card">
        <h3>我的咨询记录</h3>
        <div v-if="list.length" class="c-list">
          <div v-for="c in list" :key="c.id" class="c-item">
            <div class="c-top">
              <span class="c-title">{{ c.title }}</span>
              <span class="tag" :class="c.status === 1 ? 'done' : 'wait'">
                {{ c.status === 1 ? '已回复' : '待回复' }}
              </span>
            </div>
            <p class="c-content">问：{{ c.content }}</p>
            <p v-if="c.reply" class="c-reply">答：{{ c.reply }}</p>
          </div>
        </div>
        <p v-else class="empty">暂无咨询记录</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { consultationAdd, myConsultation } from '../../api/consultation'
import { showToast } from '../../utils/toast'

const form = reactive({ title: '', content: '' })
const list = ref([])

async function submit() {
  if (!form.title || !form.content) {
    showToast('请填写标题和内容', 'warning')
    return
  }
  await consultationAdd(form)
  showToast('提交成功，等待回复', 'success')
  form.title = ''
  form.content = ''
  loadList()
}

function loadList() {
  myConsultation().then((r) => list.value = r.data || [])
}

onMounted(loadList)
</script>

<style scoped>
.content {
  padding: 30px 0 50px;
}

.page-title {
  margin-bottom: 20px;
  font-size: 22px;
}

.layout-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 24px;
}

.card {
  background: #fff;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
  padding: 26px;
}

.card h3 {
  margin-bottom: 18px;
  font-size: 18px;
}

.field {
  margin-bottom: 16px;
}

.field label {
  display: block;
  margin-bottom: 6px;
  color: var(--text-light);
  font-size: 13px;
}

.field input,
.field textarea {
  width: 100%;
  padding: 10px 12px;
  border: 1px solid var(--border);
  border-radius: 6px;
  outline: none;
  resize: none;
}

.field input:focus,
.field textarea:focus {
  border-color: var(--primary);
}

.c-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.c-item {
  border: 1px solid var(--border);
  border-radius: 6px;
  padding: 14px;
}

.c-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.c-title {
  font-weight: 600;
}

.tag {
  font-size: 12px;
  padding: 2px 10px;
  border-radius: 10px;
}

.tag.wait {
  background: rgba(230, 162, 60, 0.15);
  color: #e6a23c;
}

.tag.done {
  background: rgba(103, 194, 58, 0.15);
  color: #67c23a;
}

.c-content {
  color: var(--text-light);
  font-size: 13px;
}

.c-reply {
  margin-top: 8px;
  color: var(--primary);
  font-size: 13px;
  line-height: 1.7;
}

.empty {
  color: var(--text-muted);
  text-align: center;
  padding: 40px 0;
}
</style>
