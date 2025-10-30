<template>
  <div class="container">
    <h2>自定义聚焦指令演示</h2>
    <p>页面加载后，下面的第一个输入框会自动获得焦点。</p>
    
    <div class="form-group">
      <label>自动聚焦输入框:</label>
      <input v-focus type="text" placeholder="我自动获得焦点" class="form-control" />
    </div>
    
    <div class="form-group">
      <label>普通输入框:</label>
      <input type="text" placeholder="我不会自动获得焦点" class="form-control" />
    </div>
    
    <div class="form-group">
      <label>条件聚焦输入框:</label>
      <input v-focus-on-demand="focusSecondInput" type="text" placeholder="根据条件获得焦点" class="form-control" />
    </div>
    
    <button @click="triggerFocus" class="btn">触发第二个输入框聚焦</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  data() {
    return {
      focusSecondInput: false
    }
  },
  directives: {
    // 基础聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 条件聚焦指令
    focusOnDemand: {
      mounted(el, binding) {
        if (binding.value) {
          el.focus();
        }
      },
      updated(el, binding) {
        if (binding.value) {
          el.focus();
        } else {
          el.blur();
        }
      }
    }
  },
  methods: {
    triggerFocus() {
      this.focusSecondInput = true;
      setTimeout(() => {
        this.focusSecondInput = false;
      }, 2000); // 2秒后取消聚焦状态
    }
  }
}
</script>

<style scoped>
.container {
  padding: 20px;
  max-width: 500px;
  margin: 0 auto;
  font-family: Arial, sans-serif;
}

.form-group {
  margin-bottom: 15px;
}

label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.form-control {
  width: 100%;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 14px;
}

.btn {
  background-color: #007bff;
  color: white;
  padding: 10px 20px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

.btn:hover {
  background-color: #0056b3;
}
</style>