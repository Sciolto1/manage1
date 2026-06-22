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
          <el-menu :default-active="activeMenu" class="menu" mode="vertical">
            <el-menu-item index="employees">
              <router-link to="/employees">
                <i class="el-icon-user"></i>
                <span>人员管理</span>
              </router-link>
            </el-menu-item>
            <el-menu-item index="departments">
              <i class="el-icon-sitemap"></i>
              <span>部门管理</span>
            </el-menu-item>
            <el-menu-item index="salary">
              <i class="el-icon-wallet"></i>
              <span>工资管理</span>
            </el-menu-item>
            <el-menu-item index="transfer">
              <i class="el-icon-transfer"></i>
              <span>人员调动</span>
            </el-menu-item>
            <el-menu-item index="fund">
              <i class="el-icon-building"></i>
              <span>公积金管理</span>
            </el-menu-item>
            <el-menu-item index="training">
              <i class="el-icon-book-open"></i>
              <span>培训管理</span>
            </el-menu-item>
            <el-menu-item index="assessment">
              <i class="el-icon-chart-bar"></i>
              <span>考核管理</span>
            </el-menu-item>
            <el-menu-item index="insurance">
              <i class="el-icon-shield"></i>
              <span>保险管理</span>
            </el-menu-item>
          </el-menu>
        </el-aside>
        <el-main class="main">
          <router-view></router-view>
          <div v-if="$route.path === '/'" class="welcome">
            <h2>欢迎使用人事管理系统</h2>
            <p>这是一个功能完整的人事管理系统，包含人员管理、工资管理、培训管理等模块。</p>
          </div>
        </el-main>
      </el-container>
    </el-container>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { ElMessage } from 'element-plus'

const realName = ref(localStorage.getItem('realName') || '')

const activeMenu = computed(() => {
  const path = window.location.pathname
  if (path.includes('/employees')) return 'employees'
  if (path.includes('/departments')) return 'departments'
  if (path.includes('/salary')) return 'salary'
  if (path.includes('/transfer')) return 'transfer'
  if (path.includes('/fund')) return 'fund'
  if (path.includes('/training')) return 'training'
  if (path.includes('/assessment')) return 'assessment'
  if (path.includes('/insurance')) return 'insurance'
  return 'employees'
})

const handleLogout = () => {
  localStorage.removeItem('token')
  localStorage.removeItem('userId')
  localStorage.removeItem('username')
  localStorage.removeItem('realName')
  localStorage.removeItem('roleId')
  ElMessage.success('退出成功')
  setTimeout(() => {
    window.location.href = '/login'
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

.welcome {
  padding: 40px;
  background: white;
  border-radius: 10px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
}

.welcome h2 {
  color: #333;
  margin-bottom: 10px;
}

.welcome p {
  color: #666;
}
</style>