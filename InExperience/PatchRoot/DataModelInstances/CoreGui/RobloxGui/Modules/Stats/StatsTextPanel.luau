-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local CoreGui = game:GetService("CoreGui")
local _ = game:GetService("CorePackages")
local StatsUtilsModule = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local _ = require(CoreGui.RobloxGui.Modules.Stats.StatsAggregator)
local DecoratedValueLabelModule = require(CoreGui.RobloxGui.Modules.Stats.DecoratedValueLabel)
local TextPanelTopMarginPix = StatsUtilsModule.TextPanelTopMarginPix
local _UDim2 = UDim2.new(0, StatsUtilsModule.TextPanelLeftMarginPix, 0, TextPanelTopMarginPix)
local NewTextPanelTopMarginPix = TextPanelTopMarginPix + StatsUtilsModule.TextPanelTitleHeightY
local _UDim2_1 = UDim2.new(0, StatsUtilsModule.TextPanelLeftMarginPix, 0, NewTextPanelTopMarginPix)
local NewNewTextPanelTopMarginPix = NewTextPanelTopMarginPix + StatsUtilsModule.TextPanelLegendItemHeightY
local _UDim2_2 = UDim2.new(0, StatsUtilsModule.TextPanelLeftMarginPix, 0, NewNewTextPanelTopMarginPix)
local _UDim2_3 = UDim2.new(0, StatsUtilsModule.TextPanelLeftMarginPix, 0, NewNewTextPanelTopMarginPix + StatsUtilsModule.TextPanelLegendItemHeightY)
local _UDim2_4 = UDim2.new(1, -StatsUtilsModule.TextPanelLeftMarginPix * 2, 0, StatsUtilsModule.TextPanelTitleHeightY)
local _UDim2_5 = UDim2.new(1, -StatsUtilsModule.TextPanelLeftMarginPix * 2, 0, StatsUtilsModule.TextPanelLegendItemHeightY)
local Module = {}
Module.__index = Module

function Module.new(StatType)
	-- upvalues: Module (copy), StatsUtilsModule (copy), _UDim2_4 (copy), _UDim2 (copy)
	local T = {}
	setmetatable(T, Module)
	T._statType = StatType
	T._frame = Instance.new("Frame")
	T._frame.BackgroundTransparency = 1
	T._frame.ZIndex = StatsUtilsModule.TextZIndex
	T._titleLabel = Instance.new("TextLabel")
	StatsUtilsModule.StyleTextWidget(T._titleLabel)
	T._titleLabel.FontSize = StatsUtilsModule.PanelTitleFontSize
	T._titleLabel.Text = T:_getTitle()
	T._titleLabel.Parent = T._frame
	T._titleLabel.Size = _UDim2_4
	T._titleLabel.Position = _UDim2
	T._titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	T._titleLabel.TextYAlignment = Enum.TextYAlignment.Top
	T:_addCurrentValueWidget()
	T:_addTargetValueWidget()
	T:_addAverageValueWidget()
	
	return T
end

function Module:_getTarget()
	if self._performanceStats == nil then
		return 0
	end
	local StatMaxName = self._performanceStats:FindFirstChild(self._statMaxName)
	
	if StatMaxName == nil then
		return 0
	else
		return StatMaxName:GetValue()
	end
end

function Module:_addCurrentValueWidget()
	-- upvalues: DecoratedValueLabelModule (copy), _UDim2_5 (copy), _UDim2_1 (copy), StatsUtilsModule (copy)
	self._currentValueWidget = DecoratedValueLabelModule.new(self._statType, "Current")
	self._currentValueWidget:PlaceInParent(self._frame, _UDim2_5, _UDim2_1)
	local DecorationFrame = self._currentValueWidget:GetDecorationFrame()
	local Image = Instance.new("ImageLabel")
	Image.Position = UDim2.new(0.5, -StatsUtilsModule.OvalKeySize / 2, 0.5, -StatsUtilsModule.OvalKeySize / 2)
	Image.Size = UDim2.new(0, StatsUtilsModule.OvalKeySize, 0, StatsUtilsModule.OvalKeySize)
	Image.Parent = DecorationFrame
	Image.BackgroundTransparency = 1
	Image.Image = "rbxasset://textures/ui/PerformanceStats/OvalKey.png"
	Image.BorderSizePixel = 0
	self._currentValueDecoration = Image
end

function Module:_addTargetValueWidget()
	-- upvalues: DecoratedValueLabelModule (copy), _UDim2_5 (copy), _UDim2_2 (copy), StatsUtilsModule (copy)
	self._targetValueWidget = DecoratedValueLabelModule.new(self._statType, "Target")
	self._targetValueWidget:PlaceInParent(self._frame, _UDim2_5, _UDim2_2)
	local DecorationFrame = self._targetValueWidget:GetDecorationFrame()
	local Image = Instance.new("ImageLabel")
	Image.Position = UDim2.new(0.5, -StatsUtilsModule.TargetKeyWidth / 2, 0.5, -StatsUtilsModule.TargetKeyHeight / 2)
	Image.Size = UDim2.new(0, StatsUtilsModule.TargetKeyWidth, 0, StatsUtilsModule.TargetKeyHeight)
	Image.Parent = DecorationFrame
	Image.BackgroundTransparency = 1
	Image.Image = "rbxasset://textures/ui/PerformanceStats/TargetKey.png"
end

function Module:_addAverageValueWidget()
	-- upvalues: DecoratedValueLabelModule (copy), _UDim2_5 (copy), _UDim2_3 (copy), StatsUtilsModule (copy)
	self._averageValueWidget = DecoratedValueLabelModule.new(self._statType, "Average")
	self._averageValueWidget:PlaceInParent(self._frame, _UDim2_5, _UDim2_3)
	local DecorationFrame = self._averageValueWidget:GetDecorationFrame()
	local Frame = Instance.new("Frame")
	Frame.Position = UDim2.new(0, 0, 0.5, -StatsUtilsModule.GraphAverageLineTotalThickness / 2)
	Frame.Size = UDim2.new(1, 0, 0, StatsUtilsModule.GraphAverageLineInnerThickness)
	Frame.Parent = DecorationFrame
	StatsUtilsModule.StyleAverageLine(Frame)
end

function Module:_getTitle()
	-- upvalues: StatsUtilsModule (copy)
	return StatsUtilsModule.TypeToName[self._statType]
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
	self._frame.Visible = Visible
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

function Module:OnPerformanceStatsShouldBeVisibleChanged()
	self:_refreshVisibility()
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

function Module:_updateFromAggregator()
	-- upvalues: StatsUtilsModule (copy)
	local LatestValue = 0
	local Average = 0
	local Target = 0
	
	if self._aggregator ~= nil then
		LatestValue = self._aggregator:GetLatestValue()
		Average = self._aggregator:GetAverage()
		Target = self._aggregator:GetTarget()
	end
	self._currentValueWidget:SetValue(LatestValue)
	self._targetValueWidget:SetValue(Target)
	self._averageValueWidget:SetValue(Average)
	self._currentValueDecoration.ImageColor3 = StatsUtilsModule.GetColorForValue(LatestValue, Target)
end

function Module:SetZIndex(ZIndex)
	self._frame.ZIndex = ZIndex
	self._titleLabel.ZIndex = ZIndex
	self._currentValueWidget:SetZIndex(ZIndex)
	self._averageValueWidget:SetZIndex(ZIndex)
end

return Module