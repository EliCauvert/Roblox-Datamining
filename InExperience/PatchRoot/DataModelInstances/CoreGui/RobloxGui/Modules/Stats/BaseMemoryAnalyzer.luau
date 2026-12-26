-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.2ms ]]

local _Color3 = Color3.new(0.35, 0.55, 0.35)
local _Color3_1 = Color3.new(0.15, 0.35, 0.15)
local _Color3_2 = Color3.new(1, 1, 1)
local _Color3_3 = Color3.new(1, 1, 1)
local _Color3_4 = Color3.new(1, 1, 1)
local _UDim2 = UDim2.new(0, 0, 0, 0)
local _UDim2_1 = UDim2.new(1, -18, 0, 2)
local _UDim2_2 = UDim2.new(0, 16, 0, 16)
local _UDim2_3 = UDim2.new(1, -100, 0, 0)
local _UDim2_4 = UDim2.new(0, 100, 0, 20)
local _ = game:GetService("CoreGui")

local function __StyleAndSizeButton(Label) --[[ Line: 36 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: _Color3_2 (copy), _Color3_4 (copy), _UDim2_1 (copy), _UDim2_2 (copy)
	Label.TextXAlignment = Enum.TextXAlignment.Center
	Label.TextColor3 = _Color3_2
	Label.BackgroundTransparency = 1
	Label.BorderColor3 = _Color3_4
	Label.BorderSizePixel = 1
	Label.Position = _UDim2_1
	Label.Size = _UDim2_2
end

local function __StyleAndSizeLabel(Label) --[[ Line: 47 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: _Color3_2 (copy)
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.TextColor3 = _Color3_2
	Label.BackgroundTransparency = 1
	Label.Position = UDim2.new(0, 5, 0, 0)
	Label.Size = UDim2.new(1, -10, 1, 0)
end

local function __StyleRowCellFrame(ButtonFrame) --[[ Line: 56 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: _Color3_3 (copy)
	ButtonFrame.BorderColor3 = _Color3_3
	ButtonFrame.BorderSizePixel = 1
	ButtonFrame.BackgroundTransparency = 0.6
end

local Module1 = {}
Module1.__index = Module1

function Module1.new(_treeViewItem)
	-- upvalues: Module1 (copy), _UDim2 (copy), _Color3_3 (copy), _Color3_2 (copy), _Color3_4 (copy), _UDim2_1 (copy), _UDim2_2 (copy), _UDim2_3 (copy), _UDim2_4 (copy), __StyleAndSizeButton (copy), __StyleAndSizeLabel (copy), __StyleRowCellFrame (copy)
	local T = {}
	setmetatable(T, Module1)
	T._treeViewItem = _treeViewItem
	T._expanded = true
	T._expansionToggleCallback = nil
	T._frame = Instance.new("Frame")
	T._frame.Name = "MemoryAnalyzerRowClassFrame"
	T._frame.BackgroundTransparency = 1
	T._buttonFrame = Instance.new("Frame")
	T._buttonFrame.Name = "ButtonFrame"
	T._buttonFrame.Parent = T._frame
	T._buttonFrame.Position = _UDim2
	local ScaledStackDepth = (1 + _treeViewItem:getStackDepth()) * 20
	T._buttonFrame.Size = UDim2.new(0, ScaledStackDepth, 0, 20)
	local ButtonFrame = T._buttonFrame
	__StyleRowCellFrame(ButtonFrame)
	T._button = Instance.new("TextButton")
	T._button.Name = "Button"
	T._button.Parent = T._buttonFrame
	local Button = T._button
	__StyleAndSizeButton(Button)
	T._button.MouseButton1Click:connect(function()
		-- upvalues: T (copy)
		T:__toggleExpansion()
	end)
	T:__updateButtonState()
	T._labelFrame = Instance.new("Frame")
	T._labelFrame.Name = "LabelFrame"
	T._labelFrame.Parent = T._frame
	T._labelFrame.Position = UDim2.new(0, ScaledStackDepth, 0, 0)
	T._labelFrame.Size = UDim2.new(1, -ScaledStackDepth - 100, 0, 20)
	local LabelFrame = T._labelFrame
	__StyleRowCellFrame(LabelFrame)
	T._labelTextLabel = Instance.new("TextLabel")
	T._labelTextLabel.Name = "Label"
	T._labelTextLabel.Parent = T._labelFrame
	local LabelTextLabel = T._labelTextLabel
	__StyleAndSizeLabel(LabelTextLabel)
	T._labelTextLabel.Text = _treeViewItem:getLabel()
	T._valueFrame = Instance.new("Frame")
	T._valueFrame.Name = "ValueFrame"
	T._valueFrame.Parent = T._frame
	T._valueFrame.Position = _UDim2_3
	T._valueFrame.Size = _UDim2_4
	local ValueFrame = T._valueFrame
	__StyleRowCellFrame(ValueFrame)
	T._valueTextLabel = Instance.new("TextLabel")
	T._valueTextLabel.Name = "Value"
	T._valueTextLabel.Parent = T._valueFrame
	local ValueTextLabel = T._valueTextLabel
	__StyleAndSizeLabel(ValueTextLabel)
	T._valueHasBeenNonZero = false
	T:updateValue()
	
	return T
end

function Module1:isExpanded()
	return self._expanded
end

function Module1:valueHasBeenNonZero()
	return self._valueHasBeenNonZero
end

function Module1:setExpansionToggleCallback(_expansionToggleCallback)
	self._expansionToggleCallback = _expansionToggleCallback
end

function Module1:__toggleExpansion()
	self._expanded = not self._expanded
	self:__updateButtonState()
	
	if self._expansionToggleCallback ~= nil then
		self._expansionToggleCallback()
	end
end

function Module1:__updateButtonState()
	if #self._treeViewItem:getChildren() == 0 then
		self._button.Visible = false
		
		return
	end
	self._button.Visible = true
	
	if self._expanded then
		self._button.Text = "-"
	else
		self._button.Text = "+"
	end
end

function Module1:updateValue()
	if self._treeViewItem:getValue() >= 0.001 then
		self._valueHasBeenNonZero = true
	end
	self._valueTextLabel.Text = string.format("%.3f", self._treeViewItem:getValue())
end

function Module1:setZIndex(ZIndex)
	self._frame.ZIndex = ZIndex
	self._labelTextLabel.ZIndex = ZIndex
	self._valueTextLabel.ZIndex = ZIndex
end

function Module1:setRowValue(p1)
	self._valueTextLabel.Text = string.format("%.3f", p1)
end

function Module1:getFrame()
	return self._frame
end

function Module1:setRowNumber(HeightInPixRatio: number)
	-- upvalues: _Color3 (copy), _Color3_1 (copy)
	if HeightInPixRatio % 2 == 1 then
		self._buttonFrame.BackgroundColor3 = _Color3
		self._labelFrame.BackgroundColor3 = _Color3
		self._valueFrame.BackgroundColor3 = _Color3
	else
		self._buttonFrame.BackgroundColor3 = _Color3_1
		self._labelFrame.BackgroundColor3 = _Color3_1
		self._valueFrame.BackgroundColor3 = _Color3_1
	end
end

local Module = {}
Module.__index = Module
Module.Indent = string.rep(" ", 4)

function Module.new(Parent)
	-- upvalues: Module (copy)
	local T = {}
	setmetatable(T, Module)
	T._frame = Instance.new("Frame")
	T._frame.Name = "MemoryAnalyzerClassFrame"
	T._frame.ZIndex = Parent.ZIndex
	T._frame.BackgroundTransparency = 1
	T._rowsByTreeViewItem = {}
	T._layoutDirty = false
	T._heightChangedCallback = nil
	T._heightInPix = 0
	T._frame.Parent = Parent
	
	return T
end

function Module:getMemoryUsageTree()
	return nil
end

function Module:setHeightChangedCallback(_heightChangedCallback)
	self._heightChangedCallback = _heightChangedCallback
end

function Module:__getOrMakeRowForTreeViewItem(TreeViewItem)
	-- upvalues: Module1 (copy)
	if self._rowsByTreeViewItem[TreeViewItem] == nil then
		local NewModule = Module1.new(TreeViewItem)
		NewModule:setExpansionToggleCallback(function()
			-- upvalues: self (copy)
			self:__layoutRows()
		end)
		NewModule:getFrame().Parent = self._frame
		self._rowsByTreeViewItem[TreeViewItem] = NewModule
		self._layoutDirty = true
	end
	return self._rowsByTreeViewItem[TreeViewItem]
end

function Module:__recursiveUpdateStatValue(MemoryUsageTree)
	self:__getOrMakeRowForTreeViewItem(MemoryUsageTree):updateValue()
	
	for _, Child in ipairs((MemoryUsageTree:getChildren())) do
		self:__recursiveUpdateStatValue(Child)
	end
end

function Module:renderUpdates()
	local MemoryUsageTree = self:getMemoryUsageTree()
	
	if MemoryUsageTree ~= nil then
		self:__recursiveUpdateStatValue(MemoryUsageTree)
	end
	if self._layoutDirty then
		self:__layoutRows()
	end
end

function Module:__layoutRows()
	self._layoutDirty = false
	self._heightInPix = 0
	
	if self:getMemoryUsageTree() ~= nil then
		self:__recursiveLayoutTreeViewItem(self:getMemoryUsageTree(), true)
	end
	self._frame.Size = UDim2.new(1, 0, 0, self._heightInPix)
	self._frame.Position = UDim2.new(0, 0, 0, 0)
	
	if self._heightChangedCallback then
		self._heightChangedCallback(self._heightInPix)
	end
end

function Module:__recursiveLayoutTreeViewItem(MemoryUsageTree, p1)
	local OrMakeRowForTreeViewItem = self:__getOrMakeRowForTreeViewItem(MemoryUsageTree)
	local Frame = OrMakeRowForTreeViewItem:getFrame()
	local ValueHasBeenNonZeroResult = p1 and OrMakeRowForTreeViewItem:valueHasBeenNonZero()
	
	if ValueHasBeenNonZeroResult then
		Frame.Visible = true
		Frame.Size = UDim2.new(1, 0, 0, 20)
		Frame.Position = UDim2.new(0, 0, 0, self._heightInPix)
		OrMakeRowForTreeViewItem:setZIndex(self._frame.ZIndex)
		OrMakeRowForTreeViewItem:setRowNumber(self._heightInPix / 20)
		self._heightInPix += 20
	else
		Frame.Visible = false
	end
	for _, Child in ipairs((MemoryUsageTree:getChildren())) do
		self:__recursiveLayoutTreeViewItem(Child, OrMakeRowForTreeViewItem:isExpanded() and ValueHasBeenNonZeroResult)
	end
end

function Module:getHeightInPix()
	return self._heightInPix
end

return Module