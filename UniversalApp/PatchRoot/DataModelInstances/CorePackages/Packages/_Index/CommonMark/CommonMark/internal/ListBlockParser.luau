-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParserModule = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinueModule = require(CommonMark.parser.block.BlockContinue)
local _ = require(CommonMark.parser.block.BlockParserFactory)
local BlockStartModule = require(CommonMark.parser.block.BlockStart)
local ListItemParserModule = require(CommonMark.internal.ListItemParser)
local _ = require(CommonMark.parser.block.MatchedBlockParser)
local _ = require(CommonMark.node.Node)
local NodesModule = require(CommonMark.node.Nodes)
local _ = require(CommonMark.parser.block.ParserState)
local ParsingModule = require(CommonMark.internal.util.Parsing)
local ByteFunction = string.byte
local CharFunction = string.char
local SubFunction = string.sub
local Meta = setmetatable({}, { __index = AbstractBlockParserModule })
Meta.__index = Meta

function Meta.new(_block)
	-- upvalues: Meta (copy)
	return (setmetatable({
		_hadBlankLine = false,
		_linesAfterBlank = 0,
		_block = _block
	}, Meta))
end

function Meta:isContainer(): boolean
	return true
end

function Meta:canContain(p1): boolean
	if p1.kind ~= "ListItem" then
		return false
	end
	if self._hadBlankLine and self._linesAfterBlank == 1 then
		self._block.tight = false
		self._hadBlankLine = false
	end
	return true
end

function Meta:getBlock()
	return self._block
end

function Meta:tryContinue(p1)
	-- upvalues: BlockContinueModule (copy)
	if p1:isBlank() then
		self._hadBlankLine = true
		self._linesAfterBlank = 0
	elseif self._hadBlankLine then
		self._linesAfterBlank += 1
	end
	return BlockContinueModule.atIndex(p1:getIndex())
end

local Module = {}
Module.__index = Module

function Module.new(ListBlock, ContentColumn)
	-- upvalues: Module (copy)
	return (setmetatable({ listBlock = ListBlock, contentColumn = ContentColumn }, Module))
end

local Module1 = {}
Module1.__index = Module1

function Module1.new(ListBlock, IndexAfterMarker)
	-- upvalues: Module1 (copy)
	return (setmetatable({
		listBlock = ListBlock,
		indexAfterMarker = IndexAfterMarker
	}, Module1))
end

local function isSpaceTabOrEnd(p1, p2: number): boolean --[[ Line: 132 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ByteFunction (copy)
	if p2 < #p1 then
		local ByteResult = ByteFunction(p1, p2 + 1)
		
		return ByteResult == 32 or ByteResult == 9
	else
		return true
	end
end

local function parseOrderedList(p1, p2: number)
	-- upvalues: ByteFunction (copy), SubFunction (copy), NodesModule (copy), CharFunction (copy), Module1 (copy), isSpaceTabOrEnd (copy)
	local Count = 0
	local ByteResult = nil
	
	for i = p2, #p1 - 1 do
		ByteResult = ByteFunction(p1, i + 1)
		
		if ByteResult >= 48 and ByteResult <= 57 then
			Count += 1
			
			if Count > 9 then
				return nil
			end
		else
			if ByteResult ~= 46 and ByteResult ~= 41 then
				return nil
			end
			if Count >= 1 then
				local NewI = i + 1
				local IsSpaceTabOrEnd: boolean = isSpaceTabOrEnd(p1, NewI)
				if IsSpaceTabOrEnd then
					local SubResult = SubFunction(p1, p2 + 1, i)
					local OrderedListResult = NodesModule.OrderedList()
					OrderedListResult.markerStartNumber = tonumber(SubResult)
					OrderedListResult.markerDelimiter = CharFunction(ByteResult)
					
					return Module1.new(OrderedListResult, i + 1)
				end
			end
			return nil
		end
	end
	return nil
end

local function parseListMarker(p3, p4: number)
	-- upvalues: ByteFunction (copy), NodesModule (copy), CharFunction (copy), Module1 (copy), parseOrderedList (copy), isSpaceTabOrEnd (copy)
	local ByteResult = ByteFunction(p3, p4 + 1)
	
	if ByteResult ~= 45 and ByteResult ~= 43 and ByteResult ~= 42 then
		return parseOrderedList(p3, p4)
	end
	local A = p4 + 1
	local IsSpaceTabOrEnd: boolean = isSpaceTabOrEnd(p3, A)
	if IsSpaceTabOrEnd then
		local BulletListResult = NodesModule.BulletList()
		BulletListResult.marker = CharFunction(ByteResult)
		
		return Module1.new(BulletListResult, p4 + 1)
	else
		return nil
	end
end

local function parseList(Content, NextNonSpaceIndex, NewColumn, Enabled)
	-- upvalues: parseListMarker (copy), ByteFunction (copy), ParsingModule (copy), Module (copy)
	local ParseListMarkerResult = parseListMarker(Content, NextNonSpaceIndex)
	
	if ParseListMarkerResult == nil then
		return nil
	end
	local ListBlock = ParseListMarkerResult.listBlock
	local IndexAfterMarker = ParseListMarkerResult.indexAfterMarker
	local NewNewColumn = NewColumn + (IndexAfterMarker - NextNonSpaceIndex)
	local NewColumnsToNextTabStopResult: number = NewNewColumn
	local Flag = false
	
	for i = IndexAfterMarker, #Content - 1 do
		local ByteResult = ByteFunction(Content, i + 1)
		
		if ByteResult == 9 then
			NewColumnsToNextTabStopResult += ParsingModule.columnsToNextTabStop(NewColumnsToNextTabStopResult)
		else
			if ByteResult ~= 32 then
				Flag = true
				break
			end
			NewColumnsToNextTabStopResult += 1
		end
	end
	if Enabled then
		if ListBlock.kind == "OrderedList" and ListBlock.markerStartNumber ~= 1 then
			return nil
		end
		if not Flag then
			return nil
		end
	end
	if not Flag or ParsingModule.CODE_BLOCK_INDENT < NewColumnsToNextTabStopResult - NewNewColumn then
		NewColumnsToNextTabStopResult = NewNewColumn + 1
	end
	return Module.new(ListBlock, NewColumnsToNextTabStopResult)
end

local function listsMatch(Block, ListBlock): boolean --[[ Line: 244 | Recovered 1 call inlined by the compiler ]]
	return if Block.kind == "BulletList" and ListBlock.kind == "BulletList" then Block.marker == ListBlock.marker else Block.kind == "OrderedList" and ListBlock.kind == "OrderedList" and Block.markerDelimiter == ListBlock.markerDelimiter
end

local Module2 = {}
Module2.__index = Module2

function Module2.new()
	-- upvalues: Module2 (copy)
	return (setmetatable({}, Module2))
end

function Module2:tryStart(p3, p4)
	-- upvalues: ParsingModule (copy), BlockStartModule (copy), parseList (copy), ListItemParserModule (copy), Meta (copy), listsMatch (copy)
	local MatchedBlockParser = p4:getMatchedBlockParser()
	local Indent = p3:getIndent()
	
	if ParsingModule.CODE_BLOCK_INDENT <= Indent then
		return BlockStartModule.none()
	end
	local NextNonSpaceIndex = p3:getNextNonSpaceIndex()
	local NewColumn = p3:getColumn() + p3:getIndent()
	local Inverted = not p4:getParagraphLines():isEmpty()
	local ParseListResult = parseList(p3:getLine():getContent(), NextNonSpaceIndex, NewColumn, Inverted)
	
	if ParseListResult == nil then
		return BlockStartModule.none()
	end
	local ContentColumn = ParseListResult.contentColumn
	local NewListItemParser = ListItemParserModule.new(p3:getIndent(), ContentColumn - p3:getColumn())
	
	if getmetatable(MatchedBlockParser) == Meta then
		local Block = MatchedBlockParser:getBlock()
		local ListBlock = ParseListResult.listBlock
		
		if listsMatch(Block, ListBlock) then
			return BlockStartModule.of(NewListItemParser):atColumn(ContentColumn)
		end
	end
	local NewMeta = Meta.new(ParseListResult.listBlock)
	ParseListResult.listBlock.tight = true
	
	return BlockStartModule.of(NewMeta, NewListItemParser):atColumn(ContentColumn)
end

Meta.Factory = Module2

return Meta