<template>
  <div class="container content">
    <div class="user-head">
      <div class="avatar">{{ userStore.userInfo?.username?.slice(0, 1) || 'U' }}</div>
      <div>
        <h2>{{ userStore.userInfo?.username }}</h2>
        <p>欢迎回来，管理你的个人中心</p>
      </div>
    </div>

    <div class="tabs">
      <button v-for="t in tabs" :key="t.key"
              :class="{ active: active === t.key }"
              @click="active = t.key">{{ t.label }}</button>
    </div>

    <div class="panel">
      <!-- 我的订单 -->
      <div v-if="active === 'order'">
        <div v-for="o in orders" :key="o.id" class="order-card">
          <div class="order-top">
            <span class="order-no">{{ o.orderNo }}</span>
            <span class="order-status" :style="{ color: orderStatusColor[o.status] }">
              {{ orderStatusText[o.status] }}
            </span>
          </div>
          <div class="order-body">
            <span class="amount">实付 ¥{{ o.payAmount }}</span>
            <span class="time">{{ o.createTime?.replace('T', ' ').slice(0, 16) }}</span>
          </div>
          <div class="order-actions">
            <button v-if="o.status === 0" class="mini" @click="doCancelOrder(o)">取消订单</button>
            <button v-if="o.status === 0" class="mini primary" @click="doPay(o)">模拟支付</button>
            <button v-if="o.status === 2" class="mini primary" @click="doConfirm(o)">确认收货</button>
          </div>
        </div>
        <p v-if="!orders.length" class="empty">暂无订单</p>
      </div>

      <!-- 我的报名 -->
      <div v-if="active === 'reg'">
        <div v-for="r in regs" :key="r.id" class="order-card">
          <div class="order-top">
            <router-link :to="`/activity/${r.activityId}`" class="order-no">
              活动 #{{ r.activityId }}
            </router-link>
            <span class="order-status">{{ regStatusText[r.status] }}</span>
          </div>
          <div class="order-body">
            <span class="time">{{ r.createTime?.replace('T', ' ').slice(0, 16) }}</span>
          </div>
          <div class="order-actions">
            <button v-if="r.status === 0 || r.status === 1" class="mini"
                    @click="doCancelReg(r)">取消报名</button>
          </div>
        </div>
        <p v-if="!regs.length" class="empty">暂无报名记录</p>
      </div>

      <!-- 我的收藏 -->
      <div v-if="active === 'fav'">
        <div class="fav-grid">
          <router-link v-for="f in favProducts" :key="f.id"
                       :to="`/product/${f.id}`" class="fav-card">
            <img :src="f.coverImage || defaultImg" />
            <h4>{{ f.name }}</h4>
            <p class="price">¥{{ f.price }}</p>
          </router-link>
        </div>
        <p v-if="!favProducts.length" class="empty">暂无收藏</p>
      </div>

      <!-- 我的咨询 -->
      <div v-if="active === 'consult'">
        <div v-for="c in consults" :key="c.id" class="order-card">
          <div class="order-top">
            <span class="order-no">{{ c.title }}</span>
            <span class="order-status">{{ c.status === 1 ? '已回复' : '待回复' }}</span>
          </div>
          <div class="order-body">
            <span class="time">{{ c.content }}</span>
          </div>
          <p v-if="c.reply" class="reply">回复：{{ c.reply }}</p>
        </div>
        <p v-if="!consults.length" class="empty">暂无咨询</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useUserStore } from '../../stores/user'
import { showToast } from '../../utils/toast'
import { orderPage, cancelOrder, confirmOrder, mockPay } from '../../api/order'
import { myRegistration, cancelRegistration } from '../../api/registration'
import { favoriteList } from '../../api/favorite'
import { productDetail } from '../../api/product'
import { myConsultation } from '../../api/consultation'

const defaultImg = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="200" height="160"><rect width="100%" height="100%" fill="%23ddd"/></svg>'

const userStore = useUserStore()
const active = ref('order')
const tabs = [
  { key: 'order', label: '我的订单' },
  { key: 'reg', label: '我的报名' },
  { key: 'fav', label: '我的收藏' },
  { key: 'consult', label: '我的咨询' }
]

const orderStatusText = ['待付款', '待发货', '待收货', '已完成', '退款', '已取消']
const orderStatusColor = ['#e6a23c', '#409eff', '#409eff', '#67c23a', '#f56c6c', '#909399']
const regStatusText = ['待审核', '已通过', '已拒绝', '已取消']

const orders = ref([])
const regs = ref([])
const favProducts = ref([])
const consults = ref([])

async function doPay(o) {
  await mockPay(o.id)
  showToast('支付成功', 'success')
  loadOrders()
}

async function doCancelOrder(o) {
  await cancelOrder(o.id)
  showToast('已取消', 'success')
  loadOrders()
}

async function doConfirm(o) {
  await confirmOrder(o.id)
  showToast('已确认收货', 'success')
  loadOrders()
}

async function doCancelReg(r) {
  await cancelRegistration(r.id)
  showToast('已取消报名', 'success')
  loadRegs()
}

function loadOrders() {
  orderPage({ current: 1, size: 20 }).then((r) => orders.value = r.data.records)
}

function loadRegs() {
  myRegistration().then((r) => regs.value = r.data || [])
}

function loadConsults() {
  myConsultation().then((r) => consults.value = r.data || [])
}

async function loadFavs() {
  const favs = (await favoriteList()).data
  const products = []
  for (const f of favs) {
    products.push((await productDetail(f.productId)).data)
  }
  favProducts.value = products
}

onMounted(() => {
  loadOrders()
  loadRegs()
  loadFavs()
  loadConsults()
})
</script>

<style scoped>
.content {
  padding: 30px 0 50px;
}

.user-head {
  display: flex;
  align-items: center;
  gap: 16px;
  background: #fff;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
  padding: 22px 28px;
  margin-bottom: 20px;
}

.avatar {
  width: 60px;
  height: 60px;
  border-radius: 50%;
  background: var(--primary);
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 26px;
}

.user-head h2 {
  font-size: 20px;
}

.user-head p {
  color: var(--text-muted);
  font-size: 13px;
}

.tabs {
  display: flex;
  gap: 4px;
  background: #fff;
  border-radius: var(--radius) var(--radius) 0 0;
  padding: 0 16px;
  border-bottom: 1px solid var(--border);
}

.tabs button {
  padding: 14px 22px;
  border: none;
  background: none;
  color: var(--text-light);
  border-bottom: 2px solid transparent;
}

.tabs button.active {
  color: var(--primary);
  border-bottom-color: var(--primary);
  font-weight: 600;
}

.panel {
  background: #fff;
  border-radius: 0 0 var(--radius) var(--radius);
  padding: 24px;
  min-height: 240px;
}

.order-card {
  border: 1px solid var(--border);
  border-radius: 8px;
  padding: 16px 20px;
  margin-bottom: 14px;
}

.order-top {
  display: flex;
  justify-content: space-between;
  margin-bottom: 10px;
}

.order-no {
  font-weight: 600;
}

.order-body {
  display: flex;
  justify-content: space-between;
  color: var(--text-light);
  font-size: 13px;
}

.amount {
  color: var(--primary);
  font-weight: 600;
}

.order-actions {
  margin-top: 10px;
  display: flex;
  justify-content: flex-end;
  gap: 10px;
}

.mini {
  padding: 6px 16px;
  border: 1px solid var(--border);
  background: #fff;
  border-radius: 6px;
  color: var(--text-light);
}

.mini.primary {
  background: var(--primary);
  color: #fff;
  border-color: var(--primary);
}

.reply {
  margin-top: 10px;
  color: var(--primary);
  font-size: 13px;
}

.fav-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 18px;
}

.fav-card {
  border: 1px solid var(--border);
  border-radius: 8px;
  overflow: hidden;
  transition: all 0.2s;
}

.fav-card:hover {
  box-shadow: var(--shadow-hover);
}

.fav-card img {
  width: 100%;
  height: 150px;
  object-fit: cover;
}

.fav-card h4 {
  padding: 10px 12px 0;
  font-size: 14px;
  height: 44px;
}

.fav-card .price {
  padding: 0 12px 12px;
  color: var(--primary);
  font-weight: 700;
}

.empty {
  text-align: center;
  color: var(--text-muted);
  padding: 50px 0;
}
/* ===== 视觉增强：朱砂 · 鎏金 · 墨纸 ===== */
.content {
  padding: 26px 0 50px;
}

.user-head {
  position: relative;
  overflow: hidden;
  padding: 30px 34px;
  border-radius: var(--radius-lg);
  background: radial-gradient(ellipse 60% 120% at 92% 0%, rgba(201, 160, 99, 0.24), transparent 62%),
    linear-gradient(115deg, #16110f 0%, #3a1a1c 56%, #7a1b1b 100%);
  box-shadow: 0 26px 50px -44px rgba(20, 16, 14, 0.85);
}

.user-head::after {
  content: '';
  position: absolute;
  right: -70px;
  top: -110px;
  width: 280px;
  height: 280px;
  border-radius: 50%;
  border: 1px solid rgba(255, 255, 255, 0.08);
}

.user-head .avatar {
  width: 64px;
  height: 64px;
  border-radius: 50%;
  background: linear-gradient(150deg, var(--primary-light), var(--primary-dark));
  box-shadow: 0 0 0 1px rgba(201, 160, 99, 0.7), 0 0 0 7px rgba(255, 255, 255, 0.09);
  font-family: var(--font-serif);
  font-size: 26px;
  color: #fff;
}

.user-head h2 {
  font-family: var(--font-serif);
  font-size: 25px;
  letter-spacing: 0.06em;
  color: #fff;
}

.user-head p {
  margin-top: 6px;
  font-size: 12.5px;
  letter-spacing: 0.04em;
  color: rgba(255, 255, 255, 0.62);
}

.tabs {
  display: inline-flex;
  gap: 6px;
  padding: 5px;
  margin: 22px 0 18px;
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-pill);
  box-shadow: 0 14px 30px -32px rgba(28, 24, 20, 0.6);
}

.tabs button {
  padding: 9px 22px;
  border: none;
  background: transparent;
  border-radius: var(--radius-pill);
  font-size: 13.5px;
  color: var(--text-light);
  cursor: pointer;
  transition: all 0.3s var(--ease);
}

.tabs button:hover {
  color: var(--primary);
}

.tabs button.active {
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  color: #fff;
  box-shadow: 0 12px 24px -18px rgba(122, 27, 27, 0.85);
}

.panel {
  padding: 24px 26px;
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: 0 20px 46px -44px rgba(28, 24, 20, 0.5);
}

.order-card {
  margin-bottom: 14px;
  padding: 18px 20px;
  background: linear-gradient(180deg, #fff, #fdfbf7);
  border: 1px solid var(--border-light);
  border-left: 3px solid rgba(201, 160, 99, 0.5);
  border-radius: var(--radius);
  transition: all 0.35s var(--ease);
}

.order-card:hover {
  transform: translateY(-2px);
  border-left-color: var(--primary);
  box-shadow: 0 18px 36px -34px rgba(28, 24, 20, 0.6);
}

.order-no {
  font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
  font-size: 13px;
  letter-spacing: 0.02em;
  color: var(--ink);
}

.order-status {
  padding: 4px 12px;
  border-radius: var(--radius-pill);
  background: rgba(28, 24, 20, 0.045);
  font-size: 12px;
  letter-spacing: 0.04em;
}

.amount {
  font-family: var(--font-serif);
  font-size: 18px;
  color: var(--primary);
}

.time {
  font-size: 12px;
  color: #a9a196;
}

.mini {
  padding: 7px 18px;
  border: 1px solid var(--border);
  border-radius: var(--radius-pill);
  background: #fff;
  font-size: 12.5px;
  color: var(--text-light);
  cursor: pointer;
  transition: all 0.3s var(--ease);
}

.mini:hover {
  border-color: var(--primary);
  color: var(--primary);
}

.mini.primary {
  border: none;
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  color: #fff;
  box-shadow: 0 12px 24px -18px rgba(122, 27, 27, 0.85);
}

.mini.primary:hover {
  color: #fff;
  filter: brightness(1.06);
}

.fav-card {
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  overflow: hidden;
  transition: all 0.4s var(--ease);
}

.fav-card:hover {
  transform: translateY(-5px);
  border-color: rgba(201, 160, 99, 0.42);
  box-shadow: 0 24px 44px -34px rgba(28, 24, 20, 0.6);
}

.fav-card h4 {
  font-family: var(--font-serif);
  font-size: 14.5px;
  color: var(--ink);
}

.fav-card .price {
  font-family: var(--font-serif);
  color: var(--primary);
}

.reply {
  margin-top: 10px;
  padding: 10px 14px;
  border-radius: 10px;
  background: var(--bg);
  font-size: 12.5px;
  line-height: 1.85;
  color: var(--text-light);
}

.empty {
  padding: 42px 0;
  text-align: center;
  font-size: 13px;
  color: #a9a196;
}
</style>
