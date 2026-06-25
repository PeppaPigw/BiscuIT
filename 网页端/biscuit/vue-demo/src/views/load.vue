<template>
    <div id="mainPartLoad">
      <loadLabel />
      <loadInput />
    </div>
      
  </template>
  
  <script>
  import loadLabel from '../loadComponents/loadLabel.vue';
  import loadInput from '../loadComponents/loadInput.vue';
  export default {
    name: 'load',
    components:{
      loadLabel,
      loadInput
    }
  }
  </script>
  
  <style>
      body{
        background-color: #f5f7f9;
      }
      #mainPartLoad{
        width: 1200px;
        margin: 200px auto;
        background-color: #ffffff;
        border-radius: 25px;
        height: 400px;
  
      }
      #loadLabel{
        margin: 0px 100px;
        float: left;
      }
      #loadInput{
        margin-right: 0px;
        float: right;
        margin-right: 25px;
      }
  </style>
  