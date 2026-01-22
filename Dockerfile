FROM python:3.9-alpine

# 0. 工作目录
WORKDIR /app

# 1. 先复制依赖清单并安装
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 2. 把代码复制进镜像
COPY main.py .

# 3. 运行
CMD ["python", "main.py"]