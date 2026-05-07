# Zachary 的文档管理系统

一个极简、私有化的文档与任务管理系统，采用 Django 后端与 React 前端技术栈构建。

## 运行命令

### 1. 后端服务启动

在激活虚拟环境（如 pipenv）后，进入子目录并运行 Django 本地服务器：

```bash
cd boilerplate
python doc_manager.py runserver
```

### 2. 前端服务构建

在根目录下运行 npm 脚本进行前端资源的打包：

```bash
# 安装依赖
npm install

# 监视并打包前端代码 (开发模式)
npm run dev

# 生产环境打包
npm run build
```

访问本地地址：[http://localhost:8000](http://localhost:8000)
