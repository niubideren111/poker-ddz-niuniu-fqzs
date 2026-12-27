
local UIer = require_ex("ui.common.UIer")
local AnimRuleUI = class("AnimRuleUI", UIer)

function AnimRuleUI:ctor()
    UIer.ctor(self)
    self:init()
end

local RuleTab = {
    game = 1,
    rule = 2,
}

function AnimRuleUI:init( )
    self._BindWidget = {
        ["panel_center"] = {},
        ["panel_touch"] = {handle = handler(self, self.onBackClicked)},
        ["panel_center/ScrollView_rule"] = {key = "sv_rule"},
        ["panel_center/Button_close"] = {key = "btn_close", handle = handler(self, self.onBackClicked)},
        -- ["panel_center/Button_gameinfo"] = {key = "btn_rule1", handle = handler(self, self.onGameInfo)},
        -- ["panel_center/Button_ruleinfo"] = {key = "btn_rule2", handle = handler(self, self.onRuleInfo)},
        -- ["panel_center/Panel_game"] = {key = "panel_rule1"},
        -- ["panel_center/Panel_rule"] = {key = "panel_rule2"},
    }

    self._widgets = {}
    self._currTab = RuleTab.game

    self:initViews()
end

function AnimRuleUI:initViews(initLayer)
    if initLayer == nil then
        local uiNode = createCsbNode("subgame/animals/animal_rule.csb")
        self:addChild(uiNode, 1)

        bindWidgetList(uiNode, self._BindWidget, self._widgets)

        sideScrollBar(self._widgets.sv_rule)
    end
    
    if self._widgets.btn_rule1 then
        self:switchTable(RuleTab.game)
    end
end

-------------------------------
function AnimRuleUI:onBackClicked()
    
    self:destroy()
end

function AnimRuleUI:onGameInfo()
    self:switchTable(RuleTab.game)
end

function AnimRuleUI:onRuleInfo()
    self:switchTable(RuleTab.rule)
end

function AnimRuleUI:switchTable(tab)
    if not tab or self._currTab == tab then return end
    

    self._widgets["btn_rule"..self._currTab]:setEnabled(true)
    self._widgets["panel_rule"..self._currTab]:setVisible(false)

    self._currTab = tab

    self._widgets["btn_rule"..self._currTab]:setEnabled(false)
    self._widgets["panel_rule"..self._currTab]:setVisible(true)
    -- self._widgets["panel_rule"..self._currTab]:scrollToTop(0, false)
end

return AnimRuleUI
