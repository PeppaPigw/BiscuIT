<template>
    <div class="star-button" @click="handleClick">
      <svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg" class="star-icon">
        <polygon points="50,15 61,58 98,35 39,36 50,90 11,36" fill="currentColor" />
      </svg>
    </div>
  </template>
  
  <script>
  export default {
    name: 'StarButton',
    methods: {
      handleClick() {
        alert('Star button clicked!');
      }
    }
  }
  </script>
  
  <style scoped>
  .star-button {
    display: inline-block;
    cursor: pointer;
    width: 50px;
    height: 50px;
    background-color: #42b983; /* 你可以根据需要更改颜色 */
    color: white; /* SVG填充颜色 */
    border-radius: 50%; /* 圆形边框，用于更好地显示五角星 */
    transition: transform 0.2s, background-color 0.2s;
  }
  
  .star-button:hover {
    background-color: #36966f; /* 鼠标悬停时的颜色变化 */
    transform: scale(1.1); /* 鼠标悬停时的放大效果 */
  }
  
  .star-icon {
    width: 100%;
    height: 100%;
  }
  </style>