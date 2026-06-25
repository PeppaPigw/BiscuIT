import {createRouter , createWebHashHistory} from 'vue-router'
import Index from "../views/index.vue"
import Load from "../views/load.vue"
import Register from "../views/register.vue"
import Add from "../views/add.vue"
import Product from '../views/product.vue'
import Information from '../views/information.vue'
import change from "../views/change.vue"
import star from "../views/star.vue"
import myProduct from "../views/myProduct.vue"
import adjustProduct from '@/views/adjustProduct.vue'
import conversation from '@/views/conversation.vue'
import aboutUs from '@/views/aboutUs.vue'

const routes=[
    {
        path:"/index",
        name:"index",
        component:Index
    },
    {
        path:"/load",
        name:"load",
        component:Load
    }, 
    {
        path:"/register",
        name:"register",
        component:Register
    },
    {
        path:"/add",
        name:"add",
        component:Add
    },
    {
        path:"/product",
        name:"product",
        component:Product
    },
    {
        path:"/information",
        name:"information",
        component:Information,
    },
    {
        path:"/change",
        name:"change",
        component:change
    },
    {
        path:"/star",
        name:"star",
        component:star,
    },
    {
        path:"/myProduct",
        name:"myProduct",
        component:myProduct
    },
    {
        path:"/adjustProduct",
        name:"adjustProduct",
        component:adjustProduct,
    },
    {
        path:"/conversation",
        name:"conversation",
        component:conversation,
    },
    {
        path:"/aboutUs",
        name:"aboutUs",
        component:aboutUs
    }
]

const router = createRouter({
    history:createWebHashHistory(),
    routes
})
export default router