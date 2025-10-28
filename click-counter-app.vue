<template>
  <div class="container">
    <h1>Click Counter App</h1>
    <div class="counter-display">
      <p>Button clicked: <strong>{{ count }}</strong> times</p>
    </div>
    <button @click="incrementCount" class="counter-button">
      Click Me!
    </button>
  </div>
</template>

<script>
export default {
  name: 'ClickCounterApp',
  data() {
    return {
      count: 0
    }
  },
  methods: {
    incrementCount() {
      this.count++
    }
  }
}
</script>

<style scoped>
.container {
  text-align: center;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.counter-display {
  margin: 20px 0;
  font-size: 1.2em;
}

.counter-button {
  background-color: #42b983;
  color: white;
  border: none;
  padding: 10px 20px;
  font-size: 1em;
  border-radius: 4px;
  cursor: pointer;
  transition: background-color 0.3s;
}

.counter-button:hover {
  background-color: #359c6d;
}
</style>