-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.3ms ]]

local Markdown = script:FindFirstAncestor("Markdown")
local Parent = Markdown.Parent
local _ = require(script.Parent.AdapterTypes)
local ChildrenModule = require(script.Parent.Children)
local _ = require(Parent.CommonMark)
local FlattenBlocksModule = require(script.Parent.FlattenBlocks)
local PassesModule = require(script.Parent.Passes)
local PlainTextModule = require(script.Parent.PlainText)
local _ = require(script.Parent.Registry)
local RendererNodesModule = require(script.Parent.RendererNodes)
local _ = require(Markdown.Types)

local function newToken(Run) --[[ Line: 90 | Recovered 7 calls inlined by the compiler ]]
	Run.lastToken += 1
	
	return Run.lastToken
end

local function append(Run, Into, As, AttributesResult)
	-- upvalues: RendererNodesModule (copy), PassesModule (copy)
	local AppendResult = RendererNodesModule.append(Into, As, AttributesResult)
	
	if not RendererNodesModule.isInline(AppendResult) then
		Run.depths[AppendResult] = (Run.depths[Into] or 0) + 1
		
		if PassesModule.isDroppable(As) then
			Run.droppable[AppendResult] = Into
		end
	end
	return AppendResult
end

local function emitText(Run, Into, TextResult, LastTextToken)
	-- upvalues: RendererNodesModule (copy)
	if TextResult == "" then return end
	local LastText = Run.lastText
	
	if LastText ~= nil and Run.lastTextToken == LastTextToken and Run.registry.passes.mergeText then
		local Children = Into.children
		
		if Children[#Children] == LastText then
			local TextPart = Run.textParts[LastText]
			
			if TextPart == nil then
				Run.textParts[LastText] = { LastText.text, TextResult }
				
				return
			else
				table.insert(TextPart, TextResult)
				
				return
			end
		end
	end
	Run.lastText = RendererNodesModule.appendText(Into, TextResult)
	Run.lastTextToken = LastTextToken
end

local function inlineChainFrame(Cursor, Into, Token, Depth)
	return {
		kind = "inlines",
		index = 0,
		into = Into,
		cursor = Cursor,
		token = Token,
		depth = Depth
	}
end

local function hasBlockChild(Node): boolean --[[ Line: 134 | Recovered 1 call inlined by the compiler ]]
	local FirstChild = Node:getFirstChild()
	while FirstChild ~= nil do
		if FirstChild.isBlock then
			return true
		end
		FirstChild = FirstChild:getNext()
	end
	return false
end

local function childrenFrame(Run, Node, Into, Token, Depth)
	-- upvalues: RendererNodesModule (copy), ChildrenModule (copy), hasBlockChild (copy), newToken (copy)
	if RendererNodesModule.holdsBlocks(Into) then
		return {
			kind = "units",
			index = 0,
			into = Into,
			units = ChildrenModule.units(Node, Run.registry, false)
		}
	end
	if not RendererNodesModule.isInline(Into) then
		local HasBlockChild: boolean = hasBlockChild(Node)
		if HasBlockChild then
			return {
				kind = "flatten",
				index = 0,
				into = Into,
				node = Node,
				inlineOnly = Run.registry.blockInText == "drop"
			}
		end
	end
	local FirstChild = Node:getFirstChild()
	local Token1 = Token
	
	if not Token1 then
		Token1 = newToken(Run)
	end
	return {
		kind = "inlines",
		index = 0,
		into = Into,
		cursor = FirstChild,
		token = Token1,
		depth = Run.depths[Into] or Depth
	}
end

local Module = {}
Module.__index = Module

local function newContext(_run, Parent, _token, Depth) --[[ Line: 196 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Module (copy)
	return (setmetatable({
		_pending = nil,
		_closed = false,
		parent = Parent,
		depth = Depth,
		isFirstTopLevel = Parent == _run.root and #Parent.children == 0,
		options = _run.options,
		_run = _run,
		_token = _token
	}, Module))
end

local function schedule(p1, p2)
	if p1._closed then
		error("An adapter context schedules work only while its handler runs")
	end
	local Pending = p1._pending
	
	if Pending == nil then
		p1._pending = { p2 }
	else
		table.insert(Pending, p2)
	end
end

local function tokenOf(p1)
	-- upvalues: newToken (copy)
	local Token = p1._token
	
	if Token == nil then
		local Run = p1._run
		local Token1 = newToken(Run)
		p1._token = Token1
		
		return Token1
	else
		return Token
	end
end

function Module.block(p1, p2, p3)
	-- upvalues: append (copy)
	return (append(p1._run, p1.parent, p2, p3))
end

function Module.append(p1, p2, p3, p4)
	-- upvalues: append (copy)
	return (append(p1._run, p2, p3, p4))
end

function Module.text(p1, p2)
	-- upvalues: RendererNodesModule (copy), emitText (copy), newToken (copy)
	if RendererNodesModule.holdsBlocks(p1.parent) then
		error(`ctx:text needs an inline target, not {p1.parent.name}`)
	end
	local Run = p1._run
	local Parent = p1.parent
	local Token = p1._token
	local LastTextToken = nil
	
	if Token == nil then
		local Run1 = p1._run
		local Token1 = newToken(Run1)
		p1._token = Token1
		LastTextToken = Token1
	else
		LastTextToken = Token
	end
	emitText(Run, Parent, p2, LastTextToken)
end

function Module.adaptChildrenOf(p1, Node, p2)
	-- upvalues: childrenFrame (copy)
	local ChildrenFrameResult = childrenFrame(p1._run, Node, p2 or p1.parent, p1._token, p1.depth)
	
	if p1._closed then
		error("An adapter context schedules work only while its handler runs")
	end
	local Pending = p1._pending
	
	if Pending == nil then
		p1._pending = { ChildrenFrameResult }
	else
		table.insert(Pending, ChildrenFrameResult)
	end
end

function Module.adaptInlinesOf(p1, p2, Into)
	-- upvalues: newToken (copy)
	local FirstChild = p2:getFirstChild()
	local Token = p1._token
	local Token1 = nil
	
	if Token == nil then
		local Run = p1._run
		local Token2 = newToken(Run)
		p1._token = Token2
		Token1 = Token2
	else
		Token1 = Token
	end
	local InlinesInfo = {
		kind = "inlines",
		index = 0,
		into = Into,
		cursor = FirstChild,
		token = Token1,
		depth = p1._run.depths[Into] or p1.depth
	}
	
	if p1._closed then
		error("An adapter context schedules work only while its handler runs")
	end
	local Pending = p1._pending
	
	if Pending == nil then
		p1._pending = { InlinesInfo }
	else
		table.insert(Pending, InlinesInfo)
	end
end

function Module.flatten(p1, Node, Into, Options)
	local FlattenInfo = {
		kind = "flatten",
		index = 0,
		into = Into,
		node = Node,
		options = Options
	}
	
	if p1._closed then
		error("An adapter context schedules work only while its handler runs")
	end
	local Pending = p1._pending
	
	if Pending == nil then
		p1._pending = { FlattenInfo }
	else
		table.insert(Pending, FlattenInfo)
	end
end

function Module:childrenOf(p1)
	local FirstChild = p1:getFirstChild()
	
	return function()
		-- upvalues: FirstChild (ref)
		local FirstChild1 = FirstChild
		
		if FirstChild1 ~= nil then
			FirstChild = FirstChild1:getNext()
		end
		return FirstChild1
	end
end

function Module.plainText(p1, p2)
	-- upvalues: PlainTextModule (copy)
	return PlainTextModule(p1._run.registry, p2)
end

function Module.gap(p1, Kind, Node)
	table.insert(p1._run.gaps, { kind = Kind, node = Node })
end

function Module._units(p1, p2, p3)
	-- upvalues: ChildrenModule (copy)
	return ChildrenModule.units(p2, p1._run.registry, p3)
end

function Module._flattenUnits(p1, Units, Into, Options, Node)
	local FlattenInfo = {
		kind = "flatten",
		index = 0,
		into = Into,
		units = Units,
		options = Options,
		node = Node
	}
	
	if p1._closed then
		error("An adapter context schedules work only while its handler runs")
	end
	local Pending = p1._pending
	
	if Pending == nil then
		p1._pending = { FlattenInfo }
	else
		table.insert(Pending, FlattenInfo)
	end
end

local function callHandler(Run, Callback: (any, any) -> (), Block, Into, Token, Depth)
	-- upvalues: Module (copy), newContext (copy)
	local Context = newContext(Run, Into, Token, Depth)
	Callback(Block, Context)
	Context._closed = true
	local Pending = Context._pending
	
	if Pending ~= nil then
		for i = #Pending, 1, -1 do
			table.insert(Run.stack, Pending[i])
		end
	end
end

local function adaptUnit(p1, Unit, Into)
	-- upvalues: append (copy), childrenFrame (copy), callHandler (copy), newToken (copy)
	local Block = Unit.block
	
	if Block == nil then
		local Paragraph = append(p1, Into, "PARAGRAPH")
		local Stack = p1.stack
		local Inlines = Unit.inlines
		table.insert(Stack, {
			kind = "inlines",
			index = 0,
			into = Paragraph,
			list = Inlines,
			token = newToken(p1),
			depth = p1.depths[Paragraph]
		})
		
		return
	end
	local Registry = p1.registry
	local BlockEntry = Registry.block[Block.kind] or Registry.unknownBlock
	
	if BlockEntry.form == "as" then
		local AttributesResult = if BlockEntry.attributes == nil then nil else BlockEntry.attributes(Block)
		local AppendResult = append(p1, Into, BlockEntry.as, AttributesResult)
		table.insert(p1.stack, (childrenFrame(p1, Block, AppendResult, nil, p1.depths[AppendResult])))
	elseif BlockEntry.form == "handler" then
		callHandler(p1, BlockEntry.handler, Block, Into, nil, p1.depths[Into] or 0)
	end
end

local function adaptInline(p1, Cursor, InlinesInfo)
	-- upvalues: emitText (copy), append (copy), callHandler (copy)
	local Registry = p1.registry
	local InlineEntry = Registry.inline[Cursor.kind] or Registry.unknownInline
	local Form = InlineEntry.form
	local Into = InlinesInfo.into
	local Token = InlinesInfo.token
	
	if Form == "text" then
		emitText(p1, Into, InlineEntry.text(Cursor), Token)
		
		return
	end
	if Form == "style" then
		local StyledText = append(p1, Into, "STYLED_TEXT", { style = InlineEntry.style })
		local FirstChild = Cursor:getFirstChild()
		
		if FirstChild ~= nil then
			table.insert(p1.stack, {
				kind = "inlines",
				index = 0,
				into = StyledText,
				cursor = FirstChild,
				token = Token,
				depth = InlinesInfo.depth
			})
		end
	elseif Form == "children" then
		local FirstChild = Cursor:getFirstChild()
		
		if FirstChild ~= nil then
			table.insert(p1.stack, {
				kind = "inlines",
				index = 0,
				into = Into,
				cursor = FirstChild,
				token = Token,
				depth = InlinesInfo.depth
			})
		end
	elseif Form == "handler" then
		callHandler(p1, InlineEntry.handler, Cursor, Into, Token, InlinesInfo.depth)
	end
end

local Frozen = table.freeze({})

local function startFlatten(p1, FlattenInfo)
	-- upvalues: Frozen (copy), ChildrenModule (copy), FlattenBlocksModule (copy)
	local Options = FlattenInfo.options or Frozen
	local Units = FlattenInfo.units or ChildrenModule.units(FlattenInfo.node, p1.registry, false)
	local Except = Options.except
	local Units1 = Units
	
	if Except ~= nil or FlattenInfo.inlineOnly then
		local List = {}
		local AfterExcept = {}
		local Flag = false
		
		for _, Unit in Units do
			if Except ~= nil and Unit.block == Except then
				Flag = true
			elseif not FlattenInfo.inlineOnly or Unit.block == nil then
				table.insert(List, Unit)
				AfterExcept[Unit] = Flag
			end
		end
		Units1 = List
		FlattenInfo.afterExcept = AfterExcept
	end
	FlattenInfo.flattening = FlattenBlocksModule.start(Units1, FlattenInfo.into, p1.registry, Options.drop)
end

local function finishFlatten(p2, FlattenInfo)
	-- upvalues: Frozen (copy), FlattenBlocksModule (copy), ChildrenModule (copy)
	local Gap = (FlattenInfo.options or Frozen).gap
	
	if Gap == nil then return end
	local DrawnUnitsResult = FlattenBlocksModule.drawnUnits(FlattenInfo.flattening)
	local Enabled: boolean = #DrawnUnitsResult > 1 or #DrawnUnitsResult == 1 and not ChildrenModule.isParagraphLike(DrawnUnitsResult[1])
	local AfterExcept = FlattenInfo.afterExcept
	
	if AfterExcept ~= nil then
		for _, Value in DrawnUnitsResult do
			Enabled = Enabled or AfterExcept[Value] == true
		end
	end
	if Enabled then
		table.insert(p2.gaps, { kind = Gap, node = FlattenInfo.node })
	end
end

local function stepFlatten(p3, p4)
	-- upvalues: startFlatten (copy), FlattenBlocksModule (copy), finishFlatten (copy), newToken (copy)
	if p4.flattening == nil then
		startFlatten(p3, p4)
	end
	local ResumeResult, ResumeResult2 = FlattenBlocksModule.resume(p4.flattening)
	
	if ResumeResult == nil and ResumeResult2 == nil then
		table.remove(p3.stack)
		finishFlatten(p3, p4)
		
		return
	end
	local Into = p4.into
	local Depth = p3.depths[Into] or 0
	
	if ResumeResult == nil then
		local Stack = p3.stack
		local FirstChild = ResumeResult2:getFirstChild()
		table.insert(Stack, {
			kind = "inlines",
			index = 0,
			into = Into,
			cursor = FirstChild,
			token = newToken(p3),
			depth = Depth
		})
	else
		local Stack = p3.stack
		table.insert(Stack, {
			kind = "inlines",
			index = 0,
			into = Into,
			list = ResumeResult,
			token = newToken(p3),
			depth = Depth
		})
	end
end

local function drain(p3)
	-- upvalues: adaptUnit (copy), adaptInline (copy), stepFlatten (copy)
	local Stack = p3.stack
	while #Stack > 0 do
		local StackEntry = Stack[#Stack]
		local Kind = StackEntry.kind
		
		if Kind == "units" then
			StackEntry.index += 1
			local Unit = StackEntry.units[StackEntry.index]
			
			if Unit == nil then
				table.remove(Stack)
			else
				adaptUnit(p3, Unit, StackEntry.into)
			end
		else
			if Kind ~= "inlines" then
				stepFlatten(p3, StackEntry)
				continue
			end
			local List = StackEntry.list
			local Item = nil
			
			if List == nil then
				Item = StackEntry.cursor
				
				if Item ~= nil then
					StackEntry.cursor = Item:getNext()
				end
			else
				StackEntry.index += 1
				Item = List[StackEntry.index]
			end
			if Item == nil then
				Stack[#Stack] = nil
			else
				adaptInline(p3, Item, StackEntry)
			end
		end
	end
end

local Frozen1 = table.freeze({})

return {
	adapt = function(Registry, Node, p4)
		-- upvalues: RendererNodesModule (copy), Frozen1 (copy), childrenFrame (copy), drain (copy), PassesModule (copy)
		local Root = RendererNodesModule.create("ROOT")
		Root.index = 1
		Root.offset = 1
		local Data = {
			lastText = nil,
			lastTextToken = 0,
			lastToken = 0,
			registry = Registry,
			root = Root,
			stack = {},
			gaps = {},
			options = p4 or Frozen1,
			textParts = {},
			droppable = {},
			depths = { [Root] = 0 }
		}
		table.insert(Data.stack, (childrenFrame(Data, Node, Root, nil, 0)))
		drain(Data)
		PassesModule.finish(Data.textParts, Data.droppable, Registry.passes)
		
		return Root, Data.gaps
	end
}