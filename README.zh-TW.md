# Poker Game Source Code · 棋牌遊戲原始碼技術倉庫

**鬥地主 / 百人牛牛 / 飛禽走獸 · Cocos2d-x Lua + Erlang/OTP + MySQL + Node.js 營運後台**

[简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [English](README.en.md)

[GitHub 倉庫](https://github.com/niubideren111/poker-ddz-niuniu-fqzs) · [Releases](https://github.com/niubideren111/poker-ddz-niuniu-fqzs/releases)



---

## 01 / 這個倉庫是什麼

這是一個面向開發者閱讀與二次開發的棋牌遊戲原始碼倉庫，重點不只是展示遊戲畫面，而是展示：

- 客戶端如何組織 Lua 場景、介面與遊戲流程；
- 遊戲伺服器如何管理房間、牌桌與機器人；
- 鬥地主、百人牛牛、飛禽走獸三條玩法鏈路；
- MySQL 資料表、日誌表與營運資料如何銜接；
- Node.js 後台如何查詢資料、管理提現與下發機器人設定；
- 客戶端、伺服器、資料庫與後台如何組合部署。

倉庫地址：

`https://github.com/niubideren111/poker-ddz-niuniu-fqzs`

## 02 / 適合什麼人

- 想學習 Cocos2d-x + Lua 棋牌客戶端的開發者；
- 想研究 Erlang 遊戲伺服器、閘道與 ETS 房間模型的開發者；
- 想做 MySQL 棋牌後台與資料統計的開發者；
- 想研究鬥地主、百人牛牛、飛禽走獸多人房間邏輯的開發者；
- 需要棋牌遊戲原始碼進行二次開發、私有化部署或商業授權的團隊。

## 03 / 技術架構

```text
Android Client (Cocos2d-x 3.12 + Lua)
        │  TCP / 自訂協議
        ▼
Erlang Gateway (7799)
        │
        ├── Center Node
        └── Game Server (20001)
              ├── 鬥地主 / 百人牛牛 / 飛禽走獸
              ├── 房間 / 牌桌 / 機器人
              ├── 玩家與牌局狀態
              └── MySQL: kuaiyin_server1
                         kuaiyin_server1_log
        │
        ▼
Node.js Admin Panel (39202)
        │  Apache /ky-admin/ reverse proxy
        ▼
瀏覽器營運後台
```

## 04 / 目錄結構

```text
client/        Cocos2d-x 3.12 Lua 安卓客戶端原始碼
server/        Erlang/OTP 遊戲伺服器原始碼
  src/pp/      協議處理
  src/mod/     gen_server 模組
  src/lib/     遊戲邏輯
  src/dbagent/ 資料庫訪問
  src/data/    設定表
  include/     record / 協議頭
  config/      節點設定
database/      MySQL 主庫與日誌庫
houtai/        Node.js 營運後台與前端
docs/          截圖、技術說明、部署說明、SEO 文件
```

## 05 / 原始碼模組

### 客戶端 Lua

| 模組 | 作用 |
|---|---|
| `LoginFront` | 登入首頁、遊客/手機號登入 |
| `SettingUI` | 手機號密碼登入、修改密碼、切換帳號 |
| `HallUI` | 主大廳、遊戲入口、公告、設定、儲值、郵件、客服 |
| `DDZPlayUI` | 鬥地主牌桌、手牌、出牌按鈕、倒數 |
| `DDZJieSuanUI` | 鬥地主結算、繼續/退出 |
| `BullUI` | 百人牛牛牌桌、下注與結算 |
| `AnimalsUI` | 飛禽走獸下注與開獎 |
| `RechargeUI` | 模擬儲值介面 |
| `ModalDialog` | 通用確認彈窗 |

### 服務端 Erlang

| 模組 | 作用 |
|---|---|
| `main.erl` | 節點入口 |
| `pp/pp_player.erl` | 玩家協議、11019 模擬儲值 |
| `pp/pp_mail.erl` | 19001 公告請求 |
| `lib/lib_poke_room.erl` | 鬥地主房間、配對、強退 |
| `lib/lib_table.erl` | 牌桌結算與牌局結束 |
| `lib/robot_runtime.erl` | 機器人執行時設定熱讀取 |
| `mod/mod_hundred_douniu_room.erl` | 百人牛牛房間與機器人 |
| `lib/fowlsbeasts_util.erl` | 飛禽走獸玩家與機器人 |
| `dbagent/db_agent_player.erl` | 玩家、帳號、儲值訂單 |
| `dbagent/db_agent_bank.erl` | 銀行與提現資料 |

### Node.js 後台

- `server.js`：原生 HTTP 服務、登入、API、MySQL 查詢；
- `public/index.html`：原生 HTML/CSS/JS 管理頁面；
- 機器人設定寫入 `runtime/robot_config.txt`；
- 提現管理寫入 `ky_withdraw_orders`。

## 06 / 功能覆蓋

| 領域 | 已覆蓋內容 |
|---|---|
| 登入 | 遊客、手機號密碼、11 位手機號 |
| 鬥地主 | 0.1 / 1 / 5 / 10 場、叫地主、出牌、託管、結算 |
| 百人牛牛 | 4 倍 / 10 倍場、上莊、下注、開牌、結算 |
| 飛禽走獸 | 下注、開獎、結算 |
| 儲值 | 模擬器儲值、訂單紀錄 |
| 後台 | 使用者、登入、儲值、活躍、留存、利潤、線上、牌局 |
| 機器人 | 開關、數量、金幣範圍、房間設定、熱載入 |
| 公告 | 遊戲內公告板與標題/正文 |
| 部署 | Erlang 節點、MySQL、Node 後台、Apache、FRP |

## 07 / 產品與系統截圖

### 主大廳

![棋牌遊戲原始碼 主大廳](docs/screenshots/01-system-lobby.png)

### 鬥地主牌桌

![鬥地主原始碼 牌桌](docs/screenshots/02-ddz-table.png)

### 鬥地主結算

![鬥地主原始碼 結算](docs/screenshots/03-ddz-result.png)

### 百人牛牛 4 倍場下注

![百人牛牛原始碼 下注](docs/screenshots/04-cattle-4x-bet.png)

### 百人牛牛牌桌

![百人牛牛原始碼 牌桌](docs/screenshots/05-cattle-4x-play.png)

### 飛禽走獸下注

![飛禽走獸原始碼 下注](docs/screenshots/06-fqzs-bet.png)

### 飛禽走獸開獎

![飛禽走獸原始碼 開獎](docs/screenshots/07-fqzs-result.png)

### 系統設定

![棋牌客戶端 設定](docs/screenshots/08-settings.png)

### 儲值介面

![棋牌客戶端 儲值](docs/screenshots/09-recharge.png)

### 銀行

![棋牌客戶端 銀行](docs/screenshots/10-bank.png)

### 郵件

![棋牌客戶端 郵件](docs/screenshots/11-mail.png)

### 客服

![棋牌客戶端 客服](docs/screenshots/12-customer-service.png)

### 後台牌局查詢

![棋牌後台 牌局查詢](docs/screenshots/13-admin-rounds.png)

### 後台機器人設定

![棋牌後台 機器人設定](docs/screenshots/14-admin-robots.png)

### 後台提現管理

![棋牌後台 提現管理](docs/screenshots/15-admin-withdrawals.png)



## 08 / 開發與部署環境

### 客戶端

- Cocos2d-x 3.12
- Lua 5.1 / LuaJIT
- C++ / Android SDK 23 / NDK r10e
- JDK 8
- Python 2.7

### 服務端

- Erlang/OTP 18.3
- MySQL 5.6+
- 閘道 7799
- 遊戲服 20001
- 節點：`kuaiyin_center` / `kuaiyin_gateway` / `game_server1`

### 營運後台

- Node.js 16+
- mysql2
- 原生 HTTP
- Apache 2.4 反向代理
- 後台端口 39202
- 入口 `/ky-admin/`

## 09 / 已驗證內容

- 鬥地主 0.1 / 1 / 5 / 10 場整局結算；
- 結算頁面退出、返回大廳、座位釋放；
- 百人牛牛 4 倍 / 10 倍場下注、結算；
- 飛禽走獸下注、開獎、結算；
- 手機號登入 `13123456789 / 123456`；
- 遊客登入；
- 公告正文顯示；
- 模擬器儲值訂單；
- 後台使用者、登入、儲值、線上、牌局、機器人頁面；
- 機器人執行時設定熱讀取；
- 鬥地主牌局中強退並釋放座位。

## 10 / 聯繫

可諮詢：

- 完整原始碼包；

- 伺服器/後台部署；
- 機器人參數設定；
- 客戶端介面調整；
- 技術支援。

Telegram ：

**@fox_lovemyself**

## 11 / 免責聲明

本專案用於學習、技術研究、演示與合規開發。

- 不提供真實貨幣支付、真實提現或賭博服務；
- 不得用於非法賭博、詐騙、洗錢或其他違法用途；
- 使用者需自行確認當地法律與第三方素材版權；
- 商業使用前請取得書面授權；
- 不承諾任何平台審核通過、上架或收益。

**請勿將本專案用於賭博或違法行為。**
