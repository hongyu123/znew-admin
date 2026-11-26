<template>
  <!-- 数据字典多选框：:dict-key 传字典类型，v-model 绑定数组 -->
  <el-checkbox-group v-model="innerValue" :disabled="disabled" :min="min" :max="max" @change="handleChange">
    <el-checkbox v-for="item in options" :key="item.value" :value="item.value" :disabled="disabled || item.disabled">
      {{ item.label }}
    </el-checkbox>
  </el-checkbox-group>
</template>

<script setup lang="js" name="DictCheckbox">
import { ref, onMounted, computed } from "vue";
import { dict } from "@/api/modules/common";

const props = defineProps({
  /** 绑定值（数组） */
  modelValue: { type: Array, default: () => [] },
  /** 字典类型（对应 sys_dictionary.dict_key） */
  dictKey: { type: String, required: true },
  /** 是否禁用 */
  disabled: { type: Boolean, default: false },
  /** 可勾选的最少数量 */
  min: { type: Number, default: undefined },
  /** 可勾选的最多数量 */
  max: { type: Number, default: undefined }
});

const emit = defineEmits(["update:modelValue", "change"]);

// 统一绑定值类型为数组，兼容外部传入单值的情况
const innerValue = computed({
  get() {
    return props.modelValue;
  },
  set(value) {
    emit("update:modelValue", value);
  }
});

const handleChange = value => {
  emit("change", value);
};

const options = ref([]);
onMounted(() => {
  dict(props.dictKey).then(res => {
    options.value = res.data;
  });
});
</script>
