# 源码技术说明 / Architecture Notes

## 1. 技术栈

```text
Client: Cocos2d-x 3.12 + Lua
Server: Erlang/OTP 18.3
Database: MySQL
Admin: Node.js 16 + native HTML/CSS/JS
Proxy: Apache 2.4
Network: TCP + custom protocol
```

## 2. 节点职责

| 节点 | 职责 |
|---|---|
| `kuaiyin_center` | 中心节点、公共数据、配置 |
| `kuaiyin_gateway` | 客户端网关、连接和协议转发 |
| `game_server1` | 游戏房间、牌桌、机器人、结算 |

主要端口：

- 网关：`7799`
- 游戏服：`20001`
- 后台 Node：`39202`

## 3. 客户端模块

- `LoginFront`：登录入口；
- `SettingUI`：手机号密码登录、修改密码；
- `HallUI`：大厅和底部功能入口；
- `DDZPlayUI`：斗地主牌桌和出牌逻辑；
- `DDZJieSuanUI`：斗地主结算；
- `BullUI`：百人牛牛；
- `AnimalsUI`：飞禽走兽；
- `RechargeUI`：模拟充值；
- `ModalDialog`：确认弹窗；
- `ConnectHandler`：登录和连接服务端。

## 4. 服务端模块

- `pp/pp_player.erl`：玩家协议；
- `pp/pp_mail.erl`：公告协议；
- `lib/lib_poke_room.erl`：斗地主房间、匹配、强退；
- `lib/lib_table.erl`：牌桌和结算；
- `lib/robot_runtime.erl`：机器人运行时配置；
- `mod/mod_hundred_douniu_room.erl`：百人牛牛房间；
- `lib/fowlsbeasts_util.erl`：飞禽走兽逻辑；
- `dbagent/db_agent_player.erl`：玩家和充值订单；
- `dbagent/db_agent_bank.erl`：银行和提现。

## 5. 数据库关系

```text
player
 ├── account_auth
 ├── player_pay
 ├── ky_withdraw_orders
 └── log_poke_result / log_fowlsbeasts / log_coin

kuaiyin_server1_log
 ├── log_login
 ├── log_poke_result
 ├── log_fowlsbeasts
 ├── log_coin
 └── log_all_*_online
```

## 6. 机器人配置

后台保存机器人配置后写入：

```text
runtime/robot_config.txt
```

服务端通过 `robot_runtime` 读取，支持：

- 游戏类型；
- 房间 ID；
- 启用开关；
- 机器人数量；
- 金币范围；
- 胜率参数；
- 下注范围；
- 充值和抽水参数。

## 7. 后台接口概览

- 管理员登录；
- 修改密码；
- 用户信息；
- 登录记录；
- 充值订单；
- 提现申请、批准、驳回、打款；
- 每日活跃；
- 留存；
- 平台和游戏利润；
- 各游戏在线；
- 牌局查询；
- 机器人配置读取/保存。

## 8. 合规边界

本项目不包含真实货币支付、真实提现通道或赌博运营能力。

所有充值、提现、金币和牌局数据均为演示或测试数据。商业使用前请取得授权并自行确认当地法律和第三方素材版权。

Telegram：@fox_lovemyself
