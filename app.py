from flask import Flask

# 1. 建立一個 Flask 應用程式實例
app = Flask(__name__)

# 2. 定義「路由」(Route)
# 告訴 Flask：當有人瀏覽網站的「首頁」(/) 時，要執行下面的函式。
@app.route('/')
def hello_world():
    # 3. 這是要顯示在瀏覽器上的內容 (可以是 HTML)
    return """
    <h1>Hello, World!</h1>
    <p>This is my personal introduction website.</p>
    <p>I am learning Python, Git, and Docker!</p>
    """

# (可選) 增加一個 /about 頁面
@app.route('/about')
def about_page():
    return "<h2>About Me</h2><p>This is the about page.</p>"

# 4. (重要) 確保在直接執行此檔案時才啟動伺服器
if __name__ == '__main__':
    # 啟動開發伺服器，並開啟「除錯模式」(debug=True)
    # 除錯模式會在你修改程式碼並儲存後，自動重啟伺服器
    app.run(debug=True)