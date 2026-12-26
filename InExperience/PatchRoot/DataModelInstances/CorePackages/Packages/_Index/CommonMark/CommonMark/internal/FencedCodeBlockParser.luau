-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParserModule = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinueModule = require(CommonMark.parser.block.BlockContinue)
local _ = require(CommonMark.parser.block.BlockParserFactory)
local BlockStartModule = require(CommonMark.parser.block.BlockStart)
local CharactersModule = require(CommonMark.text.Characters)
local EscapingModule = require(CommonMark.internal.util.Escaping)
local _ = require(CommonMark.parser.block.MatchedBlockParser)
local NodesModule = require(CommonMark.node.Nodes)
local _ = require(CommonMark.parser.block.ParserState)
local ParsingModule = require(CommonMark.internal.util.Parsing)
local _ = require(CommonMark.parser.SourceLine)
local ByteFunction = string.byte
local CharFunction = string.char
local SubFunction = string.sub
local UnescapeStringFunction = EscapingModule.unescapeString
local Meta = setmetatable({}, { __index = AbstractBlockParserModule })
Meta.__index = Meta

function Meta.new(_fenceChar, Count, FenceIndent)
	-- upvalues: NodesModule (copy), CharFunction (copy), Meta (copy)
	local FencedCodeBlockResult = NodesModule.FencedCodeBlock()
	FencedCodeBlockResult.fenceCharacter = CharFunction(_fenceChar)
	FencedCodeBlockResult:setOpeningFenceLength(Count)
	FencedCodeBlockResult.fenceIndent = FenceIndent
	
	return (setmetatable({
		_firstLine = nil,
		_block = FencedCodeBlockResult,
		_fenceChar = _fenceChar,
		_openingFenceLength = Count,
		_otherLines = {}
	}, Meta))
end

function Meta:getBlock()
	return self._block
end

function Meta:tryContinue(p1)
	-- upvalues: ParsingModule (copy), BlockContinueModule (copy), ByteFunction (copy)
	local NextNonSpaceIndex = p1:getNextNonSpaceIndex()
	local Index = p1:getIndex()
	local Content = p1:getLine():getContent()
	
	if p1:getIndent() < ParsingModule.CODE_BLOCK_INDENT and NextNonSpaceIndex < #Content and self:tryClosing(Content, NextNonSpaceIndex) then
		return BlockContinueModule.finished()
	end
	local FenceIndent = self._block.fenceIndent
	local CountContent = #Content
	while FenceIndent > 0 and (Index < CountContent and ByteFunction(Content, Index + 1) == 32) do
		Index += 1
		FenceIndent -= 1
	end
	return BlockContinueModule.atIndex(Index)
end

function Meta:addLine(p2)
	if self._firstLine == nil then
		self._firstLine = p2:getContent()
	else
		table.insert(self._otherLines, p2:getContent())
		table.insert(self._otherLines, "\n")
	end
end

local function trim(FirstLine)
	-- upvalues: ByteFunction (copy), SubFunction (copy)
	local Count = 0
	local CountFirstLine = #FirstLine
	while Count < CountFirstLine and ByteFunction(FirstLine, Count + 1) <= 32 do
		Count += 1
	end
	while Count < CountFirstLine and ByteFunction(FirstLine, CountFirstLine - 1 + 1) <= 32 do
		CountFirstLine -= 1
	end
	return (SubFunction(FirstLine, Count + 1, CountFirstLine))
end

function Meta:closeBlock()
	-- upvalues: UnescapeStringFunction (copy), trim (copy)
	self._block.info = UnescapeStringFunction((trim(self._firstLine)))
	self._block.literal = table.concat(self._otherLines)
end

local function checkOpener(Content, NextNonSpaceIndex: number, FenceIndent)
	-- upvalues: ByteFunction (copy), CharactersModule (copy), Meta (copy)
	local Count = 0
	local Count1 = 0
	
	for i = NextNonSpaceIndex, #Content - 1 do
		local ByteResult = ByteFunction(Content, i + 1)
		
		if ByteResult == 96 then
			Count += 1
		else
			if ByteResult ~= 126 then break end
			Count1 += 1
		end
	end
	if Count >= 3 and Count1 == 0 then
		if CharactersModule.find(96, Content, NextNonSpaceIndex + Count) == -1 then
			return Meta.new(96, Count, FenceIndent)
		else
			return nil
		end
	elseif Count1 >= 3 and Count == 0 then
		return Meta.new(126, Count1, FenceIndent)
	else
		return nil
	end
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:tryStart(p2, _)
	-- upvalues: ParsingModule (copy), BlockStartModule (copy), checkOpener (copy)
	local Indent = p2:getIndent()
	
	if ParsingModule.CODE_BLOCK_INDENT <= Indent then
		return BlockStartModule.none()
	end
	local NextNonSpaceIndex = p2:getNextNonSpaceIndex()
	local CheckOpenerResult = checkOpener(p2:getLine():getContent(), NextNonSpaceIndex, Indent)
	
	if CheckOpenerResult == nil then
		return BlockStartModule.none()
	else
		return BlockStartModule.of(CheckOpenerResult):atIndex(NextNonSpaceIndex + CheckOpenerResult._block:getOpeningFenceLength())
	end
end

Meta.Factory = Module

function Meta:tryClosing(Content, NextNonSpaceIndex): boolean
	-- upvalues: CharactersModule (copy)
	local SkipResultDelta = CharactersModule.skip(self._fenceChar, Content, NextNonSpaceIndex, #Content) - NextNonSpaceIndex
	
	if SkipResultDelta < self._openingFenceLength then
		return false
	elseif CharactersModule.skipSpaceTab(Content, NextNonSpaceIndex + SkipResultDelta, #Content) == #Content then
		self._block:setClosingFenceLength(SkipResultDelta)
		
		return true
	else
		return false
	end
end

return Meta