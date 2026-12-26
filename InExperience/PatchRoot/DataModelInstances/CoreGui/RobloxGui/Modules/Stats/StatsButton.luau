-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local CoreGui = game:GetService("CoreGui")
local StyleWidgetsModule = require(CoreGui.RobloxGui.Modules.StyleWidgets)
local StatsUtilsModule = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local StatsMiniTextPanelModule = require(CoreGui.RobloxGui.Modules.Stats.StatsMiniTextPanel)
local StatsAnnotatedGraphModule = require(CoreGui.RobloxGui.Modules.Stats.StatsAnnotatedGraph)
local _UDim2 = UDim2.new(0, 0, 0, 0)
local _UDim2_1 = UDim2.new(0.5, 0, 1, -StyleWidgetsModule.TabSelectionHeight)
local _UDim2_2 = UDim2.new(0.5, 0, 0, 0)
local _UDim2_3 = UDim2.new(0.5, 0, 1, -StyleWidgetsModule.TabSelectionHeight)
local Module = {}
Module.__index = Module

function Module.new(StatType)
	-- upvalues: Module (copy), StatsUtilsModule (copy), StatsMiniTextPanelModule (copy), _UDim2_1 (copy), _UDim2 (copy), StatsAnnotatedGraphModule (copy), _UDim2_3 (copy), _UDim2_2 (copy), StyleWidgetsModule (copy)
	local T = {}
	setmetatable(T, Module)
	T._statType = StatType
	T._button = Instance.new("TextButton")
	T._button.Name = "PS_Button"
	T._button.Text = ""
	StatsUtilsModule.StyleButton(T._button)
	T._textPanel = StatsMiniTextPanelModule.new(StatType)
	T._textPanel:PlaceInParent(T._button, _UDim2_1, _UDim2)
	T._graph = StatsAnnotatedGraphModule.new(StatType, false)
	T._graph:PlaceInParent(T._button, _UDim2_3, _UDim2_2)
	T._textPanel:SetZIndex(StatsUtilsModule.TextZIndex)
	T._graph:SetZIndex(StatsUtilsModule.GraphZIndex)
	T._tabSelection = StyleWidgetsModule.MakeTabSelectionWidget(T._button)
	T._isSelected = false
	T:_updateTabSelectionState()
	
	return T
end

function Module:OnPerformanceStatsShouldBeVisibleChanged()
	if self._graph then
		self._graph:OnPerformanceStatsShouldBeVisibleChanged()
	end
	if self._textPanel then
		self._textPanel:OnPerformanceStatsShouldBeVisibleChanged()
	end
end

function Module:SetToggleCallbackFunction(Callback)
	self._button.MouseButton1Click:connect(function()
		-- upvalues: Callback (copy), self (copy)
		Callback(self._statType)
	end)
end

function Module:SetSizeAndPosition(Size, Position)
	self._button.Size = Size
	self._button.Position = Position
end

function Module:SetIsSelected(_isSelected)
	self._isSelected = _isSelected
	self:_updateTabSelectionState()
end

function Module:_updateTabSelectionState()
	self._tabSelection.Visible = self._isSelected
end

function Module:SetParent(Parent)
	self._button.Parent = Parent
end

function Module:SetStatsAggregator(p1)
	self._textPanel:SetStatsAggregator(p1)
	self._graph:SetStatsAggregator(p1)
end

return Module