-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local CoreGui = game:GetService("CoreGui")
local StatsUtilsModule = require(CoreGui.RobloxGui.Modules.Stats.StatsUtils)
local BarGraphModule = require(CoreGui.RobloxGui.Modules.Stats.BarGraph)
local Module = {}
Module.__index = Module

function Module.new(_statType, _isMaximized)
	-- upvalues: Module (copy), StatsUtilsModule (copy), BarGraphModule (copy)
	local T = {}
	setmetatable(T, Module)
	T._statType = _statType
	T._statMaxName = StatsUtilsModule.StatMaxNames[_statType]
	T._isMaximized = _isMaximized
	T._values = {}
	T._average = 0
	T._target = 0
	T._axisMax = 0
	T._frame = Instance.new("Frame")
	T._frame.Name = "PS_AnnotatedGraph"
	T._frame.BackgroundTransparency = 1
	T._frame.ZIndex = StatsUtilsModule.GraphZIndex
	T._topLabel = Instance.new("TextLabel")
	T._topLabel.Name = "PS_TopAxisLabel"
	T._topLabel.Parent = T._frame
	T._topLabel.TextXAlignment = Enum.TextXAlignment.Left
	T._topLabel.TextYAlignment = Enum.TextYAlignment.Top
	T._topLabel.FontSize = StatsUtilsModule.PanelGraphFontSize
	T._bottomLabel = Instance.new("TextLabel")
	T._bottomLabel.Name = "PS_BottomAxisLabel"
	T._bottomLabel.Parent = T._frame
	T._bottomLabel.TextXAlignment = Enum.TextXAlignment.Left
	T._bottomLabel.TextYAlignment = Enum.TextYAlignment.Bottom
	T._bottomLabel.FontSize = StatsUtilsModule.PanelGraphFontSize
	T._graph = BarGraphModule.new(_isMaximized)
	StatsUtilsModule.StyleTextWidget(T._topLabel)
	StatsUtilsModule.StyleTextWidget(T._bottomLabel)
	T:_layoutElements()
	
	return T
end

function Module:SetZIndex(ZIndex)
	self._frame.ZIndex = ZIndex
	self._topLabel.ZIndex = ZIndex
	self._bottomLabel.ZIndex = ZIndex
	self._graph:SetZIndex(ZIndex)
end

function Module:_layoutElements()
	local XOffset = nil
	if self._isMaximized then
		XOffset = 30
		self._topLabel.Visible = true
		self._bottomLabel.Visible = true
	else
		XOffset = 0
		self._topLabel.Visible = false
		self._bottomLabel.Visible = false
	end
	local _UDim2 = UDim2.new(0, 10, 0, 10)
	local _UDim2_1 = UDim2.new(1, -(20 + XOffset), 1, -20)
	local _UDim2_2 = UDim2.new(1, -(10 + XOffset), 0, 10)
	local _UDim2_3 = UDim2.new(1, -(10 + XOffset), 0.666, 10)
	local _UDim2_4 = UDim2.new(0, XOffset, 0.333, -20)
	self._topLabel.Size = UDim2.new(0, XOffset, 0.333, -20)
	self._topLabel.Position = _UDim2_2
	self._bottomLabel.Size = _UDim2_4
	self._bottomLabel.Position = _UDim2_3
	self._graph:PlaceInParent(self._frame, _UDim2_1, _UDim2)
end

function Module:PlaceInParent(Parent, Size, Position)
	self._frame.Position = Position
	self._frame.Size = Size
	self._frame.Parent = Parent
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

function Module:_render()
	self._graph:SetAxisMax(self._axisMax)
	self._graph:SetValues(self._values)
	self._graph:SetAverage(self._average)
	self._graph:SetTarget(self._target)
	self._graph:Render()
	self._topLabel.Text = string.format("%.2f", self._axisMax)
	self._bottomLabel.Text = string.format("%.2f", 0)
end

function Module:_calculateAxisMax()
	local ScaledTarget = self._target * 2
	local RecursiveGetOrderOfMagnitudeResult = self:_recursiveGetOrderOfMagnitude(1, ScaledTarget)
	self._axisMax = math.floor(0.5 + ScaledTarget / RecursiveGetOrderOfMagnitudeResult) * RecursiveGetOrderOfMagnitudeResult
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
			self:_updateValuesAndRender()
		end)
	end
end

function Module._shouldBeVisible(p1)
	-- upvalues: StatsUtilsModule (copy)
	return if StatsUtilsModule.PerformanceStatsShouldBeVisible() then p1._frame.Visible else false
end

function Module:SetVisible(Visible)
	self._frame.Visible = Visible
	self:_refreshVisibility()
end

function Module:_refreshVisibility()
	if self:_shouldBeVisible() then
		self:_startListening()
		self:_updateValuesAndRender()
	else
		self:_stopListening()
	end
end

function Module:OnPerformanceStatsShouldBeVisibleChanged()
	self:_refreshVisibility()
end

function Module:_recursiveGetOrderOfMagnitude(p1: number, ScaledTarget)
	if ScaledTarget < p1 then
		return self:_recursiveGetOrderOfMagnitude(p1 / 10, ScaledTarget)
	elseif ScaledTarget <= p1 * 10 then
		return p1
	else
		return self:_recursiveGetOrderOfMagnitude(p1 * 10, ScaledTarget)
	end
end

function Module:_updateValuesAndRender()
	self._values = {}
	self._average = 0
	self._target = 0
	
	if self._aggregator ~= nil then
		self._values = self._aggregator:GetValues()
		self._average = self._aggregator:GetAverage()
		self._target = self._aggregator:GetTarget()
	end
	self:_calculateAxisMax()
	self:_render()
end

return Module