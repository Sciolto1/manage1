<template>
  <div class="home-container">
    <el-container>
      <el-header class="header">
        <div class="header-left">
          <h1>人事管理系统</h1>
        </div>
        <div class="header-right">
          <span>欢迎, {{ realName }}</span>
          <el-button type="text" @click="handleLogout">退出登录</el-button>
        </div>
      </el-header>
      <el-container>
        <el-aside width="200px" class="aside">
          <el-menu :default-active="activeMenu" class="menu" mode="inline">
            <el-menu-item index="employees" @click="navigateTo('/employees')">
              <i class="el-icon-user"></i>
              <span>人员管理</span>
            </el-menu-item>
            <el-menu-item index="departments" @click="navigateTo('/departments')">
              <i class="el-icon-office-building"></i>
              <span>部门管理</span>
            </el-menu-item>
            <el-menu-item index="positions" @click="navigateTo('/positions')">
              <i class="el-icon-suitcase"></i>
              <span>职位管理</span>
            </el-menu-item>
          </el-menu>
        </el-aside>
        <el-main class="main">
          <router-view></router-view>
        </el-main>
      </el-container>
    </el-container>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { useRouter, useRoute } from 'vue-router'

const router = useRouter()
const route = useRoute()
const realName = ref(localStorage.getItem('realName') || '')

const activeMenu = computed(() => {
  const path = route.path
  if (path.includes('employees')) return 'employees'
  if (path.includes('departments')) return 'departments'
  if (path.includes('positions')) return 'positions'
  return 'employees'
})

const navigateTo = (path) => {
  router.push(path)
}

const handleLogout = () => {
  localStorage.removeItem('token')
  localStorage.removeItem('userId')
  localStorage.removeItem('username')
  localStorage.removeItem('realName')
  localStorage.removeItem('roleId')
  ElMessage.success('退出成功')
  setTimeout(() => {
    router.push('/login')
  }, 1000)
}
</script>

<style scoped>
.home-container {
  height: 100vh;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
}

.header-left h1 {
  margin: 0;
  font-size: 20px;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 20px;
}

.header-right span {
  font-size: 14px;
}

.header-right button {
  color: white;
}

.aside {
  background: #f5f5f5;
}

.menu {
  height: 100%;
}

.main {
  padding: 20px;
}
</style>