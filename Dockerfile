# --- 第一阶段：前端 React 资源构建 ---
FROM node:16-slim AS frontend-builder
WORKDIR /app

# 拷贝前端依赖配置文件及 Babel、Webpack 配置
COPY package*.json ./
COPY .babelrc ./
COPY webpack.config.js ./

# 安装前端依赖（使用 npm ci 确保干净一致的依赖安装）
RUN npm ci --quiet

# 拷贝前端 React 源码目录
COPY boilerplate/frontend/src ./boilerplate/frontend/src

# 执行打包，生成前端静态 main.js
RUN npm run build


# --- 第二阶段：后端 Django 运行环境 ---
FROM python:3.10-slim AS final

# 设置环境变量，确保 Python 输出直接打印到终端，且不生成 .pyc 缓存文件
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1

WORKDIR /app

# 安装必要的系统底层依赖（加上 libpq-dev 解决 psycopg2 编译时因 pg_config 缺失导致报错的问题）
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    python3-dev \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# 拷贝整个项目目录（包含隐藏的 .git 文件夹，以满足 AI Agent 测试环境对 Git 历史的依赖）
COPY . .

# 从前端构建阶段拷贝已经打包完毕的 main.js，覆盖到 Django 的静态资源目录中
COPY --from=frontend-builder /app/boilerplate/frontend/static/frontend/main.js ./boilerplate/frontend/static/frontend/main.js

# 安装 Python 包管理工具 pipenv，并在全局系统环境中安装 Pipfile 内的所有应用级依赖
# 使用 --skip-lock 避免由于 python_version = 3.7 与 3.10 的不匹配导致部署中断
RUN pip install --no-cache-dir pipenv && \
    pipenv install --system --skip-lock

# 暴露后端服务端口 8000
EXPOSE 8000

# 默认启动命令：运行重命名后的主入口 doc_manager.py，并将服务绑定到 0.0.0.0 供外部访问
CMD ["python", "boilerplate/doc_manager.py", "runserver", "0.0.0.0:8000"]
