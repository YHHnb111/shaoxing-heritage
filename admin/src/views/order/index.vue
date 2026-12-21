<template>
  <div>
    <el-card class="search-card">
      <el-form :inline="true" :model="query">
        <el-form-item label="订单号">
          <el-input v-model="query.orderNo" placeholder="请输入" clearable />
        </el-form-item>
        <el-form-item label="状态">
          <el-select v-model="query.status" placeholder="全部" clearable style="width: 130px">
            <el-option v-for="(t, i) in statusText" :key="i" :label="t" :value="i" />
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
        <el-table-column prop="orderNo" label="订单号" width="180" />
        <el-table-column prop="userId" label="用户ID" width="90" />
        <el-table-column prop="payAmount" label="实付金额" width="110" />
        <el-table-column label="状态" width="100">
          <template #default="{ row }">
            <el-tag :type="statusType[row.status]">{{ statusText[row.status] }}</el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="shippingName" label="收货人" width="100" />
        <el-table-column prop="shippingPhone" label="收货电话" width="130" />
        <el-table-column prop="createTime" label="下单时间" width="170" />
        <el-table-column label="操作" width="160" fixed="right">
          <template #default="{ row }">
            <el-button link type="primary" @click="handleDetail(row)">详情</el-button>
            <el-button v-if="row.status === 1" link type="warning"
                       @click="openShip(row)">发货</el-button>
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

    <!-- 详情弹窗 -->
    <el-dialog v-model="detailVisible" title="订单详情" width="750px">
      <el-descriptions :column="2" border v-if="detail">
        <el-descriptions-item label="订单号">{{ detail.order.orderNo }}</el-descriptions-item>
        <el-descriptions-item label="状态">{{ statusText[detail.order.status] }}</el-descriptions-item>
        <el-descriptions-item label="收货人">{{ detail.order.shippingName }}</el-descriptions-item>
        <el-descriptions-item label="电话">{{ detail.order.shippingPhone }}</el-descriptions-item>
        <el-descriptions-item label="收货地址" :span="2">{{ detail.order.shippingAddress }}</el-descriptions-item>
        <el-descriptions-item label="物流公司">{{ detail.order.logisticsCompany || '-' }}</el-descriptions-item>
        <el-descriptions-item label="物流单号">{{ detail.order.logisticsNo || '-' }}</el-descriptions-item>
      </el-descriptions>
      <el-table :data="detail?.items" class="item-table" border>
        <el-table-column prop="productName" label="商品" />
        <el-table-column prop="price" label="单价" width="100" />
        <el-table-column prop="quantity" label="数量" width="80" />
        <el-table-column prop="totalAmount" label="小计" width="100" />
      </el-table>
    </el-dialog>

    <!-- 发货弹窗 -->
    <el-dialog v-model="shipVisible" title="订单发货" width="500px">
      <el-form :model="shipForm" label-width="100px">
        <el-form-item label="物流公司">
          <el-input v-model="shipForm.logisticsCompany" placeholder="如：顺丰、中通" />
        </el-form-item>
        <el-form-item label="物流单号">
          <el-input v-model="shipForm.logisticsNo" />
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="shipVisible = false">取消</el-button>
        <el-button type="primary" @click="submitShip">确定发货</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { Search, Refresh, Download } from '@element-plus/icons-vue'
import { downloadCsv, todayTag } from '../../utils/export'
import { orderPage, orderDetail, orderShip } from '../../api/order'

const statusText = ['待付款', '待发货', '待收货', '已完成', '退款', '已取消']
const statusType = ['warning', 'primary', 'primary', 'success', 'danger', 'info']

const loading = ref(false)
const tableData = ref([])
const total = ref(0)
const query = reactive({ current: 1, size: 10, orderNo: '', status: null })

const detailVisible = ref(false)
const detail = ref(null)

const shipVisible = ref(false)
const shipForm = reactive({ id: null, logisticsCompany: '', logisticsNo: '' })

async function loadData() {
  loading.value = true
  try {
    const res = await orderPage(query)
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
  query.orderNo = ''
  query.status = null
  query.current = 1
  loadData()
}

async function exportCsv() {
  try {
    await downloadCsv('/admin/export/orders', `订单列表_${todayTag()}.csv`)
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

async function handleDetail(row) {
  const res = await orderDetail(row.id)
  detail.value = res.data
  detailVisible.value = true
}

function openShip(row) {
  shipForm.id = row.id
  shipForm.logisticsCompany = ''
  shipForm.logisticsNo = ''
  shipVisible.value = true
}

async function submitShip() {
  await orderShip(shipForm)
  ElMessage.success('发货成功')
  shipVisible.value = false
  loadData()
}

onMounted(loadData)
</script>

<style scoped>
.search-card {
  margin-bottom: 12px;
}
.item-table {
  margin-top: 16px;
}
.pagination {
  margin-top: 12px;
  justify-content: flex-end;
}
</style>
