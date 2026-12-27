# Poker Game Source Code · 棋牌游戏源码技术仓库

**斗地主 / 百人牛牛 / 飞禽走兽 · Cocos2d-x Lua + Erlang/OTP + MySQL + Node.js 运营后台**

[简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [English](README.en.md)

[GitHub 仓库](https://github.com/niubideren111/poker-ddz-niuniu-fqzs) · [Releases](https://github.com/niubideren111/poker-ddz-niuniu-fqzs/releases)



---

## 01 / 这个仓库是什么

这是一个面向开发者阅读和二次开发的棋牌游戏源码仓库，重点不是只展示游戏画面，而是展示：

- 客户端怎么组织 Lua 场景和界面；
- 游戏服怎么管理房间、牌桌和机器人；
- 斗地主、百人牛牛、飞禽走兽三条玩法链路；
- MySQL 数据表、日志表和运营数据怎么衔接；
- Node.js 后台如何查询数据、管理提现和下发机器人配置；
- 服务端、客户端、数据库、后台如何组合部署。

仓库地址：

`https://github.com/niubideren111/poker-ddz-niuniu-fqzs`

## 02 / 适合什么人看

- 想学习 Cocos2d-x + Lua 棋牌客户端的开发者；
- 想研究 Erlang 游戏服务端、网关和 ETS 房间模型的开发者；
- 想做 MySQL 棋牌后台、数据统计和运营后台的开发者；
- 想研究斗地主、百人牛牛、飞禽走兽多人房间逻辑的开发者；
- 需要棋牌游戏源码进行二次开发、私有化部署或商业授权的团队。

## 03 / 技术架构

```text
Android Client (Cocos2d-x 3.12 + Lua)
        │  TCP / 自定义协议
        ▼
Erlang Gateway (7799)
        │
        ├── Center Node
        │
        └── Game Server (20001)
              ├── 斗地主牌桌 / 房间 / 机器人
              ├── 百人牛牛房间 / 庄家 / 结算
              ├── 飞禽走兽下注 / 开奖 / 结算
              ├── 玩家 / 房间 / 牌局状态
              └── MySQL: kuaiyin_server1
                         kuaiyin_server1_log
        │
        ▼
Node.js Admin Panel (39202)
        │  Apache /ky-admin/ reverse proxy
        ▼
浏览器运营后台

公网入口：FRP → 网关 / 游戏服 / 后台
```

## 04 / 目录结构

```text
client/                     Cocos2d-x 3.12 Lua 安卓客户端源码
server/                     Erlang/OTP 游戏服务端源码
  src/pp/                   协议处理
  src/mod/                  gen_server 模块
  src/lib/                    游戏逻辑
  src/dbagent/              数据库访问
  src/data/                 配置表
  include/                  record / 协议头
  config/                   节点配置
database/                   MySQL 主库和日志库
houtai/                     Node.js 运营后台和前端
docs/                       截图、技术说明、部署说明、SEO 文件
```

## 05 / 源码模块清单

### 客户端 Lua

| 模块 | 作用 |
|---|---|
| `LoginFront` | 登录首页、游客/手机号登录入口 |
| `SettingUI` | 手机号密码登录、修改密码、切换账号 |
| `HallUI` | 主大厅、游戏入口、公告、设置、充值、邮件、客服 |
| `DDZPlayUI` | 斗地主牌桌、手牌、出牌按钮、倒计时 |
| `DDZJieSuanUI` | 斗地主结算、继续/退出 |
| `BullUI` | 百人牛牛牌桌、下注和结算 |
| `AnimalsUI` | 飞禽走兽下注和开奖 |
| `RechargeUI` | 模拟充值界面 |
| `ModalDialog` | 通用确认弹窗 |

### 服务端 Erlang

| 模块 | 作用 |
|---|---|
| `main.erl` | 节点入口 |
| `pp/pp_player.erl` | 玩家协议、11019 模拟充值 |
| `pp/pp_mail.erl` | 19001 公告请求 |
| `lib/lib_poke_room.erl` | 斗地主房间、匹配、强退 |
| `lib/lib_table.erl` | 牌桌结算和牌局结束 |
| `lib/robot_runtime.erl` | 机器人运行时配置热读取 |
| `mod/mod_hundred_douniu_room.erl` | 百人牛牛房间和机器人 |
| `lib/fowlsbeasts_util.erl` | 飞禽走兽玩家与机器人 |
| `dbagent/db_agent_player.erl` | 玩家、账号、充值订单 |
| `dbagent/db_agent_bank.erl` | 银行和提现数据 |

### 数据库

- `kuaiyin_server1`
  - `player`
  - `account_auth`
  - `player_pay`
  - `sys_announce`
  - `ky_admin_users`
  - `ky_admin_audit`
  - `ky_robot_configs`
  - `ky_withdraw_orders`
- `kuaiyin_server1_log`
  - `log_login`
  - `log_poke_result`
  - `log_fowlsbeasts`
  - `log_coin`
  - `log_all_poke_online`
  - `log_all_hundred_online`
  - `log_all_fowlsbeasts_online`

### Node.js 后台

- `server.js`：原生 HTTP 服务、登录、接口、MySQL 查询；
- `public/index.html`：原生 HTML/CSS/JS 管理页面；
- 机器人配置写入 `runtime/robot_config.txt`；
- 提现管理写入 `ky_withdraw_orders`。

## 06 / 功能覆盖

| 领域 | 已覆盖内容 |
|---|---|
| 登录 | 游客、手机号密码、11 位手机号 |
| 斗地主 | 0.1 / 1 / 5 / 10 场、叫地主、出牌、托管、结算 |
| 百人牛牛 | 4 倍 / 10 倍场、上庄、下注、开牌、结算 |
| 飞禽走兽 | 下注、开奖、结算 |
| 充值 | 模拟器充值、订单记录 |
| 后台 | 用户、登录、充值、活跃、留存、利润、在线、牌局 |
| 机器人 | 开关、数量、金币范围、房间配置、热加载 |
| 公告 | 游戏内公告板和标题/正文 |
| 部署 | Erlang 节点、MySQL、Node 后台、Apache、FRP |

## 07 / 产品与系统截图

> 以下是本源码仓库的截图选取，重点展示系统页面和开发相关界面。

### 主大厅

![棋牌游戏源码 主大厅](docs/screenshots/01-system-lobby.png)

### 斗地主牌桌

![斗地主源码 牌桌](docs/screenshots/02-ddz-table.png)

### 斗地主结算

![斗地主源码 结算](docs/screenshots/03-ddz-result.png)

### 百人牛牛 4 倍场下注

![百人牛牛源码 下注](docs/screenshots/04-cattle-4x-bet.png)

### 百人牛牛牌桌

![百人牛牛源码 牌桌](docs/screenshots/05-cattle-4x-play.png)

### 飞禽走兽下注

![飞禽走兽源码 下注](docs/screenshots/06-fqzs-bet.png)

### 飞禽走兽开奖

![飞禽走兽源码 开奖](docs/screenshots/07-fqzs-result.png)

### 系统设置

![棋牌客户端 设置](docs/screenshots/08-settings.png)

### 充值界面

![棋牌客户端 充值](docs/screenshots/09-recharge.png)

### 银行

![棋牌客户端 银行](docs/screenshots/10-bank.png)

### 邮件

![棋牌客户端 邮件](docs/screenshots/11-mail.png)

### 客服

![棋牌客户端 客服](docs/screenshots/12-customer-service.png)

### 后台牌局查询

![棋牌后台 牌局查询](docs/screenshots/13-admin-rounds.png)

### 后台机器人配置

![棋牌后台 机器人配置](docs/screenshots/14-admin-robots.png)

### 后台提现管理

![棋牌后台 提现管理](docs/screenshots/15-admin-withdrawals.png)

Telegram：**@fox_lovemyself**

## 08 / 开发与部署环境

### 客户端

- Cocos2d-x 3.12
- Lua 5.1 / LuaJIT
- C++ / Android SDK 23 / NDK r10e
- JDK 8
- Python 2.7
- 构建：
  ```bash
  cocos compile -p android -s <client-dir> -m debug -j 4 --ap android-23
  ```

### 服务端

- Erlang/OTP 18.3
- MySQL 5.6+
- 网关 7799
- 游戏服 20001
- 节点：`kuaiyin_center` / `kuaiyin_gateway` / `game_server1`

### 运营后台

- Node.js 16+
- mysql2
- 原生 HTTP
- Apache 2.4 反向代理
- 后台端口 39202
- 入口 `/ky-admin/`

## 09 / 已验证内容

- 斗地主 0.1 / 1 / 5 / 10 场整局结算；
- 结算页面退出、返回大厅、座位释放；
- 百人牛牛 4 倍 / 10 倍场下注、结算；
- 飞禽走兽下注、开奖、结算；
- 手机号登录 `13123456789 / 123456`；
- 游客登录；
- 公告正文显示；
- 模拟器充值订单；
- 后台用户、登录、充值、在线、牌局、机器人页面；
- 机器人运行时配置热读取；
- 斗地主牌局中强退并释放座位。

## 10 / 联系



- 完整源码包；

- 服务器/后台部署；
- 机器人参数配置；
- 客户端界面调整；
- 技术支持。

 Telegram ：

**@fox_lovemyself**

## 11 / 免责声明

本项目用于学习、技术研究、演示与合规开发。

- 不提供真实货币支付、真实提现或赌博服务；
- 不得用于非法赌博、诈骗、洗钱或其他违法用途；
- 使用者需自行确认当地法律和第三方素材版权；
- 商业使用前请取得书面授权；
- 不承诺任何平台审核通过、上架或收益。

**请勿将本项目用于赌博或违法行为。**
