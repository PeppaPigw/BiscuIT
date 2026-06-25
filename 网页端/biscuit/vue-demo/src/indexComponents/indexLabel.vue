<template>
    <div id="loadLabel">
        <div id="loadLabelImage"></div>
        <div id="loadLabelTitle">
            <h1>BiscuIT</h1>
        </div>
    </div>
</template>

<script>
    export default{
        name:"indexLabel",
    }
</script>

<style scoped>
    #loadLabel{
        padding-top: 0px;
        padding-left: 0px;
        width: 300px;
        height: 400px;
    }
    #loadLabelImage{
        width: 300px;
        height: 300px;
        background-image: url(../assets/label.png);
        background-color: red;
        margin: 0px auto;
    }
    #loadLabelTitle{
        width: 300px;
        height: 100px;
        margin: 0px auto;
        text-align: center;
    }

</style>