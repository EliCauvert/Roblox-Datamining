-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 11.2ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local ChildrenModule = require(script.Parent.Children)
local _ = require(Parent.CommonMark)
local ListMarkersModule = require(script.Parent.ListMarkers)
local PlainTextModule = require(script.Parent.PlainText)
local _ = require(script.Parent.Registry)
local RendererNodesModule = require(script.Parent.RendererNodes)
local TableKindModule = require(script.Parent.Tables.TableKind)
local _ = require(Markdown.Types)
local Frozen = table.freeze({})

local function codeLines(p1)
	local Text = p1 or ""
	
	if string.sub(Text, -1) == "\n" then
		Text = string.sub(Text, 1, -2)
	end
	return string.split(Text, "\n")
end

local function tableRows(Registry, Block)
	-- upvalues: PlainTextModule (copy)
	local List = {}
	local FirstChild = Block:getFirstChild()
	while FirstChild ~= nil do
		local FirstChild1 = FirstChild:getFirstChild()
		while FirstChild1 ~= nil do
			local List1 = {}
			local Enabled = false
			local FirstChild2 = FirstChild1:getFirstChild()
			while FirstChild2 ~= nil do
				local Replaced = string.gsub(PlainTextModule(Registry, FirstChild2), "\n", " ")
				Enabled = Enabled or Replaced ~= ""
				table.insert(List1, (string.gsub(Replaced, "|", "\\|")))
				FirstChild2 = FirstChild2:getNext()
			end
			if Enabled then
				table.insert(List, table.concat(List1, " | "))
			end
			FirstChild1 = FirstChild1:getNext()
		end
		FirstChild = FirstChild:getNext()
	end
	return List
end

local function pushInOrder(List, p1) --[[ Line: 96 | Recovered 3 calls inlined by the compiler ]]
	for i = #p1, 1, -1 do
		table.insert(List, p1[i])
	end
end

local function beginLine(p2, Removed)
	-- upvalues: RendererNodesModule (copy)
	local Out = p2._out
	local Data = {
		contentStart = 0,
		entry = Removed,
		mark = #Out.children,
		startedBefore = p2._startedLine
	}
	
	if p2._startedLine then
		RendererNodesModule.append(Out, "BREAK")
		
		if Removed.separator == "paragraph" then
			RendererNodesModule.append(Out, "BREAK")
		end
	end
	p2._startedLine = true
	
	if Removed.prefix ~= nil then
		RendererNodesModule.appendText(Out, Removed.prefix)
	end
	Data.contentStart = if Removed.prefix == nil then #Out.children else Data.mark
	
	return Data
end

local function endLine(p2, OpenLine) --[[ Line: 134 | Recovered 8 calls inlined by the compiler ]]
	local Children = p2._out.children
	
	if OpenLine.contentStart < #Children then
		p2._drew[OpenLine.entry.top] = true
		
		return
	end
	for i = #Children, OpenLine.mark + 1, -1 do
		Children[i] = nil
	end
	p2._startedLine = OpenLine.startedBefore
end

return {
	start = function(_units, _out, _registry, p3)
		-- upvalues: Frozen (copy), pushInOrder (copy)
		local _stack = {}
		local List = {}
		
		for Top, Unit in _units do
			table.insert(List, {
				separator = "paragraph",
				level = 0,
				unit = Unit,
				top = Top
			})
		end
		pushInOrder(_stack, List)
		return {
			_openLine = nil,
			_units = _units,
			_out = _out,
			_registry = _registry,
			_drop = p3 or Frozen,
			_stack = _stack,
			_startedLine = #_out.children > 0,
			_drew = {}
		}
	end,
	resume = function(p4)
		-- upvalues: beginLine (copy), RendererNodesModule (copy), TableKindModule (copy), tableRows (copy), ListMarkersModule (copy), ChildrenModule (copy), pushInOrder (copy), endLine (copy)
		local OpenLine = p4._openLine
		
		if OpenLine ~= nil then
			p4._openLine = nil
			endLine(p4, OpenLine)
		end
		local Out = p4._out
		local Stack = p4._stack
		local Removed = nil
		local Block = nil
		while #Stack > 0 do
			Removed = table.remove(Stack)
			Block = Removed.unit.block
			local Kind = if Block == nil then nil else Block.kind
			
			if Block == nil then
				p4._openLine = beginLine(p4, Removed)
				
				return Removed.unit.inlines or {}, nil
			end
			if p4._drop[Block.kind] then continue end
			if Kind == "Paragraph" or Kind == "Heading" then
				p4._openLine = beginLine(p4, Removed)
				
				return nil, Block
			end
			if Kind == "FencedCodeBlock" or Kind == "IndentedCodeBlock" then
				local BeginLineResult = beginLine(p4, Removed)
				local Literal = Block.literal or ""
				
				if string.sub(Literal, -1) == "\n" then
					Literal = string.sub(Literal, 1, -2)
				end
				for i, Value in string.split(Literal, "\n") do
					if i > 1 then
						RendererNodesModule.append(Out, "BREAK")
					end
					if Value ~= "" then
						RendererNodesModule.appendText(Out, Value)
					end
				end
				endLine(p4, BeginLineResult)
			elseif Kind == "HtmlBlock" then
				local BeginLineResult = beginLine(p4, Removed)
				local Literal = Block.literal
				
				if Literal ~= nil and Literal ~= "" then
					RendererNodesModule.appendText(Out, Literal)
				end
				endLine(p4, BeginLineResult)
			elseif Kind == TableKindModule.TableBlock then
				local Removed1 = Removed
				local Flag = false
				
				for _, Value in tableRows(p4._registry, Block) do
					local BeginLineResult = beginLine(p4, Removed1)
					RendererNodesModule.appendText(Out, Value)
					endLine(p4, BeginLineResult)
					if not Flag then
						Flag = true
						Removed1 = table.clone(Removed)
						Removed1.separator = "line"
						Removed1.prefix = nil
					end
				end
				if Flag then continue end
				local BeginLineResult = beginLine(p4, Removed)
				endLine(p4, BeginLineResult)
			elseif Kind == "ThematicBreak" then
				local BeginLineResult = beginLine(p4, Removed)
				RendererNodesModule.appendText(Out, "---")
				endLine(p4, BeginLineResult)
			elseif Kind == "BulletList" or Kind == "OrderedList" then
				local Separator = Removed.separator
				
				if Removed.prefix ~= nil then
					local BeginLineResult = beginLine(p4, Removed)
					endLine(p4, BeginLineResult)
					Separator = "line"
				end
				local Repeated = string.rep("  ", Removed.level)
				local BulletPrefixResult = ListMarkersModule.bulletPrefix(Block)
				local StartNumberResult = ListMarkersModule.startNumber(Block)
				local List = {}
				
				for _, Unit in ChildrenModule.units(Block, p4._registry, true) do
					local Prefix: string? = nil
					
					if Unit.block ~= nil and Unit.block.kind == "ListItem" then
						if StartNumberResult == nil then
							Prefix = Repeated .. BulletPrefixResult
						else
							Prefix = `{Repeated}{ListMarkersModule.orderedPrefix(StartNumberResult)}. `
							StartNumberResult += 1
						end
					end
					table.insert(List, {
						unit = Unit,
						separator = if #List == 0 then Separator else "line",
						prefix = Prefix,
						level = Removed.level,
						top = Removed.top
					})
				end
				pushInOrder(Stack, List)
			else
				local UnitsResult = ChildrenModule.units(Block, p4._registry, false)
				
				if #UnitsResult == 0 then
					local BeginLineResult = beginLine(p4, Removed)
					endLine(p4, BeginLineResult)
				end
				local NewLevel = if Kind == "ListItem" then Removed.level + 1 else Removed.level
				local Line: string = if Kind == "ListItem" then "line" else "paragraph"
				local List = {}
				
				for i1, Unit in UnitsResult do
					table.insert(List, {
						unit = Unit,
						separator = if i1 == 1 then Removed.separator else Line,
						prefix = if i1 == 1 then Removed.prefix else nil,
						level = NewLevel,
						top = Removed.top
					})
				end
				pushInOrder(Stack, List)
			end
		end
		return nil, nil
	end,
	drawnUnits = function(p5)
		local List = {}
		
		for i, Unit in p5._units do
			if p5._drew[i] then
				table.insert(List, Unit)
			end
		end
		return List
	end
}