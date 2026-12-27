# Poker Game Source Code · 棋牌游戏源码技术仓库

**DouDiZhu / Hundred Cattle / Birds and Animals · Cocos2d-x Lua + Erlang/OTP + MySQL + Node.js Admin Panel**

[简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [English](README.en.md)

[GitHub Repository](https://github.com/niubideren111/poker-ddz-niuniu-fqzs) · [Releases](https://github.com/niubideren111/poker-ddz-niuniu-fqzs/releases)



---

## 01 / What This Repository Is

A source-code repository for developers who want to read, learn from, deploy, and extend an Android card-game project. It focuses on architecture and code, not only on gameplay screenshots:

- How the Lua client organizes scenes, UI, and game flow;
- How the Erlang server manages rooms, tables, and robots;
- The game flows for DouDiZhu, Hundred Cattle, and Birds and Animals;
- How MySQL tables, logs, and analytics data connect;
- How the Node.js admin panel queries data, manages withdrawals, and updates robot config;
- How client, server, database, and admin panel are deployed together.

Repository:

`https://github.com/niubideren111/poker-ddz-niuniu-fqzs`

## 02 / Who It Is For

- Developers learning Cocos2d-x + Lua card-game clients;
- Developers studying Erlang game servers, gateways, and ETS room models;
- Developers building MySQL game backends and admin dashboards;
- Teams researching DouDiZhu, Hundred Cattle, or FQZS multiplayer room logic;
- Teams needing source code for customization, private deployment, or commercial licensing.

## 03 / Technical Architecture

```text
Android Client (Cocos2d-x 3.12 + Lua)
        │  TCP / custom protocol
        ▼
Erlang Gateway (7799)
        │
        ├── Center Node
        └── Game Server (20001)
              ├── DouDiZhu / Hundred Cattle / Birds and Animals
              ├── rooms / tables / robots
              ├── player and game state
              └── MySQL: kuaiyin_server1
                         kuaiyin_server1_log
        │
        ▼
Node.js Admin Panel (39202)
        │  Apache /ky-admin/ reverse proxy
        ▼
Browser admin dashboard
```

## 04 / Source Layout

```text
client/                     Cocos2d-x 3.12 Lua Android client
server/                     Erlang/OTP game server
  src/pp/                   protocol handlers
  src/mod/                  gen_server modules
  src/lib/                  game logic
  src/dbagent/              database access
  src/data/                 static configuration
  include/                  records and protocol headers
  config/                   node configuration
database/                   MySQL main and log databases
houtai/                     Node.js admin panel and frontend
docs/                       screenshots, technical notes, deployment docs, SEO
```

## 05 / Core Modules

### Client (Lua)

| Module | Responsibility |
|---|---|
| `LoginFront` | Login page, guest/phone login |
| `SettingUI` | Phone/password login, password change, account switch |
| `HallUI` | Main hall, game entries, announcements, settings, recharge, mail, support |
| `DDZPlayUI` | DouDiZhu table, hand, play button, countdown |
| `DDZJieSuanUI` | DouDiZhu result, continue/exit |
| `BullUI` | Hundred Cattle table, betting, settlement |
| `AnimalsUI` | Birds and Animals betting and draw |
| `RechargeUI` | Simulated recharge UI |
| `ModalDialog` | Reusable confirmation dialog |

### Server (Erlang)

| Module | Responsibility |
|---|---|
| `main.erl` | Node entry |
| `pp/pp_player.erl` | Player protocol, 11019 simulated recharge |
| `pp/pp_mail.erl` | 19001 announcement request |
| `lib/lib_poke_room.erl` | DouDiZhu room, matching, force leave |
| `lib/lib_table.erl` | Table settlement and game finish |
| `lib/robot_runtime.erl` | Runtime robot configuration reader |
| `mod/mod_hundred_douniu_room.erl` | Hundred Cattle room and robots |
| `lib/fowlsbeasts_util.erl` | FQZS players and robots |
| `dbagent/db_agent_player.erl` | Players, accounts, recharge orders |
| `dbagent/db_agent_bank.erl` | 

### Admin Panel (Node.js)

- `server.js`: native HTTP server, login, APIs, MySQL queries;
- `public/index.html`: native HTML/CSS/JS admin UI;
- Robot settings are written to `runtime/robot_config.txt`;
- Withdrawals are stored in `ky_withdraw_orders`.

## 06 / Feature Coverage

| Area | Covered |
|---|---|
| Login | Guest, phone/password, 11-digit phone validation |
| DouDiZhu | 0.1 / 1 / 5 / 10 rooms, bidding, play, auto-play, settlement |
| Hundred Cattle | 4x / 10x rooms, banker, betting, reveal, settlement |
| Birds and Animals | Betting, draw, settlement |
| Recharge | Simulated recharge and order records |
| Admin | Users, logins, recharge, withdrawals, active, retention, profit, online, rounds |
| Robots | Enable switch, count, coin range, room config, hot reload |
| Announcements | In-game announcement board and title/body |
| Deployment | Erlang nodes, MySQL, Node admin, Apache, FRP |

## 07 / System Screenshots

### Main Lobby

![Card game source main lobby](docs/screenshots/01-system-lobby.png)

### DouDiZhu Table

![DouDiZhu source table](docs/screenshots/02-ddz-table.png)

### DouDiZhu Settlement

![DouDiZhu source settlement](docs/screenshots/03-ddz-result.png)

### Hundred Cattle 4x Betting

![Hundred Cattle source betting](docs/screenshots/04-cattle-4x-bet.png)

### Hundred Cattle Table

![Hundred Cattle source table](docs/screenshots/05-cattle-4x-play.png)

### Birds and Animals Betting

![Birds and Animals source betting](docs/screenshots/06-fqzs-bet.png)

### Birds and Animals Result

![Birds and Animals source result](docs/screenshots/07-fqzs-result.png)

### Settings

![Card client settings](docs/screenshots/08-settings.png)

### Recharge

![Card client recharge](docs/screenshots/09-recharge.png)

### Bank

![Card client bank](docs/screenshots/10-bank.png)

### Mail

![Card client mail](docs/screenshots/11-mail.png)

### Customer Service

![Card client customer service](docs/screenshots/12-customer-service.png)

### Admin Round Query

![Game admin round query](docs/screenshots/13-admin-rounds.png)

### Admin Robot Configuration

![Game admin robot configuration](docs/screenshots/14-admin-robots.png)




## 08 / Development and Deployment

### Client

- Cocos2d-x 3.12
- Lua 5.1 / LuaJIT
- C++ / Android SDK 23 / NDK r10e
- JDK 8
- Python 2.7

### Server

- Erlang/OTP 18.3
- MySQL 5.6+
- Gateway 7799
- Game server 20001
- Nodes: `kuaiyin_center` / `kuaiyin_gateway` / `game_server1`

### Admin Panel

- Node.js 16+
- mysql2
- Native HTTP
- Apache 2.4 reverse proxy
- Admin port 39202
- URL `/ky-admin/`

## 09 / Verified

- DouDiZhu 0.1 / 1 / 5 / 10 rooms with full settlement;
- Result exit, lobby return, and seat release;
- Hundred Cattle 4x / 10x betting and settlement;
- Birds and Animals betting, draw, settlement;
- Phone login `13123456789 / 123456`;
- Guest login;
- Announcement body;
- Simulated recharge orders;
- Admin users, logins, recharge, withdrawals, online, rounds, robots;
- Runtime robot configuration loading;
- DouDiZhu mid-game force exit and seat release.

## 10 / Contact




- Server and admin deployment;
- Robot parameter configuration;
- Client UI customization;
- Technical support.

   Telegram:

**@fox_lovemyself**

## 11 / Disclaimer

For learning, technical research, demonstrations, and compliant development.

- No real-money payment,  or gambling services;
- Do not use for illegal gambling, fraud, money laundering, or other illegal purposes;
- Users must verify local laws and third-party asset licenses;
- Obtain written commercial authorization before use;
- No guarantee of platform approval, listing, or earnings.

**Do not use this project for gambling or illegal activities.**
