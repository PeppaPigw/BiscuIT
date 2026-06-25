import { createApp } from 'vue'
import App from './App.vue'
import './registerServiceWorker'
import ElementPlus from 'element-plus'
import 'element-plus/dist/index.css'
import ElementIcon from "./plugins/icons"
import router from "./router/index.js"
import vuex from "./store/index.js"

const app = createApp(App);
app.use(vuex);
app.use(router);


 
app.mount('#app');


