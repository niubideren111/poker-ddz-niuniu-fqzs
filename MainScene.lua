
local MainScene = class("MainScene", cc.load("mvc").ViewBase)

function MainScene:onCreate()
	local params = {
		icon = "gameres/zhaociji/ZhaoCiJi_Button_03.png",
		gameid = 2,
		version = "1.0.4",
		onenter = function (callback)
			Game.animDB = require_ex("games.fqzs.models.AnimDB")
		    Game.animCom = require_ex("games.fqzs.models.AnimCom")
		    Game.animCom:onEnter(callback)
		end,
		onexit = function ()
			if Game.animCom then
		        Game.animCom:onExit()
		    end
		end,
	}
	Game:addLayer(require("ui.common.GameEntryUI"):new(params))
end

function MainScene:exitScene()
	if Game.animCom and Game.animCom:getBetUI() then
		Game.animCom:getBetUI():onBackClicked()
	end	
end

function MainScene:toString()
    print("FQZS Main scene")
end

return MainScene
