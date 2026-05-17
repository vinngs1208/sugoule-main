# 项目实现数据库管理和前端显示

文件里venv已包含需要安装的site-packages

设置数据库
项目依靠MySQL作为其数据库。在运行应用程序之前，设置MySQL数据库并配置项目:

使用MySQL客户端，为项目创建一个新数据库:

CREATE DATABASE store; b. Configuring Database Connection

在项目目录下，打开“app.py”和“config.py”，用你的MySQL数据库凭证更新这些变量:

DB_HOST = 'localhost'
DB_USER = 'your_mysql_username'
DB_PASSWORD = 'your_mysql_password'
DB_NAME = 'store'

运行应用程序
现在可以使用配置好的数据库运行“store”应用程序。在终端中，执行:

python app.py

(base) vngs1999@Vincents-MacBook-Air web_dynamic % python app.py
 * Serving Flask app 'app'
 * Debug mode: on
WARNING: This is a development server. Do not use it in a production deployment. Use a production WSGI server instead.
 * Running on http://127.0.0.1:5000
Press CTRL+C to quit
 * Restarting with watchdog (fsevents)
 * Debugger is active!
 * Debugger PIN: 673-762-785
 
这就启动了Flask开发服务器，你会看到:

*运行在http://127.0.0.1:5000/  (按CTRL+C退出)

打开你的网页浏览器，访问http://127.0.0.1:5000/，你会发现“速购乐”的主页。
