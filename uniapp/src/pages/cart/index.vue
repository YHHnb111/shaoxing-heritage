<template>
  <view class="page">
    <view class="cart-list" v-if="items.length">
      <view class="cart-item card" v-for="item in items" :key="item.id">
        <view class="check" :class="{ on: item.selected === 1 }"
              @click="toggleSelect(item)">{{ item.selected === 1 ? '✓' : '' }}</view>
        <image class="img" :src="resolveUrl(item.product.coverImage)" mode="aspectFill"
               @click="goProduct(item.productId)" />
        <view class="info">
          <view class="name ellipsis">{{ item.product.name }}</view>
          <view class="line">
            <text class="price">¥{{ item.product.price }}</text>
            <view class="q-ctrl">
              <view class="q-btn" @click="changeQty(item, -1)">-</view>
              <view class="q-num">{{ item.quantity }}</view>
              <view class="q-btn" @click="changeQty(item, 1)">+</view>
            </view>
          </view>
        </view>
        <view class="del" @click="removeItem(item)">删除</view>
      </view>
    </view>

    <view class="empty" v-else-if="!loading">购物车还是空的，去逛逛吧</view>

    <view class="bottom-bar" v-if="items.length">
      <view class="check all" :class="{ on: allSelected }" @click="toggleAll">
        {{ allSelected ? '✓' : '' }}
      </view>
      <text class="all-text">全选</text>
      <view class="total">合计：<text class="total-price">¥{{ totalPrice }}</text></view>
      <view class="settle" @click="openOrder">结算({{ selectedCount }})</view>
    </view>

    <!-- 下单弹层 -->
    <view class="mask" v-if="showOrder" @click="showOrder = false"></view>
    <view class="order-popup" v-if="showOrder">
      <view class="pop-title">确认订单</view>
      <view class="pop-field">
        <input v-model="orderForm.shippingName" placeholder="收货人姓名" class="pop-input" />
      </view>
      <view class="pop-field">
        <input v-model="orderForm.shippingPhone" placeholder="收货人手机号" type="number"
               class="pop-input" />
      </view>
      <view class="pop-field">
        <input v-model="orderForm.shippingAddress" placeholder="收货地址" class="pop-input" />
      </view>
      <view class="pop-field">
        <input v-model="orderForm.remark" placeholder="备注（选填）" class="pop-input" />
      </view>
      <view class="pop-actions">
        <view class="pop-btn cancel" @click="showOrder = false">取消</view>
        <view class="pop-btn confirm" @click="submitOrder">提交订单</view>
      </view>
    </view>
  </view>
</template>

<script setup>
import { ref, computed, reactive } from 'vue'
import { onShow } from '@dcloudio/uni-app'
import { cartList, updateCart, deleteCart } from '../../api/cart'
import { productDetail } from '../../api/product'
import { createOrder } from '../../api/order'
import { useUserStore } from '../../store/user'
import { resolveUrl } from '../../utils/config'

const userStore = useUserStore()
const loading = ref(false)
const items = ref([])
const showOrder = ref(false)
const orderForm = reactive({
  shippingName: '', shippingPhone: '', shippingAddress: '', remark: ''
})

const selectedItems = computed(() => items.value.filter((i) => i.selected === 1))
const selectedCount = computed(() =>
  selectedItems.value.reduce((s, i) => s + i.quantity, 0))
const allSelected = computed(() =>
  items.value.length > 0 && items.value.every((i) => i.selected === 1))
const totalPrice = computed(() =>
  selectedItems.value
    .reduce((s, i) => s + Number(i.product.price) * i.quantity, 0)
    .toFixed(2))

async function loadData() {
  if (!userStore.token) {
    items.value = []
    return
  }
  loading.value = true
  try {
    const res = await cartList()
    const list = []
    for (const c of res.data) {
      const p = await productDetail(c.productId)
      list.push({ ...c, product: p.data })
    }
    items.value = list
  } finally {
    loading.value = false
  }
}

async function toggleSelect(item) {
  item.selected = item.selected === 1 ? 0 : 1
  await updateCart(item.id, {
    productId: item.productId, quantity: item.quantity, selected: item.selected
  })
}

async function toggleAll() {
  const target = allSelected.value ? 0 : 1
  for (const item of items.value) {
    if (item.selected !== target) {
      item.selected = target
      await updateCart(item.id, {
        productId: item.productId, quantity: item.quantity, selected: target
      })
    }
  }
}

async function changeQty(item, step) {
  const next = item.quantity + step
  if (next < 1) return
  if (next > item.product.stock) {
    uni.showToast({ title: '超出库存', icon: 'none' })
    return
  }
  item.quantity = next
  await updateCart(item.id, {
    productId: item.productId, quantity: next, selected: item.selected
  })
}

async function removeItem(item) {
  await deleteCart(item.id)
  uni.showToast({ title: '已删除', icon: 'none' })
  loadData()
}

function goProduct(id) {
  uni.navigateTo({ url: '/pages/product/detail?id=' + id })
}

function openOrder() {
  if (!selectedItems.value.length) {
    uni.showToast({ title: '请选择商品', icon: 'none' })
    return
  }
  showOrder.value = true
}

async function submitOrder() {
  if (!orderForm.shippingName || !orderForm.shippingPhone || !orderForm.shippingAddress) {
    uni.showToast({ title: '请填写完整收货信息', icon: 'none' })
    return
  }
  await createOrder(orderForm)
  uni.showToast({ title: '下单成功', icon: 'success' })
  showOrder.value = false
  loadData()
}

onShow(() => {
  loadData()
})
</script>

<style lang="scss" scoped>
.cart-list {
  padding: 20rpx 24rpx 140rpx;
}

.cart-item {
  display: flex;
  align-items: center;
  padding: 22rpx 18rpx;
  margin-bottom: 18rpx;
}

.check {
  width: 44rpx;
  height: 44rpx;
  border: 2rpx solid #ccc;
  border-radius: 50%;
  text-align: center;
  line-height: 40rpx;
  font-size: 26rpx;
  color: #fff;
  flex-shrink: 0;
}

.check.on {
  background: #9d2933;
  border-color: #9d2933;
}

.img {
  width: 160rpx;
  height: 160rpx;
  border-radius: 10rpx;
  margin: 0 18rpx;
}

.info {
  flex: 1;
}

.name {
  font-size: 27rpx;
  font-weight: 600;
}

.line {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 18rpx;
}

.price {
  color: #9d2933;
  font-size: 30rpx;
  font-weight: 700;
}

.q-ctrl {
  display: flex;
  align-items: center;
}

.q-btn {
  width: 48rpx;
  height: 48rpx;
  line-height: 44rpx;
  text-align: center;
  border: 1rpx solid #ddd;
  font-size: 28rpx;
}

.q-num {
  width: 64rpx;
  text-align: center;
  font-size: 26rpx;
}

.del {
  font-size: 22rpx;
  color: #999;
  padding: 0 10rpx;
}

.bottom-bar {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  height: 100rpx;
  background: #fff;
  display: flex;
  align-items: center;
  padding: 0 24rpx;
  box-shadow: 0 -2rpx 12rpx rgba(0, 0, 0, 0.05);
}

.all {
  width: 40rpx;
  height: 40rpx;
  line-height: 36rpx;
}

.all-text {
  font-size: 26rpx;
  margin-left: 12rpx;
}

.total {
  flex: 1;
  text-align: right;
  font-size: 26rpx;
  margin-right: 20rpx;
}

.total-price {
  color: #9d2933;
  font-size: 34rpx;
  font-weight: 700;
}

.settle {
  background: #9d2933;
  color: #fff;
  border-radius: 40rpx;
  padding: 16rpx 40rpx;
  font-size: 28rpx;
}

.mask {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.5);
  z-index: 10;
}

.order-popup {
  position: fixed;
  left: 0;
  right: 0;
  bottom: 0;
  background: #fff;
  border-radius: 24rpx 24rpx 0 0;
  padding: 36rpx 40rpx;
  z-index: 11;
}

.pop-title {
  font-size: 32rpx;
  font-weight: 700;
  text-align: center;
  margin-bottom: 28rpx;
}

.pop-field {
  margin-bottom: 20rpx;
}

.pop-input {
  border: 1rpx solid #e8e4dc;
  border-radius: 12rpx;
  padding: 20rpx 24rpx;
  font-size: 27rpx;
}

.pop-actions {
  display: flex;
  margin-top: 24rpx;
}

.pop-btn {
  flex: 1;
  text-align: center;
  border-radius: 40rpx;
  padding: 20rpx 0;
  font-size: 28rpx;
  margin: 0 8rpx;
}

.pop-btn.cancel {
  background: #f4f1ea;
  color: #666;
}

.pop-btn.confirm {
  background: #9d2933;
  color: #fff;
}
</style>
