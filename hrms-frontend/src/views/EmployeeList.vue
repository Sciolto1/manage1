<template>
  <div class="employee-container">
    <div class="search-bar">
      <el-input
        v-model="searchForm.name"
        placeholder="姓名"
        class="search-input"
        @input="handleSearch"
      />
      <el-select
        v-model="searchForm.deptId"
        placeholder="部门"
        class="search-select"
        @change="handleSearch"
      >
        <el-option label="全部" :value="0" />
        <el-option
          v-for="dept in departments"
          :key="dept.deptId"
          :label="dept.deptName"
          :value="dept.deptId"
        />
      </el-select>
      <el-button type="primary" @click="handleAdd">+ 添加员工</el-button>
    </div>

    <el-table :data="employees" border stripe>
      <el-table-column prop="empNo" label="员工编号" />
      <el-table-column prop="name" label="姓名" />
      <el-table-column prop="gender" label="性别">
        <template #default="scope">
          {{ scope.row.gender === 1 ? '男' : '女' }}
        </template>
      </el-table-column>
      <el-table-column prop="age" label="年龄" />
      <el-table-column prop="phone" label="电话" />
      <el-table-column prop="deptName" label="部门" />
      <el-table-column prop="position" label="职位" />
      <el-table-column prop="entryDate" label="入职日期" />
      <el-table-column prop="status" label="状态">
        <template #default="scope">
          <el-tag :type="scope.row.status === 1 ? 'success' : 'warning'">
            {{ scope.row.status === 1 ? '在职' : '离职' }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作">
        <template #default="scope">
          <el-button size="small" @click="handleEdit(scope.row)">编辑</el-button>
          <el-button
            size="small"
            type="danger"
            @click="handleDelete(scope.row)"
          >
            删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>

    <el-dialog
      :title="dialogTitle"
      :visible="dialogVisible"
      width="700px"
      @close="handleClose"
    >
      <el-form :model="form" label-width="100px">
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="员工编号" prop="empNo">
              <el-input v-model="form.empNo" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="身份证号" prop="idCard">
              <el-input v-model="form.idCard" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="姓名" prop="name">
              <el-input v-model="form.name" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="年龄" prop="age">
              <el-input v-model.number="form.age" type="number" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="性别" prop="gender">
              <el-radio-group v-model="form.gender">
                <el-radio :label="1">男</el-radio>
                <el-radio :label="2">女</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="出生日期" prop="birthDate">
              <el-date-picker v-model="form.birthDate" type="date" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="电话" prop="phone">
              <el-input v-model="form.phone" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="邮箱" prop="email">
              <el-input v-model="form.email" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-form-item label="地址" prop="address">
          <el-input v-model="form.address" type="textarea" :rows="2" />
        </el-form-item>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="部门" prop="deptId">
              <el-select v-model="form.deptId" placeholder="请选择部门">
                <el-option
                  v-for="dept in departments"
                  :key="dept.deptId"
                  :label="dept.deptName"
                  :value="dept.deptId"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="职位" prop="position">
              <el-input v-model="form.position" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="班组" prop="team">
              <el-input v-model="form.team" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="人员类别" prop="empType">
              <el-select v-model="form.empType">
                <el-option label="工人" value="工人" />
                <el-option label="干部" value="干部" />
                <el-option label="临时工" value="临时工" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="入职日期" prop="entryDate">
              <el-date-picker v-model="form.entryDate" type="date" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="参加工作时间" prop="workDate">
              <el-date-picker v-model="form.workDate" type="date" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="合同开始" prop="contractStart">
              <el-date-picker v-model="form.contractStart" type="date" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="合同结束" prop="contractEnd">
              <el-date-picker v-model="form.contractEnd" type="date" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="学历" prop="education">
              <el-input v-model="form.education" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="专业" prop="major">
              <el-input v-model="form.major" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="毕业学校" prop="school">
              <el-input v-model="form.school" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="职称" prop="title">
              <el-input v-model="form.title" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="基本工资" prop="baseSalary">
              <el-input v-model.number="form.baseSalary" type="number" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="政治面貌" prop="politicalStatus">
              <el-input v-model="form.politicalStatus" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="民族" prop="nation">
              <el-input v-model="form.nation" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="婚姻状况" prop="maritalStatus">
              <el-radio-group v-model="form.maritalStatus">
                <el-radio :label="0">未婚</el-radio>
                <el-radio :label="1">已婚</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <template #footer>
        <el-button @click="handleClose">取消</el-button>
        <el-button type="primary" @click="handleSubmit">确定</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import request from '../utils/request'

const employees = ref([])
const departments = ref([])
const searchForm = reactive({
  name: '',
  deptId: 0
})

const dialogVisible = ref(false)
const dialogTitle = ref('添加员工')
const isEdit = ref(false)
const form = reactive({
  empId: null,
  empNo: '',
  idCard: '',
  name: '',
  age: null,
  gender: 1,
  birthDate: '',
  phone: '',
  email: '',
  address: '',
  deptId: null,
  position: '',
  team: '',
  empType: '工人',
  entryDate: '',
  workDate: '',
  contractStart: '',
  contractEnd: '',
  education: '',
  major: '',
  school: '',
  title: '',
  baseSalary: null,
  politicalStatus: '',
  nation: '',
  maritalStatus: 0
})

const loadEmployees = () => {
  request.get('/employees').then(res => {
    if (res.code === 200) {
      employees.value = res.data.map(e => ({
        ...e,
        deptName: departments.value.find(d => d.deptId === e.deptId)?.deptName || ''
      }))
    }
  })
}

const loadDepartments = () => {
  request.get('/employees/departments').then(res => {
    if (res.code === 200) {
      departments.value = res.data
    }
  })
}

const handleSearch = () => {
  const params = {
    name: searchForm.name || undefined,
    deptId: searchForm.deptId > 0 ? searchForm.deptId : undefined
  }
  request.get('/employees/search', { params }).then(res => {
    if (res.code === 200) {
      employees.value = res.data.map(e => ({
        ...e,
        deptName: departments.value.find(d => d.deptId === e.deptId)?.deptName || ''
      }))
    }
  })
}

const handleAdd = () => {
  dialogTitle.value = '添加员工'
  isEdit.value = false
  Object.keys(form).forEach(key => {
    form[key] = key === 'gender' ? 1 : (key === 'empType' ? '工人' : (key === 'maritalStatus' ? 0 : null))
  })
  dialogVisible.value = true
}

const handleEdit = (row) => {
  dialogTitle.value = '编辑员工'
  isEdit.value = true
  Object.keys(form).forEach(key => {
    form[key] = row[key]
  })
  dialogVisible.value = true
}

const handleDelete = (row) => {
  if (confirm(`确定要删除员工 ${row.name} 吗？`)) {
    request.delete(`/employees/${row.empId}`).then(res => {
      if (res.code === 200) {
        ElMessage.success('删除成功')
        loadEmployees()
      } else {
        ElMessage.error(res.message)
      }
    })
  }
}

const handleClose = () => {
  dialogVisible.value = false
}

const handleSubmit = () => {
  const data = { ...form }
  delete data.empId
  
  if (isEdit.value) {
    request.put(`/employees/${form.empId}`, data).then(res => {
      if (res.code === 200) {
        ElMessage.success('更新成功')
        dialogVisible.value = false
        loadEmployees()
      } else {
        ElMessage.error(res.message)
      }
    })
  } else {
    request.post('/employees', data).then(res => {
      if (res.code === 200) {
        ElMessage.success('添加成功')
        dialogVisible.value = false
        loadEmployees()
      } else {
        ElMessage.error(res.message)
      }
    })
  }
}

onMounted(() => {
  loadDepartments()
  setTimeout(() => {
    loadEmployees()
  }, 500)
})
</script>

<style scoped>
.employee-container {
  padding: 20px;
}

.search-bar {
  display: flex;
  gap: 12px;
  margin-bottom: 20px;
  align-items: center;
}

.search-input {
  width: 200px;
}

.search-select {
  width: 180px;
}
</style>