# 1. 基礎映像檔：
# 我們從一個已經安裝好 Python 3.11 的乾淨 Linux 系統開始
FROM python:3.11-slim

# 2. 設定工作目錄：
# 在「容器內」建立一個叫 /app 的資料夾，並進入它
WORKDIR /app

# 3. 安裝 uv：
# 在這個乾淨的系統中，我們先用 Python 內建的 pip 來安裝 uv
RUN pip install uv

# 4. 複製相依性檔案：
# (這是個優化步驟) 先只複製 requirements.txt 
COPY requirements.txt .

# 5. 安裝套件：
# 使用 uv 來安裝所有在 requirements.txt 中定義的套件
RUN uv pip install -r requirements.txt --system
# 6. 複製應用程式程式碼：
# 把你電腦上的 app.py 複製到容器內的 /app 資料夾中
COPY app.py .

# 7. 設定環境變數：
# 告訴 Flask 我們的應用程式檔案是 app.py
ENV FLASK_APP=app.py

# 8. 暴露通訊埠 (Port)：
# 告訴 Docker，這個容器會監聽 5000 埠
EXPOSE 5000

# 9. 啟動指令：
# 當容器啟動時，執行這個指令。
# (使用 0.0.0.0 來監聽所有來自外部的連線，而不只是 127.0.0.1)
CMD ["flask", "run", "--host=0.0.0.0"]