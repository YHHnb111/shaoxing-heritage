import { createRouter, createWebHistory } from 'vue-router'
import { useUserStore } from '../stores/user'

const routes = [
  {
    path: '/login',
    name: 'login',
    component: () => import('../views/login/index.vue'),
    meta: { title: '登录' }
  },
  {
    path: '/',
    component: () => import('../layout/index.vue'),
    redirect: '/dashboard',
    children: [
      {
        path: 'dashboard',
        component: () => import('../views/dashboard/index.vue'),
        meta: { title: '工作台' }
      },
      {
        path: 'category',
        component: () => import('../views/category/index.vue'),
        meta: { title: '非遗分类' }
      },
      {
        path: 'inheritor',
        component: () => import('../views/inheritor/index.vue'),
        meta: { title: '传承人' }
      },
      {
        path: 'heritage',
        component: () => import('../views/heritage/index.vue'),
        meta: { title: '非遗项目' }
      },
      {
        path: 'activity',
        component: () => import('../views/activity/index.vue'),
        meta: { title: '活动管理' }
      },
      {
        path: 'registration',
        component: () => import('../views/registration/index.vue'),
        meta: { title: '报名审核' }
      },
      {
        path: 'shop',
        component: () => import('../views/shop/index.vue'),
        meta: { title: '店铺管理' }
      },
      {
        path: 'product-category',
        component: () => import('../views/product-category/index.vue'),
        meta: { title: '商品分类' }
      },
      {
        path: 'product',
        component: () => import('../views/product/index.vue'),
        meta: { title: '商品管理' }
      },
      {
        path: 'order',
        component: () => import('../views/order/index.vue'),
        meta: { title: '订单管理' }
      },
      {
        path: 'consultation',
        component: () => import('../views/consultation/index.vue'),
        meta: { title: '咨询管理' }
      },
      {
        path: 'notice',
        component: () => import('../views/notice/index.vue'),
        meta: { title: '公告管理' }
      },
      {
        path: 'video-category',
        component: () => import('../views/video-category/index.vue'),
        meta: { title: '视频分类' }
      },
      {
        path: 'video',
        component: () => import('../views/video/index.vue'),
        meta: { title: '视频管理' }
      },
      {
        path: 'statistics',
        component: () => import('../views/statistics/index.vue'),
        meta: { title: '数据统计' }
      },
      {
        path: 'browse-log',
        component: () => import('../views/browse-log/index.vue'),
        meta: { title: '访问日志' }
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to, from, next) => {
  const userStore = useUserStore()
  document.title = to.meta.title ? `${to.meta.title} - 非遗管理系统` : '非遗管理系统'
  if (to.path === '/login') {
    next()
  } else if (!userStore.token) {
    next('/login')
  } else {
    next()
  }
})

export default router
