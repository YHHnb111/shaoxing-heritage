<template>
  <div class="container detail" v-if="data">
    <div class="breadcrumb">
      <router-link to="/">首页</router-link> /
      <router-link to="/shop">商城</router-link> /
      <span>{{ data.name }}</span>
    </div>

    <div class="top">
      <div class="gallery">
        <img :src="currentImg" class="main-img" :alt="data.name" />
        <div class="thumbs" v-if="imgList.length">
          <img v-for="(img, i) in imgList" :key="i" :src="img"
               :class="{ active: currentImg === img }"
               @click="currentImg = img" />
        </div>
      </div>

      <div class="info">
        <h1>{{ data.name }}</h1>
        <p class="desc">{{ data.description }}</p>
        <div class="price-box">
          <div class="price-row">
            <span class="label">价格</span>
            <span class="price">¥{{ data.price }}</span>
            <span class="origin" v-if="data.originalPrice">¥{{ data.originalPrice }}</span>
          </div>
        </div>
        <ul class="meta">
          <li>销量 {{ data.sales || 0 }}</li>
          <li>库存 {{ data.stock || 0 }}</li>
          <li>
            <button class="fav-btn" :class="{ on: isFav }" @click="toggleFav">
              {{ isFav ? '★ 已收藏' : '☆ 收藏' }}
            </button>
          </li>
        </ul>

        <div class="qty-row">
          <span class="label">数量</span>
          <div class="qty">
            <button @click="qty > 1 && qty--">-</button>
            <input v-model.number="qty" type="number" min="1" />
            <button @click="qty++">+</button>
          </div>
        </div>

        <div class="action">
          <button class="btn cart" @click="addCart">加入购物车</button>
          <button class="btn buy" @click="buyNow">立即购买</button>
        </div>

        <ul class="promise">
          <li><b>✓</b> 非遗工坊直供</li>
          <li><b>✓</b> 顺丰包邮</li>
          <li><b>✓</b> 7 天无理由退换</li>
        </ul>
      </div>
    </div>

    <div class="section">
      <h3 class="h-title">商品详情</h3>
      <p class="rich" style="white-space: pre-wrap">{{ data.content || '暂无详细描述' }}</p>
    </div>

    <div class="section">
      <h3 class="h-title">用户评价（{{ comments.length }}）</h3>
      <div class="comment-form">
        <textarea v-model="commentText" rows="2" placeholder="分享你的使用感受..."></textarea>
        <button class="btn" @click="postComment">发表评价</button>
      </div>
      <ul class="comment-list">
        <li v-for="c in comments" :key="c.id">
          <div class="c-head">
            <span class="c-user">用户{{ c.userId }}</span>
            <span class="c-score">{{ '★'.repeat(c.score || 5) }}</span>
            <span class="c-date">{{ formatDate(c.createTime) }}</span>
          </div>
          <p class="c-content">{{ c.content }}</p>
        </li>
      </ul>
      <div v-if="!comments.length" class="empty">还没有评价，快来抢沙发吧</div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { productDetail } from '../../api/product'
import { cartAdd } from '../../api/cart'
import { commentList, commentAdd } from '../../api/comment'
import { checkFavorite, addFavorite, removeFavorite } from '../../api/favorite'
import { useUserStore } from '../../stores/user'
import { showToast } from '../../utils/toast'
import request from '../../utils/request'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()

const data = ref(null)
const qty = ref(1)
const comments = ref([])
const commentText = ref('')
const isFav = ref(false)

const imgList = computed(() => {
  if (!data.value.images) return []
  try {
    const arr = JSON.parse(data.value.images)
    return Array.isArray(arr) ? arr : []
  } catch {
    return []
  }
})

const currentImg = computed(() => data.value.coverImage || defaultImg)

const defaultImg = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="500" height="400"><rect width="100%" height="100%" fill="%23ddd"/><text x="50%" y="50%" font-size="20" fill="%23999" text-anchor="middle">暂无图片</text></svg>'

function formatDate(d) {
  return d ? d.replace('T', ' ').slice(0, 16) : ''
}

function requireLogin() {
  if (!userStore.token) {
    showToast('请先登录', 'warning')
    router.push({ path: '/login', query: { redirect: route.fullPath } })
    return false
  }
  return true
}

async function addCart() {
  if (!requireLogin()) return
  await cartAdd({ productId: data.value.id, quantity: qty.value })
  showToast('已加入购物车', 'success')
}

async function buyNow() {
  if (!requireLogin()) return
  await cartAdd({ productId: data.value.id, quantity: qty.value })
  router.push('/cart')
}

async function toggleFav() {
  if (!requireLogin()) return
  if (isFav.value) {
    await removeFavorite(data.value.id)
    isFav.value = false
    showToast('已取消收藏', 'info')
  } else {
    await addFavorite(data.value.id)
    isFav.value = true
    showToast('收藏成功', 'success')
  }
}

async function postComment() {
  if (!requireLogin()) return
  if (!commentText.value.trim()) {
    showToast('请输入评价内容', 'warning')
    return
  }
  await commentAdd({ productId: data.value.id, content: commentText.value, score: 5 })
  showToast('评价成功', 'success')
  commentText.value = ''
  loadComments()
}

function loadComments() {
  commentList(data.value.id).then((r) => comments.value = r.data)
}

onMounted(async () => {
  const id = route.params.id
  data.value = (await productDetail(id)).data
  loadComments()
  request.post('/portal/browse-log', { targetType: 3, targetId: Number(id) }).catch(() => {})
  if (userStore.token) {
    checkFavorite(id).then((r) => isFav.value = r.data)
  }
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

.top {
  display: grid;
  grid-template-columns: 480px 1fr;
  gap: 36px;
  background: #fff;
  padding: 28px;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
}

.main-img {
  width: 100%;
  height: 380px;
  object-fit: cover;
  border-radius: 6px;
}

.thumbs {
  display: flex;
  gap: 10px;
  margin-top: 12px;
}

.thumbs img {
  width: 64px;
  height: 64px;
  object-fit: cover;
  border-radius: 4px;
  border: 2px solid transparent;
  cursor: pointer;
}

.thumbs img.active {
  border-color: var(--primary);
}

.info h1 {
  font-size: 24px;
  margin-bottom: 10px;
}

.desc {
  color: var(--text-muted);
  margin-bottom: 18px;
}

.price-box {
  background: var(--bg);
  border-radius: 6px;
  padding: 16px;
  margin-bottom: 16px;
}

.price-row {
  display: flex;
  align-items: baseline;
  gap: 12px;
}

.price-row .label {
  color: var(--text-muted);
}

.price {
  color: var(--primary);
  font-size: 28px;
  font-weight: 700;
}

.origin {
  color: var(--text-muted);
  text-decoration: line-through;
}

.meta {
  display: flex;
  gap: 24px;
  color: var(--text-light);
  margin-bottom: 18px;
}

.fav-btn {
  border: none;
  background: none;
  color: var(--text-light);
}

.fav-btn.on {
  color: var(--gold);
}

.qty-row {
  display: flex;
  align-items: center;
  gap: 14px;
  margin-bottom: 24px;
}

.qty {
  display: flex;
  align-items: center;
}

.qty button {
  width: 32px;
  height: 32px;
  border: 1px solid var(--border);
  background: #fff;
}

.qty input {
  width: 60px;
  height: 32px;
  text-align: center;
  border: 1px solid var(--border);
}

.action {
  display: flex;
  gap: 14px;
}

.action .btn {
  padding: 12px 30px;
  font-size: 15px;
}

.btn.buy {
  background: var(--gold);
}

.btn.buy:hover {
  background: #b8894d;
}

.section {
  margin-top: 28px;
  background: #fff;
  padding: 28px;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
}

.h-title {
  font-size: 20px;
  padding-left: 12px;
  border-left: 4px solid var(--primary);
  margin-bottom: 18px;
}

.rich {
  color: var(--text-light);
  line-height: 1.9;
}

.comment-form {
  display: flex;
  gap: 12px;
  align-items: flex-start;
  margin-bottom: 24px;
}

.comment-form textarea {
  flex: 1;
  padding: 10px;
  border: 1px solid var(--border);
  border-radius: 6px;
  outline: none;
  resize: none;
}

.comment-list li {
  padding: 16px 0;
  border-bottom: 1px solid var(--border);
}

.c-head {
  display: flex;
  gap: 14px;
  align-items: center;
  margin-bottom: 6px;
}

.c-user {
  font-weight: 600;
}

.c-score {
  color: var(--gold);
  font-size: 12px;
}

.c-date {
  color: var(--text-muted);
  font-size: 12px;
  margin-left: auto;
}

.c-content {
  color: var(--text-light);
}

.empty {
  text-align: center;
  color: var(--text-muted);
  padding: 30px 0;
}
/* ===== 视觉增强：朱砂 · 鎏金 · 墨纸 ===== */
.breadcrumb {
  font-size: 12.5px;
  color: #a9a196;
  letter-spacing: 0.03em;
  margin: 22px 0 20px;
}

.top {
  grid-template-columns: 460px 1fr;
  gap: 40px;
  padding: 30px;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: 0 22px 50px -46px rgba(28, 24, 20, 0.6);
}

.main-img {
  height: auto;
  aspect-ratio: 1 / 1;
  border-radius: var(--radius);
  border: 1px solid var(--border-light);
}

.thumbs img {
  width: 74px;
  height: 74px;
  object-fit: cover;
  border-radius: 10px;
  border: 1px solid var(--border-light);
  opacity: 0.75;
  cursor: pointer;
  transition: all 0.3s var(--ease);
}

.thumbs img:hover {
  opacity: 1;
  transform: translateY(-2px);
}

.thumbs img.active {
  opacity: 1;
  border-color: var(--primary);
  box-shadow: 0 0 0 2px rgba(156, 43, 43, 0.12);
}

.info h1 {
  font-family: var(--font-serif);
  font-size: 27px;
  letter-spacing: 0.02em;
  color: var(--ink);
}

.desc {
  font-size: 13.5px;
  line-height: 1.9;
  color: var(--text-light);
  margin-top: 12px;
}

.price-box {
  margin-top: 20px;
  padding: 16px 22px;
  border-radius: var(--radius);
  border: 1px solid rgba(201, 160, 99, 0.3);
  background: linear-gradient(120deg, #fbf4eb, #f8ece9);
}

.price {
  font-family: var(--font-serif);
  font-size: 32px;
  color: var(--primary);
  letter-spacing: 0.01em;
}

.meta {
  display: flex;
  align-items: center;
  gap: 24px;
  margin-top: 18px;
  font-size: 13px;
  color: var(--text-muted);
}

.fav-btn {
  padding: 5px 15px;
  border: 1px solid var(--border);
  border-radius: var(--radius-pill);
  background: #fff;
  font-size: 12.5px;
  color: var(--text-light);
  cursor: pointer;
  transition: all 0.3s var(--ease);
}

.fav-btn.on {
  border-color: var(--gold);
  background: rgba(201, 160, 99, 0.12);
  color: #96712f;
}

.qty {
  border: 1px solid var(--border);
  border-radius: var(--radius-pill);
  overflow: hidden;
}

.qty button {
  border: none;
  border-radius: 0;
  width: 34px;
  height: 34px;
  font-size: 15px;
  color: var(--text-light);
  transition: background 0.25s var(--ease);
}

.qty button:hover {
  background: var(--bg);
}

.qty input {
  width: 48px;
  height: 34px;
  border: none;
  border-left: 1px solid var(--border-light);
  border-right: 1px solid var(--border-light);
  font-size: 14px;
  color: var(--ink);
}

.action .btn {
  padding: 13px 38px;
  border-radius: var(--radius-pill);
  font-size: 14.5px;
  letter-spacing: 0.12em;
}

.btn.cart {
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  box-shadow: 0 18px 34px -26px rgba(122, 27, 27, 0.9);
}

.action .btn.buy {
  background: linear-gradient(135deg, var(--gold-light), var(--gold));
  color: #4a2f13;
  box-shadow: 0 18px 34px -26px rgba(201, 160, 99, 0.95);
}

.section {
  margin-top: 22px;
  padding: 28px 30px;
  background: #fff;
  border: 1px solid var(--border-light);
  border-radius: var(--radius-lg);
  box-shadow: 0 18px 42px -44px rgba(28, 24, 20, 0.55);
}

.section .h-title {
  font-family: var(--font-serif);
  font-size: 17px;
  letter-spacing: 0.04em;
}

.rich {
  font-size: 14px;
  line-height: 2;
  color: var(--text);
}

.comment-form {
  display: flex;
  gap: 14px;
  align-items: flex-start;
  margin-bottom: 8px;
}

.comment-form textarea {
  flex: 1;
  padding: 12px 16px;
  border: 1px solid var(--border);
  border-radius: var(--radius);
  font-size: 13.5px;
  line-height: 1.8;
  outline: none;
  transition: border-color 0.3s var(--ease);
}

.comment-form textarea:focus {
  border-color: var(--gold);
}

.comment-form .btn {
  padding: 12px 26px;
  border-radius: var(--radius-pill);
  background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
  letter-spacing: 0.1em;
}

.comment-list li {
  padding: 16px 0;
  border-bottom: 1px dashed var(--border-light);
}

.c-user {
  font-size: 13.5px;
  font-weight: 600;
  color: var(--ink);
}

.c-score {
  color: var(--gold);
  letter-spacing: 2px;
  font-size: 12px;
}

.c-date {
  color: #b6ae9f;
  font-size: 12px;
}

.c-content {
  margin-top: 8px;
  font-size: 13.5px;
  line-height: 1.95;
  color: var(--text-light);
}

.empty {
  color: #b6ae9f;
  font-size: 13px;
}

.promise {
  display: flex;
  flex-wrap: wrap;
  gap: 10px 26px;
  margin-top: 26px;
  padding-top: 20px;
  border-top: 1px dashed var(--border-light);
}

.promise li {
  font-size: 12.5px;
  color: var(--text-muted);
  letter-spacing: 0.02em;
}

.promise b {
  color: var(--gold);
  margin-right: 5px;
  font-weight: 700;
}
</style>
