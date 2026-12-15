local Markdown = script:FindFirstAncestor("Markdown")
local _ = require(script.Parent.AdapterTypes)
local ChildrenModule = require(script.Parent.Children)
local _ = require(script.Parent.Engine)
local ListMarkersModule = require(script.Parent.ListMarkers)
local TableAlignmentModule = require(Markdown.Enums.TableAlignment)
local TableKindModule = require(script.Parent.Tables.TableKind)
local _ = require(Markdown.Types)
local Alignment = require(Markdown.Parent.CommonMark).Ext.Gfm.Tables.TableCell.Alignment
local config = {
	[Alignment.LEFT] = TableAlignmentModule.Left,
	[Alignment.CENTER] = TableAlignmentModule.Center,
	[Alignment.RIGHT] = TableAlignmentModule.Right
}

local function _(Url, Title)
	return if Url == nil and Title == nil then nil else { url = Url, title = Title }
end

local function appendListItems(Removed, List, p1)
	-- upvalues: ListMarkersModule (copy), ChildrenModule (copy)
	local List1 = Removed.list
	local Out = Removed.out
	local NoTight = not List1.tight
	
	if NoTight and Removed.splitParent == nil then
		p1:gap("LooseList", List1)
	end
	local SplitParent = if NoTight then Removed.splitParent else nil
	local BulletPrefixResult = ListMarkersModule.bulletPrefix(List1)
	local StartNumberResult = ListMarkersModule.startNumber(List1)
	local v1 = nil
	
	local function appendItem()
		-- upvalues: SplitParent (copy), v1 (ref), Out (ref), p1 (copy), StartNumberResult (ref), BulletPrefixResult (copy), ListMarkersModule (upval)
		if SplitParent ~= nil and v1 ~= nil then
			Out = p1:append(SplitParent, "LIST")
		end
		local BulletPrefixResult1 = if StartNumberResult == nil then BulletPrefixResult else ListMarkersModule.orderedPrefix(StartNumberResult)
		
		if StartNumberResult ~= nil then
			StartNumberResult += 1
		end
		local LISTITEM = p1:append(Out, "LIST_ITEM", { prefix = BulletPrefixResult1 })
		v1 = LISTITEM
		
		return LISTITEM
	end
	local Block1 = nil
	
	for _, value in p1:_units(List1, true) do
		local Block = value.block
		
		if Block == nil or Block.kind ~= "ListItem" then
			p1:_flattenUnits({ value }, v1 or appendItem())
			continue
		end
		local AppendItemResult = appendItem()
		local UnitsResult = p1:_units(Block, false)
		Block1 = nil
		
		for _, value1 in UnitsResult do
			if ChildrenModule.isList(value1) then
				Block1 = value1.block
				break
			end
		end
		p1:_flattenUnits(UnitsResult, AppendItemResult, { gap = "ListItemBlocks", except = Block1 }, Block)
		
		if Block1 ~= nil then
			table.insert(List, { list = Block1, out = p1:append(Out, "LIST") })
		end
	end
end

return {
	list = function(p2)
		-- upvalues: appendListItems (copy)
		local v2: boolean = p2 == nil or p2.splitLooseTopLevel ~= false
		
		return function(List, p3)
			-- upvalues: v2 (copy), appendListItems (upval)
			local List1 = {
				{
					list = List,
					out = p3:block("LIST"),
					splitParent = if v2 and p3.depth == 0 then p3.parent else nil
				}
			}
			while #List1 > 0 do
				appendListItems(table.remove(List1), List1, p3)
			end
		end
	end,
	quote = function(p3)
		local Flatten = if p3 == nil then "flatten" else p3.nested or "flatten"
		
		if Flatten ~= "flatten" and Flatten ~= "drop" then
			error(`Rules.quote's nested must be "flatten" or "drop", not {Flatten}`)
		end
		local Frozen = if Flatten == "drop" then table.freeze({ BlockQuote = true }) else nil
		
		return function(p4, p5)
			-- upvalues: Frozen (copy)
			p5:flatten(p4, p5:block("QUOTE"), { gap = "QuoteBlocks", drop = Frozen })
		end
	end,
	codeBlock = function()
		return function(p3, p4)
			local Info = if p3.kind == "FencedCodeBlock" then p3.info else nil
			local v3 = nil
			
			if Info ~= nil and Info ~= "" then
				local FoundAt: number? = string.find(Info, " ", 1, true)
				v3 = {
					language = if FoundAt then string.sub(Info, 1, FoundAt - 1) else Info
				}
			end
			local CODEBLOCK = p4:block("CODE_BLOCK", v3)
			local Literal = p3.literal or ""
			
			if string.sub(Literal, -1) == "\n" then
				Literal = string.sub(Literal, 1, -2)
			end
			CODEBLOCK.text = Literal
		end
	end,
	divider = function()
		return function(_, p3)
			p3:block("DIVIDER")
		end
	end,
	tableBlock = function(p3)
		-- upvalues: TableKindModule (copy), config (copy)
		return function(p4, p5)
			-- upvalues: TableKindModule (upval), p3 (copy), config (upval)
			local TABLE = p5:block("TABLE")
			local Count = 0
			
			for i in p5:childrenOf(p4) do
				local TABLEHEADER: string = if i.kind == TableKindModule.TableHead then "TABLE_HEADER" else "TABLE_ROW"
				for i1 in p5:childrenOf(i) do
					Count += 1
					
					if p3 ~= nil and p3 < Count then
						error(`Aborting parsing because maximum number of table rows reached (maxCells = {p3})`, 0)
					end
					local AppendResult = p5:append(TABLE, TABLEHEADER)
					
					for i2 in p5:childrenOf(i1) do
						local Alignment = i2.alignment
						p5:adaptInlinesOf(i2, p5:append(AppendResult, "TABLE_CELL", if Alignment == nil then nil else { alignment = config[Alignment] }))
					end
				end
			end
		end
	end,
	htmlBlock = function()
		return function(p6, p7)
			local PARAGRAPH = p7:block("PARAGRAPH")
			local Literal = p6.literal
			
			if Literal ~= nil and Literal ~= "" then
				p7:append(PARAGRAPH, "TEXT").text = Literal
			end
		end
	end,
	code = function()
		return function(p6, p7)
			local STYLEDTEXT = p7:append(p7.parent, "STYLED_TEXT", { style = "INLINE_CODE" })
			local Literal = p6.literal
			
			if Literal ~= nil and Literal ~= "" then
				p7:append(STYLEDTEXT, "TEXT").text = Literal
			end
		end
	end,
	hardLineBreak = function()
		return function(_, p6)
			p6:append(p6.parent, "BREAK")
		end
	end,
	link = function()
		return function(p6, p7)
			local Destination = p6.destination
			local Title = p6.title
			p7:adaptInlinesOf(p6, (p7:append(p7.parent, "LINK", if Destination == nil and Title == nil then nil else { url = Destination, title = Title })))
		end
	end,
	image = function()
		return function(p6, p7)
			local Destination = p6.destination
			local Title = p6.title
			p7:append(p7.parent, "IMAGE", if Destination == nil and Title == nil then nil else { url = Destination, title = Title }).text = p7:plainText(p6)
		end
	end
}