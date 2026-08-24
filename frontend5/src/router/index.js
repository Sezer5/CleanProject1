import { createRouter, createWebHashHistory } from 'vue-router'

const Home = () => import('@/components/Home.vue')

const Product = () => import('@/components/product/Product.vue')

const Cart = () => import('@/components/cart/Cart.vue')

const Register = () => import('@/components/auth/Register.vue')

const Login = () => import('@/components/auth/Login.vue')

const router = createRouter({
  history: createWebHashHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'home',
      component: Home,
    },
    {
      path: '/productDetail/:slug',
      name: 'product',
      component: Product,
    },
    {
      path: '/cart',
      name: 'cart',
      component: Cart,
    },
    {
      path: '/register',
      name: 'register',
      component: Register,
    },
    {
      path: '/login',
      name: 'login',
      component: Login,
    },
    
  ],
})

export default router
