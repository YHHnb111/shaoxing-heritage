<template>
  <div>
    <el-card class="search-card">
      <el-form :inline="true" :model="query">
        <el-form-item label="活动ID">
          <el-input v-model="query.activityId" placeholder="请输入" clearable />
        </el-form-item>
        <el-form-item label="状态">
          <el-select v-model="query.status" placeholder="全部" clearable style="width: 130px">
            <el-option label="待审核" :value="0" />
            <el-option label="已通过" :value="1" />
            <el-option label="已拒绝" :value="2" />
            <el-option label="已取消" :value="3" />
          </el-select>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" :icon="Search" @click="onSearch">搜索</el-button>
          <el-button :icon="Refresh" @click="onReset">重置</el-button>
          <el-button type="success" :icon="Download" @click="exportCsv">导出 CSV</el-button>
        </el-form-item>
      </el-form>
    </el-card>

    <el-card>
      <el-table v-loading="loading" :data="tableData" border>
        <el-table-column prop="id" label="ID" width="70" />
        <el-table-column prop="activityId" label="活动ID" width="100" />
        <el-table-column prop="userId" label="用户ID" width="100" />
        <el-table-column label="状态" width="110">
          <template #default="{ row }">
            <el-tag :type="statusType[row.status]">{{ statusText[row.status] }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="remark" label="备注" show-overflow-tooltip />
        <el-table-column prop="createTime" label="报名时间" width="180" />
        <el-table-column label="操作" width="180" fixed="right">
          <template #default="{ row }">
            <template v-if="row.status === 0">
              <el-button link type="success" @click="handleAudit(row, 1)">通过</el-button>
              <el-button link type="danger" @click="handleAudit(row, 2)">拒绝</el-button>
            </template>
            <span v-else class="muted">已处理</span>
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
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Search, Refresh, Download } from '@element-plus/icons-vue'
import { registrationPage, registrationAudit } from '../../api/registration'
import { downloadCsv, todayTag } from '../../utils/export'

const loading = ref(false)
const tableData = ref([])
const total = ref(0)
const query = reactive({ current: 1, size: 10, activityId: null, status: null })

const statusText = ['待审核', '已通过', '已拒绝', '已取消']
const statusType = ['warning', 'success', 'danger', 'info']

async function loadData() {
  loading.value = true
  try {
    const params = { ...query }
    if (params.activityId) {
      params.activityId = Number(params.activityId)
    }
    const res = await registrationPage(params)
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
  query.activityId = null
  query.status = null
  query.current = 1
  loadData()
}

async function exportCsv() {
  try {
    await downloadCsv('/admin/export/registrations', `活动报名_${todayTag()}.csv`)
  } catch (e) {
    ElMessage.error(e.message || '导出失败')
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

function handleAudit(row, status) {
  const action = status === 1 ? '通过' : '拒绝'
  ElMessageBox.confirm(`确定${action}该报名吗？`, '提示', { type: 'warning' })
    .then(async () => {
      await registrationAudit(row.id, status)
      ElMessage.success(`已${action}`)
      loadData()
    })
    .catch(() => {})
}

onMounted(loadData)
</script>

<style scoped>
.search-card {
  margin-bottom: 12px;
}
.muted {
  color: #999;
}
.pagination {
  margin-top: 12px;
  justify-content: flex-end;
}
</style>
