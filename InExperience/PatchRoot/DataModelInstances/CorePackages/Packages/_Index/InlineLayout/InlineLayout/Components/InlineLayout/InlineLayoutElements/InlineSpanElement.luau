-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local Parent = script:FindFirstAncestor("Components").Parent
local Parent1 = Parent.Parent
local ReactModule = require(Parent1.React)
local DashModule = require(Parent1.Dash)
local InlineElementTypeModule = require(Parent.Utils.InlineElementType)
local _ = require(Parent.Components.InlineLayout.InlineLayoutElements.RenderableInlineElement)
local HardBreakElementModule = require(Parent.Components.InlineLayout.InlineLayoutElements.HardBreakElement)
local IsInlineElementModule = require(Parent.Utils.isInlineElement)
local RenderInMeasuredFrameModule = require(Parent.Utils.renderInMeasuredFrame)
local Module = {}
Module.__index = Module
Module.__type = InlineElementTypeModule

local function getSplitPoint(Elements, p1: number)
	local Total = 0
	
	for i, Element in Elements do
		local Width: number = Element:getWidth()
		
		if p1 < Total + Width then
			return i, p1 - Total
		end
		Total += Width
	end
	return -1, -1
end

local function handleSplitTrailingElement(p2, p3, Text: string, p4, p5, p6)
	local v1 = nil
	
	if p5 then
		return v1, Text
	elseif Text.canForceSplit and p6 then
		local Parts, Parts2 = Text:split(p4, true)
		
		return Parts, Parts2
	else
		v1 = p2
		
		return v1, p3
	end
end

function Module.new(WrapperElement, WrapperElementProps, Elements, StartingIndex)
	-- upvalues: Module (copy), IsInlineElementModule (copy), HardBreakElementModule (copy)
	local Meta = setmetatable({}, Module)
	Meta.WrapperElement = WrapperElement
	Meta.wrapperElementProps = WrapperElementProps
	Meta.Elements = {}
	Meta.startingIndex = StartingIndex or 1
	
	for _, Element in Elements do
		if IsInlineElementModule(Element) and Element ~= HardBreakElementModule then
			table.insert(Meta.Elements, Element)
		else
			warn("InlineSpanElement: invalid element provided. Only non inline elements, excluding HardBreakElement, are allowed.")
		end
	end
	if #Meta.Elements == 0 then
		warn("InlineSpanElement: no elements provided")
	end
	Meta.canForceSplit = #Meta.Elements > 0 and Meta.Elements[#Meta.Elements].canForceSplit
	
	return Meta
end

function Module:getWidth()
	-- upvalues: DashModule (copy)
	return DashModule.sum(DashModule.map(self.Elements, function(p2)
		return p2:getWidth()
	end))
end

function Module:_splitChildAtIndex(p2, p3)
	local Parts, Parts2 = self.Elements[p2]:split(p3, false)
	
	return Parts, Parts2, Parts:getWidth() <= p3
end

function Module:split(p2, p3)
	-- upvalues: getSplitPoint (copy), Module (copy)
	local List = {}
	local Elements = {}
	local SplitPoint, SplitPoint2 = getSplitPoint(self.Elements, p2)
	
	if SplitPoint == -1 then
		return self, nil
	end
	local NewSplitPoint = SplitPoint + 1
	local SplitChildAtIndexResult, SplitChildAtIndexResult2, SplitChildAtIndexResult3 = self:_splitChildAtIndex(SplitPoint, SplitPoint2)
	
	if not SplitChildAtIndexResult3 then
		local Element: string = self.Elements[SplitPoint]
		local v1 = nil
		local Element1 = nil
		
		if SplitPoint > 1 then
			Element1 = Element
		elseif Element.canForceSplit and p3 then
			v1, Element1 = Element:split(SplitPoint2, true)
		else
			v1 = SplitChildAtIndexResult
			Element1 = SplitChildAtIndexResult2
		end
		SplitChildAtIndexResult = v1
		SplitChildAtIndexResult2 = Element1
	end
	if SplitPoint > 1 then
		table.move(self.Elements, 1, SplitPoint - 1, 1, List)
	end
	if SplitChildAtIndexResult then
		table.insert(List, SplitChildAtIndexResult)
		NewSplitPoint -= 1
	end
	if SplitChildAtIndexResult2 then
		table.insert(Elements, SplitChildAtIndexResult2)
	end
	if SplitPoint < #self.Elements then
		table.move(self.Elements, SplitPoint + 1, #self.Elements, #Elements + 1, Elements)
	end
	return Module.new(self.WrapperElement, self.wrapperElementProps, List, self.startingIndex), if #Elements > 0 then Module.new(self.WrapperElement, self.wrapperElementProps, Elements, NewSplitPoint) else nil
end

function Module:trimStart()
	-- upvalues: Module (copy)
	local TrimStartResult = nil
	for i, Element in self.Elements do
		TrimStartResult = if Element.trimStart then Element:trimStart() else Element
		
		if TrimStartResult == Element and i == 1 then
			return self
		elseif TrimStartResult ~= nil then
			local List = { TrimStartResult }
			table.move(self.Elements, i + 1, #self.Elements, 2, List)
			
			return Module.new(self.WrapperElement, self.wrapperElementProps, List, self.startingIndex + i - 1)
		end
	end
	return nil
end

function Module:render(Id, LayoutOrder)
	-- upvalues: DashModule (copy), RenderInMeasuredFrameModule (copy), ReactModule (copy)
	local MapResult = DashModule.map(self.Elements, function(p2, LayoutOrder)
		-- upvalues: RenderInMeasuredFrameModule (upval), Id (copy), self (copy)
		return RenderInMeasuredFrameModule(p2:render(`{Id}-{self.startingIndex + LayoutOrder - 1}`, LayoutOrder), p2:getWidth(), LayoutOrder)
	end)
	
	return ReactModule.createElement(self.WrapperElement, DashModule.join(self.wrapperElementProps, { id = Id, LayoutOrder = LayoutOrder }), MapResult)
end

return Module