<template>
  <div v-loading="loading">
    <!-- 分类统计 -->
    <el-row :gutter="12">
      <el-col v-for="item in summary" :key="item.type" :span="4">
        <el-card shadow="hover" class="stat-card">
          <div class="stat-value" :style="{ color: item.color }">{{ item.count }}</div>
          <div class="stat-label">{{ item.label }}浏览量</div>
        </el-card>
      </el-col>
    </el-row>

    <el-card class="table-card">
      <template #header>
        <div class="card-head">
          <span>访问明细</span>
          <el-button :icon="Refresh" @click="loadData">刷新</el-button>
        </div>
      </template>
      <el-table :data="tableData" border>
        <el-table-column prop="id" label="ID" width="80" />
        <el-table-column label="访问者" width="140">
          <template #default="{ row }">
            <span v-if="row.userId">用户 {{ row.userId }}</span>
            <el-tag v-else type="info" size="small">游客</el-tag>
          </template>
        </el-table-column>
        <el-table-column label="访问对象" width="140">
          <template #default="{ row }">
            <el-tag :type="typeTag(row.targetType)" size="small">
              {{ typeText(row.targetType) }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="targetId" label="对象ID" width="100" />
        <el-table-column label="访问地址" show-overflow-tooltip>
          <template #default="{ row }">{{ typePath(row.targetType, row.targetId) }}</template>
        </el-table-column>
        <el-table-column prop="createTime" label="访问时间" width="190" />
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
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { Refresh } from '@element-plus/icons-vue'
import { browseLogPage, browseLogTypeCount } from '../../api/browse-log'

const loading = ref(false)
const tableData = ref([])
const total = ref(0)
const query = reactive({ current: 1, size: 10 })

const TYPE_MAP = {
  1: { label: '非遗项目', color: '#9d2933', tag: '', path: '/heritage/' },
  2: { label: '影像', color: '#5b6f8a', tag: 'info', path: '/video/' },
  3: { label: '商品', color: '#e6a23c', tag: 'warning', path: '/product/' },
  4: { label: '活动', color: '#67c23a', tag: 'success', path: '/activity/' },
  5: { label: '传承人', color: '#c9a227', tag: 'warning', path: '/inheritor/' },
  6: { label: '公告', color: '#7a8c6e', tag: 'info', path: '/notice/' }
}

const summary = ref(
  Object.keys(TYPE_MAP).map((k) => ({
    type: Number(k),
    label: TYPE_MAP[k].label,
    color: TYPE_MAP[k].color,
    count: 0
  }))
)

function typeText(t) {
  return TYPE_MAP[t]?.label || '其他'
}

function typeTag(t) {
  return TYPE_MAP[t]?.tag || 'info'
}

function typePath(t, id) {
  return (TYPE_MAP[t]?.path || '/') + id
}

async function loadData() {
  loading.value = true
  try {
    const [page, count] = await Promise.all([browseLogPage(query), browseLogTypeCount()])
    tableData.value = page.data.records
    total.value = page.data.total
    const map = {}
    count.data.forEach((d) => { map[d.targetType] = Number(d.count) })
    summary.value.forEach((s) => { s.count = map[s.type] || 0 })
  } finally {
    loading.value = false
  }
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

onMounted(loadData)
</script>

<style scoped>
.stat-card {
  margin-bottom: 12px;
  text-align: center;
}
.stat-value {
  font-size: 30px;
  font-weight: 700;
}
.stat-label {
  margin-top: 6px;
  color: #909399;
  font-size: 14px;
}
.card-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
}
.pagination {
  margin-top: 12px;
  justify-content: flex-end;
}
</style>
