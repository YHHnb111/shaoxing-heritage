import { createRouter, createWebHistory } from 'vue-router'

const routes = [
  {
    path: '/login',
    component: () => import('../views/login/index.vue')
  },
  {
    path: '/register',
    component: () => import('../views/register/index.vue')
  },
  {
    path: '/',
    component: () => import('../layout/index.vue'),
    children: [
      {
        path: '',
        component: () => import('../views/home/index.vue')
      },
      {
        path: 'heritage',
        component: () => import('../views/heritage/index.vue')
      },
      {
        path: 'map',
        component: () => import('../views/map/index.vue')
      },
      {
        path: 'heritage/:id',
        component: () => import('../views/heritage/detail.vue')
      },
      {
        path: 'inheritor',
        component: () => import('../views/inheritor/index.vue')
      },
      {
        path: 'inheritor/:id',
        component: () => import('../views/inheritor/detail.vue')
      },
      {
        path: 'activity',
        component: () => import('../views/activity/index.vue')
      },
      {
        path: 'activity/:id',
        component: () => import('../views/activity/detail.vue')
      },
      {
        path: 'notice',
        component: () => import('../views/notice/index.vue')
      },
      {
        path: 'notice/:id',
        component: () => import('../views/notice/detail.vue')
      },
      {
        path: 'shop',
        component: () => import('../views/shop/index.vue')
      },
      {
        path: 'product/:id',
        component: () => import('../views/product/detail.vue')
      },
      {
        path: 'video',
        component: () => import('../views/video/index.vue')
      },
      {
        path: 'video/:id',
        component: () => import('../views/video/detail.vue')
      },
      {
        path: 'search',
        component: () => import('../views/search/index.vue')
      },
      {
        path: 'cart',
        component: () => import('../views/cart/index.vue'),
        meta: { requiresAuth: true }
      },
      {
        path: 'consultation',
        component: () => import('../views/consultation/index.vue'),
        meta: { requiresAuth: true }
      },
      {
        path: 'user',
        component: () => import('../views/user/index.vue'),
        meta: { requiresAuth: true }
      },
      {
        path: 'ai',
        component: () => import('../views/ai/index.vue'),
        meta: { requiresAuth: true }
      }
    ]
  },
  {
    path: '/:pathMatch(.*)*',
    redirect: '/'
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior() {
    return { top: 0 }
  }
})

router.beforeEach((to, from, next) => {
  const token = localStorage.getItem('token')
  if (to.meta.requiresAuth && !token) {
    next({ path: '/login', query: { redirect: to.fullPath } })
  } else {
    next()
  }
})

export default router
