<template>
    <div id="loadLabel">
        <div id="loadLabelImage">
            <video width="400px" height="400px" ref="videoPlayer" autoplay>
                <source src="../assets/video/BiscuIT.mp4">
            </video>
        </div>
    </div>
</template>

<script>
    export default{
        name:"loadLabel",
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
        margin: 0px auto;
    }
    #loadLabelTitle{
        width: 300px;
        height: 100px;
        margin: 0px auto;
        text-align: center;
    }

</style>