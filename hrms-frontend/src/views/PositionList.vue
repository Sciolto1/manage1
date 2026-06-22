<template>
  <div class="position-container">
    <div class="search-bar">
      <el-input v-model="searchForm.name" placeholder="职位名称" class="search-input" />
      <el-button type="primary" @click="search">搜索</el-button>
      <el-button @click="reset">重置</el-button>
    </div>

    <div class="table-header">
      <h3>职位列表</h3>
      <el-button type="primary" @click="openAddModal">+ 新增职位</el-button>
    </div>

    <el-table :data="tableData" border>
      <el-table-column prop="positionId" label="ID" width="60" />
      <el-table-column prop="positionName" label="职位名称" width="150" />
      <el-table-column prop="description" label="描述" width="200" />
      <el-table-column prop="level" label="级别" width="100" />
      <el-table-column prop="status" label="状态" width="80">
        <template #default="scope">{{ scope.row.status === 1 ? '启用' : '禁用' }}</template>
      </el-table-column>
      <el-table-column label="操作" width="150">
        <template #default="scope">
          <el-button type="text" @click="openEditModal(scope.row)">编辑</el-button>
          <el-button type="text" @click="handleDelete(scope.row.positionId)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-dialog :title="isEdit ? '编辑职位' : '新增职位'" :visible.sync="modalVisible" width="400px">
      <el-form :model="form" label-width="100px">
        <el-form-item label="职位名称" prop="positionName">
          <el-input v-model="form.positionName" />
        </el-form-item>
        <el-form-item label="描述" prop="description">
          <el-input v-model="form.description" type="textarea" />
        </el-form-item>
        <el-form-item label="级别" prop="level">
          <el-select v-model="form.level">
            <el-option label="初级" value="初级" />
            <el-option label="中级" value="中级" />
            <el-option label="高级" value="高级" />
            <el-option label="主管" value="主管" />
            <el-option label="经理" value="经理" />
          </el-select>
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
  positionId: null,
  positionName: '',
  description: '',
  level: '初级'
})

const initForm = () => {
  form.positionId = null
  form.positionName = ''
  form.description = ''
  form.level = '初级'
}

const loadData = () => {
  request.get('/positions').then(res => {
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
  form.positionId = row.positionId
  form.positionName = row.positionName
  form.description = row.description
  form.level = row.level
  modalVisible.value = true
}

const save = () => {
  if (!form.positionName) {
    ElMessage.error('请填写职位名称')
    return
  }
  
  if (isEdit.value) {
    request.put(`/positions/${form.positionId}`, form).then(res => {
      if (res.code === 200) {
        ElMessage.success('修改成功')
        modalVisible.value = false
        loadData()
      } else {
        ElMessage.error(res.message)
      }
    })
  } else {
    request.post('/positions', form).then(res => {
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
  if (confirm('确定要删除该职位吗？')) {
    request.delete(`/positions/${id}`).then(res => {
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
.position-container {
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