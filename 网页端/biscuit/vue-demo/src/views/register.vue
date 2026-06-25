<template>
      <registerInput />
  </template>
  
  <script>
  import registerInput from '../registerComponents/registerInput.vue';
  export default {
    name: 'register',
    components:{
      registerInput,
    }
  }
  </script>
  
  <style>
      #mainPartRegister{
        width: 1200px;
        margin: 50px auto;
        background-color: red;
        height: 800px;
      }
  </style>
  