<template>
  <div class="employee-container">
    <div class="search-bar">
      <el-input v-model="searchForm.name" placeholder="姓名" class="search-input" />
      <el-input v-model="searchForm.employeeNo" placeholder="工号" class="search-input" />
      <el-select v-model="searchForm.departmentId" placeholder="部门" class="search-input">
        <el-option label="全部" :value="null" />
        <el-option v-for="dept in departments" :key="dept.departmentId" :label="dept.departmentName" :value="dept.departmentId" />
      </el-select>
      <el-select v-model="searchForm.positionId" placeholder="职位" class="search-input">
        <el-option label="全部" :value="null" />
        <el-option v-for="pos in positions" :key="pos.positionId" :label="pos.positionName" :value="pos.positionId" />
      </el-select>
      <el-button type="primary" @click="search">搜索</el-button>
      <el-button @click="reset">重置</el-button>
    </div>

    <div class="table-header">
      <h3>人员列表</h3>
      <el-button type="primary" @click="openAddModal">+ 新增人员</el-button>
    </div>

    <el-table :data="tableData" border>
      <el-table-column prop="employeeId" label="ID" width="60" />
      <el-table-column prop="employeeNo" label="工号" width="100" />
      <el-table-column prop="name" label="姓名" width="100" />
      <el-table-column prop="gender" label="性别" width="80">
        <template #default="scope">{{ scope.row.gender === '男' ? '男' : '女' }}</template>
      </el-table-column>
      <el-table-column prop="departmentName" label="部门" width="150" />
      <el-table-column prop="positionName" label="职位" width="120" />
      <el-table-column prop="phone" label="电话" width="120" />
      <el-table-column prop="email" label="邮箱" width="150" />
      <el-table-column prop="workStatus" label="状态" width="100" />
      <el-table-column label="操作" width="150">
        <template #default="scope">
          <el-button type="text" @click="openEditModal(scope.row)">编辑</el-button>
          <el-button type="text" @click="handleDelete(scope.row.employeeId)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-pagination
      @size-change="handleSizeChange"
      @current-change="handleCurrentChange"
      :current-page="page"
      :page-sizes="[10, 20, 50, 100]"
      :page-size="size"
      layout="total, sizes, prev, pager, next, jumper"
      :total="total"
    >
    </el-pagination>

    <el-dialog :title="isEdit ? '编辑人员' : '新增人员'" :visible.sync="modalVisible" width="600px">
      <el-form :model="form" label-width="120px">
        <el-form-item label="工号" prop="employeeNo">
          <el-input v-model="form.employeeNo" />
        </el-form-item>
        <el-form-item label="姓名" prop="name">
          <el-input v-model="form.name" />
        </el-form-item>
        <el-form-item label="性别" prop="gender">
          <el-select v-model="form.gender">
            <el-option label="男" value="男" />
            <el-option label="女" value="女" />
          </el-select>
        </el-form-item>
        <el-form-item label="出生日期" prop="birthDate">
          <el-date-picker v-model="form.birthDate" type="date" />
        </el-form-item>
        <el-form-item label="身份证号" prop="idCard">
          <el-input v-model="form.idCard" />
        </el-form-item>
        <el-form-item label="部门" prop="departmentId">
          <el-select v-model="form.departmentId">
            <el-option label="请选择部门" :value="null" />
            <el-option v-for="dept in departments" :key="dept.departmentId" :label="dept.departmentName" :value="dept.departmentId" />
          </el-select>
        </el-form-item>
        <el-form-item label="职位" prop="positionId">
          <el-select v-model="form.positionId">
            <el-option label="请选择职位" :value="null" />
            <el-option v-for="pos in positions" :key="pos.positionId" :label="pos.positionName" :value="pos.positionId" />
          </el-select>
        </el-form-item>
        <el-form-item label="联系电话" prop="phone">
          <el-input v-model="form.phone" />
        </el-form-item>
        <el-form-item label="邮箱" prop="email">
          <el-input v-model="form.email" />
        </el-form-item>
        <el-form-item label="学历" prop="education">
          <el-input v-model="form.education" />
        </el-form-item>
        <el-form-item label="专业" prop="major">
          <el-input v-model="form.major" />
        </el-form-item>
        <el-form-item label="入职日期" prop="hireDate">
          <el-date-picker v-model="form.hireDate" type="date" />
        </el-form-item>
        <el-form-item label="工作状态" prop="workStatus">
          <el-select v-model="form.workStatus">
            <el-option label="在职" value="在职" />
            <el-option label="离职" value="离职" />
            <el-option label="试用期" value="试用期" />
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
  name: '',
  employeeNo: '',
  departmentId: null,
  positionId: null
})

const tableData = ref([])
const departments = ref([])
const positions = ref([])
const page = ref(0)
const size = ref(10)
const total = ref(0)

const modalVisible = ref(false)
const isEdit = ref(false)
const form = reactive({
  employeeId: null,
  employeeNo: '',
  name: '',
  gender: '男',
  birthDate: null,
  idCard: '',
  phone: '',
  email: '',
  departmentId: null,
  positionId: null,
  education: '',
  major: '',
  hireDate: null,
  workStatus: '在职'
})

const initForm = () => {
  form.employeeId = null
  form.employeeNo = ''
  form.name = ''
  form.gender = '男'
  form.birthDate = null
  form.idCard = ''
  form.phone = ''
  form.email = ''
  form.departmentId = null
  form.positionId = null
  form.education = ''
  form.major = ''
  form.hireDate = null
  form.workStatus = '在职'
}

const loadData = () => {
  request.get('/employees', {
    params: {
      name: searchForm.name,
      employeeNo: searchForm.employeeNo,
      departmentId: searchForm.departmentId,
      positionId: searchForm.positionId,
      page: page.value,
      size: size.value
    }
  }).then(res => {
    tableData.value = res.data.content
    total.value = res.data.totalElements
  })
}

const loadDepartments = () => {
  request.get('/departments').then(res => {
    departments.value = res.data
  })
}

const loadPositions = () => {
  request.get('/positions').then(res => {
    positions.value = res.data
  })
}

const search = () => {
  page.value = 0
  loadData()
}

const reset = () => {
  searchForm.name = ''
  searchForm.employeeNo = ''
  searchForm.departmentId = null
  searchForm.positionId = null
  page.value = 0
  loadData()
}

const handleSizeChange = (val) => {
  size.value = val
  loadData()
}

const handleCurrentChange = (val) => {
  page.value = val
  loadData()
}

const openAddModal = () => {
  isEdit.value = false
  initForm()
  modalVisible.value = true
}

const openEditModal = (row) => {
  isEdit.value = true
  form.employeeId = row.employeeId
  form.employeeNo = row.employeeNo
  form.name = row.name
  form.gender = row.gender
  form.birthDate = row.birthDate
  form.idCard = row.idCard
  form.phone = row.phone
  form.email = row.email
  form.departmentId = row.departmentId
  form.positionId = row.positionId
  form.education = row.education
  form.major = row.major
  form.hireDate = row.hireDate
  form.workStatus = row.workStatus
  modalVisible.value = true
}

const save = () => {
  if (!form.employeeNo || !form.name) {
    ElMessage.error('请填写必填项')
    return
  }
  
  if (isEdit.value) {
    request.put(`/employees/${form.employeeId}`, form).then(res => {
      if (res.code === 200) {
        ElMessage.success('修改成功')
        modalVisible.value = false
        loadData()
      } else {
        ElMessage.error(res.message)
      }
    })
  } else {
    request.post('/employees', form).then(res => {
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
  if (confirm('确定要删除该人员吗？')) {
    request.delete(`/employees/${id}`).then(res => {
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
  loadDepartments()
  loadPositions()
})
</script>

<style scoped>
.employee-container {
  padding: 20px;
}

.search-bar {
  display: flex;
  gap: 10px;
  margin-bottom: 20px;
}

.search-input {
  width: 150px;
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