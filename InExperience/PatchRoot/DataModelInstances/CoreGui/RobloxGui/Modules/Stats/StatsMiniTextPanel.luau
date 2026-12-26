-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local _UDim2 = UDim2.new(0, 10, 0.15, 0)
local _UDim2_1 = UDim2.new(1, -20, 0.4, 0)
local _UDim2_2 = UDim2.new(0, 10, 0.55, 0)
local _UDim2_3 = UDim2.new(1, -20, 0.3, 0)
local CoreGui = game:GetService("CoreGui")
local StatsUtilsModule = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local _ = require(CoreGui.RobloxGui.Modules.Stats.StatsAggregator)
local Module = {}
Module.__index = Module

function Module.new(_statType)
	-- upvalues: Module (copy), StatsUtilsModule (copy), _UDim2_1 (copy), _UDim2 (copy), _UDim2_3 (copy), _UDim2_2 (copy)
	local T = {}
	setmetatable(T, Module)
	T._statType = _statType
	T._frame = Instance.new("Frame")
	T._frame.Name = "StatsMiniTextPanelClass"
	T._frame.BackgroundTransparency = 1
	T._frame.ZIndex = StatsUtilsModule.TextZIndex
	T._titleLabel = Instance.new("TextLabel")
	T._titleLabel.Name = "TitleLabel"
	T._valueLabel = Instance.new("TextLabel")
	T._valueLabel.Name = "ValueLabel"
	StatsUtilsModule.StyleTextWidget(T._titleLabel)
	StatsUtilsModule.StyleTextWidget(T._valueLabel)
	T._titleLabel.FontSize = StatsUtilsModule.MiniPanelTitleFontSize
	T._titleLabel.Text = T:_getTitle()
	T._titleLabel.Parent = T._frame
	T._titleLabel.Size = _UDim2_1
	T._titleLabel.Position = _UDim2
	T._titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	T._valueLabel.FontSize = StatsUtilsModule.MiniPanelValueFontSize
	T._valueLabel.Text = "0"
	T._valueLabel.Parent = T._frame
	T._valueLabel.Size = _UDim2_3
	T._valueLabel.Position = _UDim2_2
	T._valueLabel.TextXAlignment = Enum.TextXAlignment.Left
	
	return T
end

function Module:SetZIndex(ZIndex)
	self._frame.ZIndex = ZIndex
	self._titleLabel.ZIndex = ZIndex
	self.ZIndex = ZIndex
end

function Module:_getTitle()
	-- upvalues: StatsUtilsModule (copy)
	return StatsUtilsModule.TypeToShortName[self._statType]
end

function Module:PlaceInParent(Parent, Size, Position)
	self._frame.Position = Position
	self._frame.Size = Size
	self._frame.Parent = Parent
end

function Module:SetStatsAggregator(_aggregator)
	if self._aggregator then
		self._aggregator:RemoveListener(self._listenerId)
		self._listenerId = nil
		self._aggregator = nil
	end
	self._aggregator = _aggregator
	self:_refreshVisibility()
end

function Module:SetVisible(Visible)
	self.frame.Visible = Visible
	self:_refreshVisibility()
end

function Module._shouldBeVisible(p1)
	-- upvalues: StatsUtilsModule (copy)
	return if StatsUtilsModule.PerformanceStatsShouldBeVisible() then p1._frame.Visible else false
end

function Module:_refreshVisibility()
	if self:_shouldBeVisible() then
		self:_startListening()
		self:_updateFromAggregator()
	else
		self:_stopListening()
	end
end

function Module:_stopListening()
	if self._aggregator == nil then return end
	if self._listenerId ~= nil then
		self._aggregator:RemoveListener(self._listenerId)
		self._listenerId = nil
	end
end

function Module:_startListening()
	if self._aggregator == nil then return end
	if self._listenerId == nil then
		self._listenerId = self._aggregator:AddListener(function()
			-- upvalues: self (copy)
			self:_updateFromAggregator()
		end)
	end
end

function Module:OnPerformanceStatsShouldBeVisibleChanged()
	self:_refreshVisibility()
end

function Module:_updateFromAggregator()
	-- upvalues: StatsUtilsModule (copy)
	local LatestValue = if self._aggregator == nil then 0 else self._aggregator:GetLatestValue()
	self._valueLabel.Text = StatsUtilsModule.FormatTypedValue(LatestValue, self._statType)
end

return Module