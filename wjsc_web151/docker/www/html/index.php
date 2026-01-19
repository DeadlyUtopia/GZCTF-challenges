<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
  <title>Web 151</title>
  <link rel="stylesheet" href="layui/css/layui.css">
  <script src="layui/layui.js"></script>
  <script src="js/jquery-3.2.1.min.js"></script>
</head>
<body id="top" >
<ul class="layui-nav" lay-filter="">
  <li class="layui-nav-item layui-this"><a href="index.php">文件上传</a></li>
</ul>

<div class="layui-container">  
  <div class="layui-row" style="height: 40px;"></div>
  <div class="layui-elem-quote">
      <p id="result">前台校验不可靠</p>
  </div>
  <div class="layui-row">
	    <div class="layui-col-md12">
	    	<button type="button" class="layui-btn" id="upload" lay-data="{url: 'upload.php', accept: 'images',exts:'png'}">
			  <i class="layui-icon">&#xe67c;</i>上传图片
			</button>
	    </div>
  </div>
</div>
  <div class="layui-row" style="height: 440px;"></div>

    
</div>
<script src="js/layui.js"></script>
<script>
layui.use('upload', function(){
  var upload = layui.upload;
   
  //执行实例
  var uploadInst = upload.render({
    elem: '#upload' //绑定元素
    ,url: '/upload/' //上传接口
    ,done: function(res){
    	if(res.code==0){
    		$("#result").html("文件上传成功，路径："+res.msg);
    	}else{
    		$("#result").html("文件上传失败，失败原因："+res.msg);
    	}
      
    }
    ,error: function(){
      $("#result").html("文件上传失败");
    }
  });
});
</script>
</body>
</html>
