<template>
  <div class="container content">
    <div class="page-head">
      <h2 class="page-title">我的购物车</h2>
      <span class="head-count" v-if="rows.length">共 {{ rows.length }} 种好物</span>
    </div>

    <div v-if="rows.length" class="cart-box">
      <div class="thead">
        <label class="check">
          <input type="checkbox" :checked="allSelected" @change="toggleAll" /> 全选
        </label>
        <span class="col-info">商品信息</span>
        <span class="col-price">单价</span>
        <span class="col-qty">数量</span>
        <span class="col-total">小计</span>
        <span class="col-op">操作</span>
      </div>

      <div class="row" v-for="r in rows" :key="r.cart.id">
        <label class="check">
          <input type="checkbox" :checked="r.cart.selected === 1"
                 @change="toggleSelect(r)" />
        </label>
        <div class="col-info">
          <router-link :to="`/product/${r.product.id}`">
            <img :src="r.product.coverImage || defaultImg" />
          </router-link>
          <router-link :to="`/product/${r.product.id}`" class="name">
            {{ r.product.name }}
          </router-link>
        </div>
        <span class="col-price">¥{{ r.product.price }}</span>
        <div class="col-qty qty">
          <button @click="changeQty(r, r.cart.quantity - 1)">-</button>
          <span>{{ r.cart.quantity }}</span>
          <button @click="changeQty(r, r.cart.quantity + 1)">+</button>
        </div>
        <span class="col-total">
          ¥{{ (r.product.price * r.cart.quantity).toFixed(2) }}
        </span>
        <div class="col-op">
          <button class="del" @click="remove(r)">删除</button>
        </div>
      </div>

      <div class="settle-bar">
        <div class="total">
          已选 <b>{{ selectedCount }}</b> 件，合计：
          <span class="amount">¥{{ totalAmount }}</span>
        </div>
        <button class="btn" :disabled="!selectedCount" @click="openCheckout">去结算</button>
      </div>
    </div>

    <div v-else class="empty-box">
      <div class="empty-seal">遗</div>
      <p class="empty-title">购物车还是空的</p>
      <p class="empty-sub">去非遗商城看看，把喜欢的文化带回家</p>
      <router-link to="/shop" class="btn">去逛逛</router-link>
    </div>

    <!-- 结算弹窗 -->
    <div class="modal-mask" v-if="checkoutVisible" @click.self="checkoutVisible = false">
      <div class="modal">
        <h3>确认订单信息</h3>
        <div class="field">
          <label>收货人</label>
          <input v-model="shipping.shippingName" placeholder="请输入姓名" />
        </div>
        <div class="field">
          <label>联系电话</label>
          <input v-model="shipping.shippingPhone" placeholder="请输入手机号" />
        </div>
        <div class="field">
          <label>收货地址</label>
          <textarea v-model="shipping.shippingAddress" rows="2" placeholder="请输入详细地址"></textarea>
        </div>
        <div class="modal-foot">
          <div class="pay-total">应付 <b>¥{{ totalAmount }}</b></div>
          <button class="btn" @click="submitOrder">提交订单</button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { cartList, cartUpdate, cartDelete } from '../../api/cart'
import { productDetail } from '../../api/product'
import { orderCreate } from '../../api/order'
import { showToast } from '../../utils/toast'

const defaultImg = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="80" height="80"><rect width="100%" height="100%" fill="%23ddd"/></svg>'

const router = useRouter()
const rows = ref([])
const checkoutVisible = ref(false)
const shipping = reactive({ shippingName: '', shippingPhone: '', shippingAddress: '' })

const selectedRows = computed(() => rows.value.filter((r) => r.cart.selected === 1))
const selectedCount = computed(() =>
  selectedRows.value.reduce((s, r) => s + r.cart.quantity, 0))
const totalAmount = computed(() =>
  selectedRows.value.reduce((s, r) => s + r.product.price * r.cart.quantity, 0).toFixed(2))
const allSelected = computed(() => rows.value.length && selectedRows.value.length === rows.value.length)

async function loadData() {
  const carts = (await cartList()).data
  const result = []
  for (const cart of carts) {
    const product = (await productDetail(cart.productId)).data
    result.push({ cart, product })
  }
  rows.value = result
}

async function toggleSelect(r) {
  r.cart.selected = r.cart.selected === 1 ? 0 : 1
  await cartUpdate({ id: r.cart.id, selected: r.cart.selected })
}

async function toggleAll() {
  const target = allSelected.value ? 0 : 1
  for (const r of rows.value) {
    r.cart.selected = target
    await cartUpdate({ id: r.cart.id, selected: target })
  }
}

async function changeQty(r, q) {
  if (q < 1) return
  r.cart.quantity = q
  await cartUpdate({ id: r.cart.id, quantity: q })
}

async function remove(r) {
  await cartDelete(r.cart.id)
  showToast('已删除', 'success')
  loadData()
}

function openCheckout() {
  checkoutVisible.value = true
}

async function submitOrder() {
  if (!shipping.shippingName || !shipping.shippingPhone || !shipping.shippingAddress) {
    showToast('请完整填写收货信息', 'warning')
    return
  }
  await orderCreate(shipping)
  showToast('下单成功', 'success')
  checkoutVisible.value = false
  router.push('/user')
}

onMounted(loadData)
</script>

<style scoped>
.content {
  padding: 30px 0 50px;
}

.page-title {
  margin-bottom: 20px;
  font-size: 22px;
}

.cart-box {
  background: #fff;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
  overflow: hidden;
}

.thead {
  display: flex;
  align-items: center;
  background: var(--bg);
  padding: 14px 20px;
  color: var(--text-light);
  font-size: 13px;
}

.row {
  display: flex;
  align-items: center;
  padding: 18px 20px;
  border-bottom: 1px solid var(--border);
}

.check {
  width: 60px;
  display: flex;
  justify-content: center;
}

.col-info {
  flex: 1;
  display: flex;
  align-items: center;
  gap: 14px;
}

.col-info img {
  width: 70px;
  height: 70px;
  object-fit: cover;
  border-radius: 4px;
}

.name {
  font-size: 14px;
}

.name:hover {
  color: var(--primary);
}

.col-price {
  width: 110px;
  text-align: center;
}

.col-qty {
  width: 130px;
  justify-content: center;
}

.qty {
  display: flex;
  align-items: center;
  gap: 10px;
}

.qty button {
  width: 26px;
  height: 26px;
  border: 1px solid var(--border);
  background: #fff;
  border-radius: 4px;
}

.col-total {
  width: 120px;
  text-align: center;
  color: var(--primary);
  font-weight: 600;
}

.col-op {
  width: 80px;
  text-align: center;
}

.del {
  border: none;
  background: none;
  color: var(--text-muted);
}

.del:hover {
  color: var(--primary);
}

.settle-bar {
  display: flex;
  justify-content: flex-end;
  align-items: center;
  gap: 24px;
  padding: 18px 24px;
}

.amount {
  color: var(--primary);
  font-size: 22px;
  font-weight: 700;
}

.empty-box {
  background: #fff;
  border-radius: var(--radius);
  text-align: center;
  padding: 80px 0;
  box-shadow: var(--shadow);
}

.empty-box p {
  color: var(--text-muted);
  margin-bottom: 20px;
}

.modal-mask {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 200;
}

.modal {
  width: 460px;
  background: #fff;
  border-radius: 10px;
  padding: 28px;
}

.modal h3 {
  margin-bottom: 20px;
}

.field {
  display: flex;
  align-items: flex-start;
  margin-bottom: 16px;
}

.field label {
  width: 70px;
  line-height: 36px;
  color: var(--text-light);
}

.field input,
.field textarea {
  flex: 1;
  padding: 8px 12px;
  border: 1px solid var(--border);
  border-radius: 6px;
  outline: none;
}

.modal-foot {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 20px;
}

.pay-total b {
  color: var(--primary);
  font-size: 20px;
}
/* ===== 视觉增强：朱砂 · 鎏金 · 墨纸 ===== */
.page-head {
  display: flex;
  align-items: baseline;
  gap: 14px;
  margin: 28px 0 20px;
}

.page-title {
  position: relative;
  padding-left: 16px;
  font-family: var(--font-serif);
  font-size: 23px;
  letter-spacing: 0.04em;
  color: var(--ink);
}

.page-title::before {
  content: '';
  position: absolute;
  left: 0;
  top: 50%;
  transform: translateY(-50%);
  width: 4px;
  height: 20px;
  border-radius: 2px;
  background: linear-gradient(180deg, var(--primary), var(--gold));
}

.head-count {
  font-size: 12.5px;
  color: #a9a196;
  letter-spacing: 0.04em;
}

.cart-box {
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: 0 20px 46px -44px rgba(28, 24, 20, 0.55);
  overflow: hidden;
}

.thead {
  background: var(--bg);
  border-bottom: 1px solid var(--border-light);
  font-size: 12px;
  letter-spacing: 0.08em;
  color: #9c968c;
}

.row {
  border-bottom: 1px solid var(--border-light);
  transition: background 0.3s var(--ease);
}

.row:hover {
  background: #fdfbf7;
}

.row img {
  width: 74px;
  height: 74px;
  border-radius: 12px;
  object-fit: cover;
  border: 1px solid var(--border-light);
}

.name {
  font-family: var(--font-serif);
  font-size: 14.5px;
  color: var(--ink);
  transition: color 0.3s var(--ease);
}

.name:hover {
  color: var(--primary);
}

.qty {
  display: inline-flex;
  align-items: center;
  border: 1px solid var(--border);
  border-radius: var(--radius-pill);
  overflow: hidden;
}

.qty button {
  width: 28px;
  height: 30px;
  border: none;
  background: #fff;
  font-size: 14px;
  color: var(--text-light);
  cursor: pointer;
  transition: background 0.25s var(--ease);
}

.qty button:hover {
  background: var(--bg);
}

.qty span {
  min-width: 34px;
  text-align: center;
  font-size: 13.5px;
  color: var(--ink);
}

.col-total {
  font-family: var(--font-serif);
  font-size: 15.5px;
  color: var(--primary);
}

.del {
  font-size: 12.5px;
  color: #a9a196;
  background: none;
  border: none;
  cursor: pointer;
  transition: color 0.3s var(--ease);
}

.del:hover {
  color: var(--primary);
}

.settle-bar {
  background: linear-gradient(90deg, #fff, #fbf5ef);
  border-top: 1px solid var(--border-light);
}

.amount {
  font-family: var(--font-serif);
  font-size: 22px;
  color: var(--primary);
}

.settle-bar .btn {
  padding: 12px 34px;
  border: none;
  border-radius: var(--radius-pill);
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  color: #fff;
  letter-spacing: 0.14em;
  box-shadow: 0 16px 30px -22px rgba(122, 27, 27, 0.9);
  transition: all 0.3s var(--ease);
}

.settle-bar .btn:hover:not(:disabled) {
  transform: translateY(-1px);
  filter: brightness(1.06);
}

.empty-box {
  padding: 66px 20px 60px;
  text-align: center;
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: 0 20px 46px -44px rgba(28, 24, 20, 0.5);
}

.empty-seal {
  width: 58px;
  height: 58px;
  margin: 0 auto 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 16px;
  font-family: var(--font-serif);
  font-size: 26px;
  color: #fff;
  background: linear-gradient(150deg, var(--primary-light), var(--primary-dark));
  box-shadow: 0 0 0 6px rgba(201, 160, 99, 0.12);
}

.empty-title {
  font-family: var(--font-serif);
  font-size: 17px;
  letter-spacing: 0.04em;
  color: var(--ink);
}

.empty-sub {
  margin-top: 9px;
  font-size: 12.5px;
  color: #a9a196;
  letter-spacing: 0.02em;
}

.empty-box .btn {
  display: inline-block;
  margin-top: 24px;
  padding: 11px 32px;
  border-radius: var(--radius-pill);
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  color: #fff;
  letter-spacing: 0.14em;
  font-size: 13.5px;
  box-shadow: 0 16px 30px -22px rgba(122, 27, 27, 0.9);
}

.modal {
  border-radius: var(--radius-lg);
  padding: 28px;
}

.modal input,
.modal textarea {
  border: 1px solid var(--border);
  border-radius: 12px;
  padding: 11px 14px;
  outline: none;
  font-size: 13.5px;
  transition: all 0.3s var(--ease);
}

.modal input:focus,
.modal textarea:focus {
  border-color: var(--gold);
  box-shadow: 0 0 0 4px rgba(201, 160, 99, 0.12);
}

.modal-foot .btn {
  padding: 11px 28px;
  border-radius: var(--radius-pill);
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  color: #fff;
  letter-spacing: 0.12em;
}
</style>
