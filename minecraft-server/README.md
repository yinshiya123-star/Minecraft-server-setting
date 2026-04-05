# 🎮 我的世界服务器 - 搭建教程

> 10人纯生存 | 语音聊天 | 网页地图
> 支持 Windows / macOS / Linux

---

## 📋 你需要准备的东西

- [ ] **电脑**（Windows / macOS / Linux 都可以）
- [ ] **域名**（可选，让朋友更容易连接）
- [ ] **SakuraFrp 账号**（免费内网穿透，访问 https://www.sakurafrp.com）
- [ ] **4GB+ 内存**（建议8GB流畅运行）
- [ ] **Minecraft Java 版 1.20.1**

---

## 🪟 第一步：安装 Docker

### Windows 用户

#### 1. 启用 WSL 2

按 `Win + X`，选择 **Windows PowerShell (管理员)**，运行：

```powershell
wsl --install
```

> 如果提示"已经安装过"，跳过此步。重启电脑。

#### 2. 安装 Docker Desktop

1. 打开 https://www.docker.com/products/docker-desktop/
2. 点击 **Download for Windows**
3. 运行安装包，全程点 **Next**
4. 安装完成后**重启电脑**

#### 3. 验证安装

重启后，按 `Win + R`，输入 `cmd`，回车，然后输入：

```cmd
docker --version
```

看到类似 `Docker version 24.x.x` 就成功了 ✅

---

### 🍎 macOS 用户

#### 1. 安装 Docker Desktop

1. 打开 https://www.docker.com/products/docker-desktop/
2. 点击 **Download for Mac**
3. 打开下载的 `.dmg` 文件
4. 把 Docker 图标拖到 Applications 文件夹
5. 从 Launchpad 启动 Docker

#### 2. 验证安装

打开终端（Terminal），输入：

```bash
docker --version
```

看到类似 `Docker version 24.x.x` 就成功了 ✅

> 💡 macOS 上 Docker 需要 Rosetta 2（Apple Silicon 会自动提示安装）

---

### 🐧 Linux 用户（Ubuntu / Debian / Fedora / Arch 等）

#### Ubuntu / Debian

```bash
# 一键安装
curl -fsSL https://get.docker.com | sh

# 设置开机自启
sudo systemctl enable docker

# 验证安装
docker --version
```

#### Fedora

```bash
sudo dnf install docker
sudo systemctl start docker
sudo systemctl enable docker
docker --version
```

#### Arch

```bash
sudo pacman -S docker
sudo systemctl start docker
sudo systemctl enable docker
docker --version
```

---

## 📁 第二步：下载服务器文件

### 方法一：Git 克隆（推荐）

如果你要放到 GitHub，先在 GitHub 创建仓库，然后克隆：

```bash
git clone https://github.com/你的用户名/minecraft-server.git
cd minecraft-server
```

### 方法二：直接下载 ZIP

1. 从 GitHub 下载 ZIP 包
2. 解压到你想放的位置，比如：
   - Windows: `D:\minecraft-server`
   - Mac: `~/minecraft-server`
   - Linux: `~/minecraft-server`

---

## 🔧 第三步：配置 SakuraFrp 穿透

> 如果你只是本地测试，可以跳过这一步。
> 如果想让外网朋友也能连，必须配置穿透。

### 1. 登录 SakuraFrp

打开 https://www.sakurafrp.com 注册账号（可以用 GitHub 登录）

### 2. 创建隧道

登录后进入 **隧道管理** → **创建隧道**，添加以下3条：

| 隧道名称 | 类型 | 本地端口 | 备注 |
|---------|------|---------|------|
| Minecraft | TCP | 25565 | 主服务器端口 |
| BlueMap | TCP | 8100 | 网页地图端口 |
| 语音聊天 | UDP | 25566 | 语音MOD端口 |

创建后会得到分配的**远程端口**，记下来。

### 3. 填写 frpc.ini

用记事本打开 `frp/frpc.ini.example`，修改：

```ini
[common]
server_addr = frp-sea.com
server_port = 31017
token = 填你的TOKEN（隧道页面能看到）

[minecraft-tcp]
remote_port = 填Minecraft的远程端口

[bluemap-http]
remote_port = 填BlueMap的远程端口

[voicechat-udp]
remote_port = 填语音聊天的远程端口
```

保存为 **`frpc.ini`**（注意不是 `.example`！Windows 上改名，Mac/Linux 用命令 `mv frp/frpc.ini.example frp/frpc.ini`）

---

## ▶️ 第四步：启动服务器

### Windows 用户

双击运行 **`start.bat`** 即可！

或者手动打开命令提示符：
```cmd
cd /d D:\minecraft-server
start.bat
```

### Mac / Linux 用户

打开终端，进入目录并运行：

```bash
# Mac
cd ~/minecraft-server
chmod +x start_mac.sh
./start_mac.sh

# Linux
cd ~/minecraft-server
chmod +x start_linux.sh
./start_linux.sh
```

---

## ⏳ 第五步：等待启动完成

### 首次启动需要等待 5-15 分钟

因为要下载 Minecraft 服务端（约 500MB），耐心等待！

### 查看运行状态

```bash
docker compose ps
```

看到 `healthy` 就说明成功了 ✅

### 查看日志（可选）

```bash
docker compose logs -f
```

按 `Ctrl + C` 退出日志查看

---

## 🎮 第六步：进入游戏！

### 连接地址

1. 打开 Minecraft Java 版 **1.20.1**
2. 点击 **多人游戏** → **添加服务器**
3. 服务器地址填你的 SakuraFrp 地址，格式如：
   ```
   frp-sea.com:你的远程端口
   ```
   或者你的域名（如 `mc.yourdomain.com`）

### 语音聊天怎么用？

1. 进入游戏后按 **`V`** 键打开设置
2. 第一次会弹出权限申请，点**允许**
3. 默认是"近距离语音"（靠近才能听到）
4. 说话就能传了！🔊

### 查看网页地图

打开浏览器，访问：
```
http://localhost:8100
```
（在本机访问）

或
```
http://你的域名:8100
```
（外网访问，域名要提前配好DNS）

---

## ❓ 常见问题

### 进游戏显示"无法连接"？

1. 检查 Docker 是否在运行
   - Windows：任务栏右下角有鲸鱼图标 🐳
   - Mac：菜单栏有 Docker 图标
   - Linux：`sudo systemctl status docker`
2. 检查 SakuraFrp 隧道是否在线
3. 检查防火墙是否阻止了端口（25565, 8100, 25566）

### 朋友连不上？

让朋友检查：
- Minecraft 版本是否是 **1.20.1**（必须是这个版本）
- 网络能否访问你的穿透地址（让朋友在浏览器试试能不能打开）

### 内存不够？卡顿？

编辑 `docker-compose.yml`，找到：
```yaml
MEMORY: 3G
```
改成 `2G` 或 `1.5G`（但别小于 1G，会炸服）

### 地图不显示？

首次需要渲染地图，等待 **5-10 分钟** 后再刷新网页

### Docker 太占内存？

- Windows：打开 Docker Desktop → Settings → Resources → 限制内存
- Mac：Docker 图标 → Preferences → Resources → 限制内存
- Linux：编辑 `~/.docker/daemon.json`

---

## 🔧 进阶命令

```bash
# 查看在线玩家
docker compose logs minecraft | grep "Player"

# 给管理员权限（进游戏后按 T 输入）
/op 你的游戏名

# 开启白名单
/whitelist on
/whitelist add 玩家名

# 备份世界
docker compose exec minecraft tar -czf /tmp/world-backup.tar.gz /data/world
docker cp 容器ID:/tmp/world-backup.tar.gz .

# 重启服务器
docker compose restart

# 完全停止
docker compose down
```

---

## 📂 目录结构说明

```
minecraft-server/
├── docker-compose.yml     # 容器配置（一般不改）
├── server.properties      # 服务器设置（人数、难度等）
│
├── start.bat              # 🪟 Windows 启动脚本（双击运行）
├── start_mac.sh           # 🍎 macOS 启动脚本
├── start_linux.sh         # 🐧 Linux 启动脚本
│
├── config/                # MOD 配置文件
│   ├── bluemap.conf       # 网页地图配置
│   └── voicechat.json     # 语音MOD配置
│
├── frp/                   # SakuraFrp 穿透配置
│   └── frpc.ini.example   # 模板，复制为 frpc.ini 后填写
│
├── world-data/            # 世界数据（运行后自动生成，不上传GitHub）
│
└── README.md              # 本文件
```

---

## 🌐 上传到 GitHub

### 1. 在 GitHub 创建新仓库

1. 打开 https://github.com/new
2. 仓库名称填 `minecraft-server`
3. 选择 **Private**（私有）或 **Public**（公开）
4. 点击 **Create repository**

### 2. 推送代码

在终端运行（改成你的用户名）：

```bash
cd ~/minecraft-server
git remote add origin https://github.com/你的用户名/minecraft-server.git
git branch -M main
git push -u origin main
```

> 注意：`world-data/` 不会上传（已加入 .gitignore），每次全新部署需要重新生成世界。

---

## 📞 需要帮忙？

发消息告诉Openclaw：
- 你是哪个系统？（Windows / Mac / Linux）
- 哪一步出错了？
- 错误信息是什么？（截图或复制都行）

---

## 📝 服务器信息

| 项目 | 内容 |
|-----|------|
| Minecraft 版本 | 1.20.1 |
| 游戏模式 | 生存（Survival） |
| 人数上限 | 10人 |
| 难度 | 普通（Normal） |
| 语音MOD | Simple Voice Chat（按 V 键设置） |
| 地图MOD | BlueMap（网页查看） |
| 性能MOD | Lithium + Phosphor |
| 服务端 | Paper (Docker) |
## 🦞 Openclaw
这里附上openclaw提示词：帮我配置https://github.com/yinshiya123-star/Minecraft-server-setting


