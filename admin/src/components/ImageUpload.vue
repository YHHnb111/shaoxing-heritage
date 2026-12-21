<template>
  <el-upload
    class="image-upload"
    :action="uploadUrl"
    :headers="headers"
    :show-file-list="false"
    :before-upload="beforeUpload"
    :on-success="handleSuccess"
    accept="image/*"
  >
    <img v-if="modelValue" :src="modelValue" class="preview" />
    <el-icon v-else class="upload-icon"><Plus /></el-icon>
  </el-upload>
</template>

<script setup>
import { Plus } from '@element-plus/icons-vue'
import { ElMessage } from 'element-plus'
import { useUserStore } from '../stores/user'

const props = defineProps({
  modelValue: { type: String, default: '' }
})
const emit = defineEmits(['update:modelValue'])

const userStore = useUserStore()
const uploadUrl = '/api/common/upload'
const headers = { Authorization: `Bearer ${userStore.token}` }

function beforeUpload(file) {
  const isImage = file.type.startsWith('image/')
  const isLt5M = file.size / 1024 / 1024 < 5
  if (!isImage) {
    ElMessage.error('只能上传图片文件')
    return false
  }
  if (!isLt5M) {
    ElMessage.error('图片大小不能超过 5MB')
    return false
  }
  return true
}

function handleSuccess(res) {
  if (res.code === 200) {
    emit('update:modelValue', res.data)
  } else {
    ElMessage.error(res.message || '上传失败')
  }
}
</script>

<style scoped>
.image-upload :deep(.el-upload) {
  border: 1px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  width: 100px;
  height: 100px;
  display: flex;
  align-items: center;
  justify-content: center;
  overflow: hidden;
}
.image-upload :deep(.el-upload:hover) {
  border-color: #409eff;
}
.preview {
  width: 100px;
  height: 100px;
  object-fit: cover;
}
.upload-icon {
  font-size: 24px;
  color: #8c939d;
}
</style>
