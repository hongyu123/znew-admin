<template>
  <!-- 数据字典下拉选择：:dict-key 传字典类型，v-model 绑定值，multiple 控制单选/多选 -->
  <el-select
    v-model="innerValue"
    :multiple="multiple"
    :multiple-limit="multipleLimit"
    :disabled="disabled"
    :clearable="clearable"
    :filterable="filterable"
    :collapse-tags="multiple && collapseTags"
    :placeholder="placeholder"
    @change="handleChange"
  >
    <el-option v-for="item in options" :key="item.value" :label="item.label" :value="item.value" />
  </el-select>
</template>

<script setup lang="js" name="DictSelect">
import { ref, onMounted, computed } from "vue";
import { dict } from "@/api/modules/common";

const props = defineProps({
  /** 绑定值，多选时为数组 */
  modelValue: { type: [String, Number, Array], default: undefined },
  /** 字典类型（对应 sys_dictionary.dict_key） */
  dictKey: { type: String, required: true },
  /** 是否为多选 */
  multiple: { type: Boolean, default: false },
  /** 多选时最多可选的项数，0 表示不限制 */
  multipleLimit: { type: Number, default: 0 },
  /** 是否可清空 */
  clearable: { type: Boolean, default: true },
  /** 是否可搜索 */
  filterable: { type: Boolean, default: true },
  /** 多选时是否折叠显示已选项 */
  collapseTags: { type: Boolean, default: false },
  /** 是否禁用 */
  disabled: { type: Boolean, default: false },
  /** 占位提示 */
  placeholder: { type: String, default: "请选择" }
});

const emit = defineEmits(["update:modelValue", "change"]);

// 统一单选/多选绑定值的类型：单选为空串，多选为数组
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
