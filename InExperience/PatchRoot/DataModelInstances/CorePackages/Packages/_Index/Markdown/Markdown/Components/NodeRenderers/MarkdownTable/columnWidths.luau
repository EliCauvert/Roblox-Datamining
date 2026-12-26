-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local DashModule = require(Parent.Dash)
local InlineLayoutModule = require(Parent.InlineLayout)
local GetRowContextModule = require(script.Parent.getRowContext)
local MergeContextsModule = require(Markdown.Utils.mergeContexts)
local _ = require(Markdown.Types)
local HardBreakElement = InlineLayoutModule.Components.InlineLayoutElements.HardBreakElement
local IsInlineElement = InlineLayoutModule.Utils.isInlineElement

local function measureUnwrappedWidth(FilterResult): number
	-- upvalues: HardBreakElement (copy)
	local Value = 0
	local NewWidth = 0
	
	for _, Value1 in FilterResult do
		if Value1 == HardBreakElement then
			NewWidth = 0
		else
			NewWidth += Value1:getWidth()
			Value = math.max(Value, NewWidth)
		end
	end
	return (math.ceil(Value))
end

local function getStyleKey(p1)
	-- upvalues: DashModule (copy)
	return DashModule.pretty({
		textStyles = p1.textStyles,
		codeStyles = p1.codeStyles,
		linkStyles = p1.linkStyles,
		imageStyles = p1.imageStyles
	}, { depth = 4 })
end

local function getContentKey(p1): string
	-- upvalues: DashModule (copy), getContentKey (copy)
	local Text = p1.text or ""
	local Text1: string = `{p1.name}:{#Text}:{Text}`
	
	if p1.attributes then
		Text1 ..= DashModule.pretty(p1.attributes)
	end
	for _, Child in p1.children do
		Text1 ..= `({getContentKey(Child)})`
	end
	return Text1
end

return {
	MIN_COLUMN_CONTENT_WIDTH = 80,
	createWidthCache = function()
		return { styleKey = "", cellWidths = {} }
	end,
	measureColumnContentWidths = function(p2, p3, WidthCache)
		-- upvalues: getStyleKey (copy), MergeContextsModule (copy), GetRowContextModule (copy), getContentKey (copy), DashModule (copy), measureUnwrappedWidth (copy), IsInlineElement (copy)
		local StyleKey = getStyleKey(p3)
		local CellWidths = if WidthCache.styleKey == StyleKey then WidthCache.cellWidths else {}
		local CellWidths1 = {}
		local Largests = {}
		
		for _, Child in p2.children do
			local MergeContextsModuleResult = MergeContextsModule(GetRowContextModule(Child, p3), { isInline = true })
			
			for i, Child1 in Child.children do
				local Text = Child.name .. getContentKey(Child1)
				local CellWidth = CellWidths1[Text] or CellWidths[Text]
				
				if not CellWidth then
					local ProcessChildrenResult = MergeContextsModuleResult.processChildren(Child1, MergeContextsModuleResult)
					local RecycledInlineLayout = MergeContextsModuleResult.recycledInlineLayout
					CellWidth = if RecycledInlineLayout then RecycledInlineLayout.measureNaturalWidth(DashModule.filter(ProcessChildrenResult, RecycledInlineLayout.isElement)) else measureUnwrappedWidth(DashModule.filter(ProcessChildrenResult, IsInlineElement))
				end
				CellWidths1[Text] = CellWidth
				Largests[i] = math.max(Largests[i] or 0, CellWidth)
			end
		end
		WidthCache.styleKey = StyleKey
		WidthCache.cellWidths = CellWidths1
		
		return Largests
	end,
	computeColumnWidths = function(List, A: number, B: number)
		-- upvalues: DashModule (copy)
		local T = {}
		local NewSmallests = {}
		local Total = 0
		local Total1 = 0
		
		for i, Value in List do
			T[i] = Value + B
			NewSmallests[i] = math.min(Value, 80) + B
			Total += T[i]
			Total1 += NewSmallests[i]
		end
		if Total <= A then
			return T
		elseif A <= Total1 then
			return NewSmallests
		else
			local TotalRatio = (A - Total1) / (Total - Total1)
			
			return DashModule.map(NewSmallests, function(p4, p5): number
				-- upvalues: T (copy), TotalRatio (copy)
				return (math.floor(p4 + (T[p5] - p4) * TotalRatio))
			end)
		end
	end,
	fillUnmeasuredColumns = function(Tbl, p4)
		if p4 <= #Tbl then
			return Tbl
		end
		local Copy = table.clone(Tbl)
		
		for i = #Tbl + 1, p4 do
			Copy[i] = 80
		end
		return Copy
	end
}