-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local StatsUtilsModule = require(game:GetService("CoreGui").RobloxGui.Modules.Stats.StatsUtils)
local _ = require(game:GetService("CorePackages").Workspace.Packages.RobloxTranslator)
local Module = {}
Module.__index = Module

function Module.new(_statType, _valueName)
	-- upvalues: Module (copy), StatsUtilsModule (copy)
	local T = {}
	setmetatable(T, Module)
	T._frame = Instance.new("Frame")
	T._frame.Name = "PS_DecoratedValueLabel"
	T._frame.BackgroundTransparency = 1
	T._valueName = _valueName
	T._statType = _statType
	T._decorationFrame = Instance.new("Frame")
	T._decorationFrame.Name = "PS_Decoration"
	T._decorationFrame.Parent = T._frame
	T._decorationFrame.Position = UDim2.new(0, 0, 0.5, -StatsUtilsModule.DecorationSize / 2)
	T._decorationFrame.Size = UDim2.new(0, StatsUtilsModule.DecorationSize, 0, StatsUtilsModule.DecorationSize)
	T._decorationFrame.BackgroundTransparency = 1
	T._label = Instance.new("TextLabel")
	T._label.Name = "Label"
	T._label.Parent = T._frame
	T._label.Position = UDim2.new(0, StatsUtilsModule.DecorationSize + StatsUtilsModule.DecorationMargin, 0, 0)
	T._label.Size = UDim2.new(1, -(StatsUtilsModule.DecorationSize + StatsUtilsModule.DecorationMargin), 1, 0)
	T._label.FontSize = StatsUtilsModule.PanelValueFontSize
	T._label.TextXAlignment = Enum.TextXAlignment.Left
	T._label.TextYAlignment = Enum.TextYAlignment.Center
	StatsUtilsModule.StyleTextWidget(T._label)
	
	return T
end

function Module:SetZIndex(ZIndex)
	self._frame.ZIndex = ZIndex
	self._decorationFrame.ZIndex = ZIndex
	self._label.ZIndex = ZIndex
end

function Module:PlaceInParent(Parent, Size, Position)
	self._frame.Parent = Parent
	self._frame.Size = Size
	self._frame.Position = Position
end

function Module:GetDecorationFrame()
	return self._decorationFrame
end

function Module:SetValue(p1)
	-- upvalues: StatsUtilsModule (copy)
	self._label.Text = string.format("%s: %s", self._valueName, (StatsUtilsModule.FormatTypedValue(p1, self._statType)))
end

return Module