<template>
  <div class="department-container">
    <div class="search-bar">
      <el-input v-model="searchForm.name" placeholder="部门名称" class="search-input" />
      <el-button type="primary" @click="search">搜索</el-button>
      <el-button @click="reset">重置</el-button>
    </div>

    <div class="table-header">
      <h3>部门列表</h3>
      <el-button type="primary" @click="openAddModal">+ 新增部门</el-button>
    </div>

    <el-table :data="tableData" border>
      <el-table-column prop="departmentId" label="ID" width="60" />
      <el-table-column prop="departmentName" label="部门名称" width="150" />
      <el-table-column prop="description" label="描述" width="200" />
      <el-table-column prop="level" label="层级" width="80" />
      <el-table-column prop="manager" label="负责人" width="100" />
      <el-table-column prop="status" label="状态" width="80">
        <template #default="scope">{{ scope.row.status === 1 ? '启用' : '禁用' }}</template>
      </el-table-column>
      <el-table-column label="操作" width="150">
        <template #default="scope">
          <el-button type="text" @click="openEditModal(scope.row)">编辑</el-button>
          <el-button type="text" @click="handleDelete(scope.row.departmentId)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-dialog :title="isEdit ? '编辑部门' : '新增部门'" :visible.sync="modalVisible" width="400px">
      <el-form :model="form" label-width="100px">
        <el-form-item label="部门名称" prop="departmentName">
          <el-input v-model="form.departmentName" />
        </el-form-item>
        <el-form-item label="描述" prop="description">
          <el-input v-model="form.description" type="textarea" />
        </el-form-item>
        <el-form-item label="层级" prop="level">
          <el-input v-model.number="form.level" type="number" />
        </el-form-item>
        <el-form-item label="负责人" prop="manager">
          <el-input v-model="form.manager" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="modalVisible = false">取消</el-button>
        <el-button type="primary" @click="save">确定</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import request from '../utils/request'

const searchForm = reactive({
  name: ''
})

const tableData = ref([])
const modalVisible = ref(false)
const isEdit = ref(false)
const form = reactive({
  departmentId: null,
  departmentName: '',
  description: '',
  level: 1,
  manager: ''
})

const initForm = () => {
  form.departmentId = null
  form.departmentName = ''
  form.description = ''
  form.level = 1
  form.manager = ''
}

const loadData = () => {
  request.get('/departments').then(res => {
    tableData.value = res.data
  })
}

const search = () => {
  loadData()
}

const reset = () => {
  searchForm.name = ''
  loadData()
}

const openAddModal = () => {
  isEdit.value = false
  initForm()
  modalVisible.value = true
}

const openEditModal = (row) => {
  isEdit.value = true
  form.departmentId = row.departmentId
  form.departmentName = row.departmentName
  form.description = row.description
  form.level = row.level
  form.manager = row.manager
  modalVisible.value = true
}

const save = () => {
  if (!form.departmentName) {
    ElMessage.error('请填写部门名称')
    return
  }
  
  if (isEdit.value) {
    request.put(`/departments/${form.departmentId}`, form).then(res => {
      if (res.code === 200) {
        ElMessage.success('修改成功')
        modalVisible.value = false
        loadData()
      } else {
        ElMessage.error(res.message)
      }
    })
  } else {
    request.post('/departments', form).then(res => {
      if (res.code === 200) {
        ElMessage.success('添加成功')
        modalVisible.value = false
        loadData()
      } else {
        ElMessage.error(res.message)
      }
    })
  }
}

const handleDelete = (id) => {
  if (confirm('确定要删除该部门吗？')) {
    request.delete(`/departments/${id}`).then(res => {
      if (res.code === 200) {
        ElMessage.success('删除成功')
        loadData()
      } else {
        ElMessage.error(res.message)
      }
    })
  }
}

onMounted(() => {
  loadData()
})
</script>

<style scoped>
.department-container {
  padding: 20px;
}

.search-bar {
  display: flex;
  gap: 10px;
  margin-bottom: 20px;
}

.search-input {
  width: 200px;
}

.table-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 15px;
}

.table-header h3 {
  margin: 0;
}
</style>