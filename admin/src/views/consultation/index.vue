<template>
  <div>
    <el-card class="search-card">
      <el-form :inline="true" :model="query">
        <el-form-item label="标题">
          <el-input v-model="query.title" placeholder="请输入" clearable />
        </el-form-item>
        <el-form-item label="状态">
          <el-select v-model="query.status" placeholder="全部" clearable style="width: 120px">
            <el-option label="待回复" :value="0" />
            <el-option label="已回复" :value="1" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" :icon="Search" @click="onSearch">搜索</el-button>
          <el-button :icon="Refresh" @click="onReset">重置</el-button>
        </el-form-item>
      </el-form>
    </el-card>

    <el-card>
      <el-table v-loading="loading" :data="tableData" border>
        <el-table-column prop="id" label="ID" width="70" />
        <el-table-column prop="userId" label="用户ID" width="90" />
        <el-table-column prop="type" label="类型" width="100" />
        <el-table-column prop="title" label="标题" width="140" />
        <el-table-column prop="content" label="咨询内容" show-overflow-tooltip />
        <el-table-column label="状态" width="100">
          <template #default="{ row }">
            <el-tag :type="row.status === 1 ? 'success' : 'warning'">
              {{ row.status === 1 ? '已回复' : '待回复' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="createTime" label="时间" width="170" />
        <el-table-column label="操作" width="100" fixed="right">
          <template #default="{ row }">
            <el-button link type="primary" @click="openReply(row)">
              {{ row.status === 1 ? '查看/修改' : '回复' }}
            </el-button>
          </template>
        </el-table-column>
      </el-table>
      <el-pagination
        class="pagination"
        background
        layout="total, sizes, prev, pager, next"
        :total="total"
        :current-page="query.current"
        :page-size="query.size"
        :page-sizes="[10, 20, 50]"
        @current-change="onPageChange"
        @size-change="onSizeChange"
      />
    </el-card>

    <el-dialog v-model="replyVisible" title="咨询回复" width="600px">
      <el-descriptions :column="1" border v-if="current">
        <el-descriptions-item label="咨询标题">{{ current.title }}</el-descriptions-item>
        <el-descriptions-item label="咨询内容">{{ current.content }}</el-descriptions-item>
      </el-descriptions>
      <el-form class="reply-form">
        <el-form-item label="回复内容">
          <el-input v-model="replyContent" type="textarea" :rows="4" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="replyVisible = false">取消</el-button>
        <el-button type="primary" @click="submitReply">提交回复</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { Search, Refresh } from '@element-plus/icons-vue'
import { consultationPage, consultationReply } from '../../api/consultation'

const loading = ref(false)
const tableData = ref([])
const total = ref(0)
const query = reactive({ current: 1, size: 10, title: '', status: null })

const replyVisible = ref(false)
const current = ref(null)
const replyContent = ref('')

async function loadData() {
  loading.value = true
  try {
    const res = await consultationPage(query)
    tableData.value = res.data.records
    total.value = res.data.total
  } finally {
    loading.value = false
  }
}

function onSearch() {
  query.current = 1
  loadData()
}

function onReset() {
  query.title = ''
  query.status = null
  query.current = 1
  loadData()
}

function onPageChange(page) {
  query.current = page
  loadData()
}

function onSizeChange(size) {
  query.size = size
  query.current = 1
  loadData()
}

function openReply(row) {
  current.value = row
  replyContent.value = row.reply || ''
  replyVisible.value = true
}

async function submitReply() {
  await consultationReply({ id: current.value.id, reply: replyContent.value })
  ElMessage.success('回复成功')
  replyVisible.value = false
  loadData()
}

onMounted(loadData)
</script>

<style scoped>
.search-card {
  margin-bottom: 12px;
}
.reply-form {
  margin-top: 16px;
}
.pagination {
  margin-top: 12px;
  justify-content: flex-end;
}
</style>
