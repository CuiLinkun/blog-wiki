# Blog Wiki

一个前后端分离的个人博客系统，后端使用 Spring Boot + Spring Security + JWT + MyBatis-Plus + MySQL + MinIO，前端使用 Vue 3 + Vite + Element Plus。

## 项目结构

```text
weblog-linkuncui-source
├── weblog-springboot   # Java 后端，多模块 Maven 工程
├── weblog-vue3         # Vue 3 前端工程
└── database            # 本地初始化 SQL
```

后端模块：

```text
weblog-springboot
├── weblog-web            # Spring Boot 启动入口、前台接口
├── weblog-module-admin   # 后台管理接口
├── weblog-module-common  # 通用实体、Mapper、响应、异常、配置
└── weblog-module-jwt     # 登录认证、JWT 生成和校验
```

## 本地运行

1. 导入数据库脚本：

```bash
mysql -uroot -p123456 < database/init.sql
```

2. 启动 MinIO：

```bash
minio server E:\CodexData\User\Temp\blog-wiki-minio-data --address :9100 --console-address :9101
```

MinIO 本地配置：

```text
endpoint: http://127.0.0.1:9100
accessKey: linkuncui
secretKey: linkuncui
bucketName: weblog
```

3. 构建并启动后端：

```bash
cd weblog-springboot
mvn -DskipTests package
java -jar weblog-web/target/weblog-web-0.0.1-SNAPSHOT.jar --server.port=8081
```

4. 启动前端：

```bash
cd weblog-vue3
npm install
npm run dev
```

默认访问地址：

```text
前端: http://127.0.0.1:5173
后端: http://127.0.0.1:8081
```

默认后台账号：

```text
username: admin
password: 111
```

## 已验证功能

- 前台博客设置、文章列表、文章详情、分类、标签、归档
- 后台登录和用户信息
- 后台文章发布、详情、更新、删除
- 后台分类和标签新增、查询、删除
- 后台仪表盘统计接口
- MinIO 文件上传和公开访问

