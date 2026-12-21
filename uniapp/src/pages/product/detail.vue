<template>
  <view class="page" v-if="data">
    <swiper class="swiper" circular indicator-dots indicator-color="rgba(255,255,255,.5)"
            indicator-active-color="#9d2933">
      <swiper-item v-for="(img, i) in imageList" :key="i">
        <image class="swiper-img" :src="resolveUrl(img)" mode="aspectFill" />
      </swiper-item>
    </swiper>

    <view class="base card">
      <view class="price-row">
        <text class="price">¥{{ data.price }}</text>
        <text class="origin" v-if="data.originalPrice">¥{{ data.originalPrice }}</text>
      </view>
      <view class="name">{{ data.name }}</view>
      <view class="sub">
        <text>销量 {{ data.sales }}</text>
        <text>库存 {{ data.stock }}</text>
      </view>
    </view>

    <view class="qty card">
      <text class="q-label">数量</text>
      <view class="q-ctrl">
        <view class="q-btn" @click="changeQty(-1)">-</view>
        <view class="q-num">{{ quantity }}</view>
        <view class="q-btn" @click="changeQty(1)">+</view>
      </view>
    </view>

    <view class="section card" v-if="data.description">
      <view class="h-title">商品简介</view>
      <view class="content">{{ data.description }}</view>
    </view>

    <view class="section card">
      <view class="h-title">商品详情</view>
      <view class="content rich">{{ data.content }}</view>
    </view>

    <view class="bottom-bar">
      <view class="fav" @click="toggleFav">
        <view class="fav-icon" :class="{ on: isFav }">{{ isFav ? '★' : '☆' }}</view>
        <text>收藏</text>
      </view>
      <view class="bar-btn cart" @click="handleAddCart">加入购物车</view>
      <view class="bar-btn buy" @click="handleBuyNow">立即购买</view>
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
import { onLoad } from '@dcloudio/uni-app'
import { productDetail } from '../../api/product'
import { addCart } from '../../api/cart'
import { checkFavorite, toggleFavorite } from '../../api/favorite'
import { createOrder } from '../../api/order'
import { post } from '../../utils/request'
import { useUserStore } from '../../store/user'
import { resolveUrl } from '../../utils/config'

const userStore = useUserStore()
const data = ref(null)
const quantity = ref(1)
const isFav = ref(false)
const showOrder = ref(false)
const orderForm = reactive({
  shippingName: '', shippingPhone: '', shippingAddress: '', remark: ''
})

const imageList = computed(() => {
  if (!data.value) return []
  if (data.value.images) {
    try {
      const arr = JSON.parse(data.value.images)
      if (arr.length) return arr
    } catch (e) { /* ignore */ }
  }
  return data.value.coverImage ? [data.value.coverImage] : []
})

function changeQty(step) {
  const next = quantity.value + step
  if (next < 1) return
  if (next > data.value.stock) {
    uni.showToast({ title: '超出库存', icon: 'none' })
    return
  }
  quantity.value = next
}

function requireLogin() {
  if (!userStore.token) {
    uni.showToast({ title: '请先登录', icon: 'none' })
    uni.navigateTo({ url: '/pages/login/index' })
    return false
  }
  return true
}

async function handleAddCart() {
  if (!requireLogin()) return
  await addCart({ productId: data.value.id, quantity: quantity.value, selected: 0 })
  uni.showToast({ title: '已加入购物车', icon: 'success' })
}

async function handleBuyNow() {
  if (!requireLogin()) return
  await addCart({ productId: data.value.id, quantity: quantity.value, selected: 1 })
  showOrder.value = true
}

async function submitOrder() {
  if (!orderForm.shippingName || !orderForm.shippingPhone || !orderForm.shippingAddress) {
    uni.showToast({ title: '请填写完整收货信息', icon: 'none' })
    return
  }
  const res = await createOrder(orderForm)
  uni.showToast({ title: '下单成功', icon: 'success' })
  showOrder.value = false
  setTimeout(() => {
    uni.switchTab({ url: '/pages/user/index' })
  }, 800)
}

async function toggleFav() {
  if (!requireLogin()) return
  await toggleFavorite(data.value.id)
  isFav.value = !isFav.value
  uni.showToast({ title: isFav.value ? '已收藏' : '已取消', icon: 'none' })
}

onLoad((opts) => {
  productDetail(opts.id).then(async (r) => {
    data.value = r.data
    if (userStore.token) {
      const fav = await checkFavorite(r.data.id)
      isFav.value = fav.data
    }
  })
  post('/portal/browse-log', { targetType: 3, targetId: Number(opts.id) }).catch(() => {})
})
</script>

<style lang="scss" scoped>
.swiper {
  width: 100%;
  height: 600rpx;
}

.swiper-img {
  width: 100%;
  height: 600rpx;
}

.base {
  margin: 24rpx;
  padding: 28rpx;
}

.price-row {
  display: flex;
  align-items: baseline;
}

.price {
  color: #9d2933;
  font-size: 44rpx;
  font-weight: 700;
}

.origin {
  color: #aaa;
  font-size: 26rpx;
  text-decoration: line-through;
  margin-left: 16rpx;
}

.name {
  font-size: 32rpx;
  font-weight: 600;
  margin: 16rpx 0;
}

.sub {
  display: flex;
  justify-content: space-between;
  color: #999;
  font-size: 24rpx;
}

.qty {
  margin: 24rpx;
  padding: 24rpx 28rpx;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.q-label {
  font-size: 28rpx;
}

.q-ctrl {
  display: flex;
  align-items: center;
}

.q-btn {
  width: 56rpx;
  height: 56rpx;
  line-height: 52rpx;
  text-align: center;
  border: 1rpx solid #ddd;
  font-size: 32rpx;
}

.q-num {
  width: 80rpx;
  text-align: center;
  font-size: 28rpx;
}

.section {
  margin: 24rpx;
  padding: 28rpx;
}

.h-title {
  font-size: 30rpx;
  font-weight: 700;
  border-left: 8rpx solid #9d2933;
  padding-left: 14rpx;
  margin-bottom: 16rpx;
}

.content {
  color: #555;
  font-size: 27rpx;
  line-height: 1.8;
}

.rich {
  white-space: pre-wrap;
}

.bottom-bar {
  display: flex;
  align-items: center;
  height: 110rpx;
  padding: 0 20rpx;
}

.fav {
  width: 120rpx;
  text-align: center;
  font-size: 22rpx;
  color: #666;
}

.fav-icon {
  font-size: 40rpx;
}

.fav-icon.on {
  color: #c9a063;
}

.bar-btn {
  flex: 1;
  text-align: center;
  color: #fff;
  border-radius: 40rpx;
  padding: 20rpx 0;
  font-size: 28rpx;
  margin: 0 8rpx;
}

.bar-btn.cart {
  background: #c9a063;
}

.bar-btn.buy {
  background: #9d2933;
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
