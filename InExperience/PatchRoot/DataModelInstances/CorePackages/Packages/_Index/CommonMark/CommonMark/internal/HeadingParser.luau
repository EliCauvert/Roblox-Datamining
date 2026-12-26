-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local AbstractBlockParserModule = require(CommonMark.parser.block.AbstractBlockParser)
local BlockContinueModule = require(CommonMark.parser.block.BlockContinue)
local _ = require(CommonMark.parser.block.BlockParserFactory)
local BlockStartModule = require(CommonMark.parser.block.BlockStart)
local CharactersModule = require(CommonMark.text.Characters)
local _ = require(CommonMark.parser.InlineParser)
local _ = require(CommonMark.parser.block.MatchedBlockParser)
local _ = require(CommonMark.node.Node)
local NodesModule = require(CommonMark.node.Nodes)
local _ = require(CommonMark.parser.block.ParserState)
local ParsingModule = require(CommonMark.internal.util.Parsing)
local ScannerModule = require(CommonMark.parser.beta.Scanner)
local _ = require(CommonMark.parser.SourceLine)
local SourceLinesModule = require(CommonMark.parser.SourceLines)
local ByteFunction = string.byte
local Meta = setmetatable({}, { __index = AbstractBlockParserModule })
Meta.__index = Meta

function Meta.new(MatchMultipleResult, EmptyResult)
	-- upvalues: NodesModule (copy), Meta (copy)
	local HeadingResult = NodesModule.Heading()
	HeadingResult.level = MatchMultipleResult
	
	return (setmetatable({ _block = HeadingResult, _content = EmptyResult }, Meta))
end

function Meta:getBlock()
	return self._block
end

function Meta:tryContinue(_)
	-- upvalues: BlockContinueModule (copy)
	return BlockContinueModule.none()
end

function Meta:parseInlines(p1)
	p1:parse(self._content, self._block)
end

local function getAtxHeading(SubstringResult)
	-- upvalues: ScannerModule (copy), SourceLinesModule (copy), Meta (copy)
	local OfResult = ScannerModule.of(SourceLinesModule.of(SubstringResult))
	local MatchMultipleResult: number = OfResult:matchMultiple(35)
	
	if MatchMultipleResult == 0 or MatchMultipleResult > 6 then
		return nil
	end
	if not OfResult:hasNext() then
		return Meta.new(MatchMultipleResult, SourceLinesModule.empty())
	end
	local PeekResult = OfResult:peek()
	
	if PeekResult ~= 32 and PeekResult ~= 9 then
		return nil
	end
	OfResult:whitespace()
	local PositionResult = OfResult:position()
	local PositionResult1 = PositionResult
	local Flag = true
	while OfResult:hasNext() do
		local PeekResult1 = OfResult:peek()
		
		if PeekResult1 == 35 then
			if Flag then
				OfResult:matchMultiple(35)
				local WhitespaceResult: number = OfResult:whitespace()
				
				if OfResult:hasNext() then
					PositionResult1 = OfResult:position()
				end
				Flag = WhitespaceResult > 0
			else
				OfResult:next()
				PositionResult1 = OfResult:position()
			end
		elseif PeekResult1 == 32 or PeekResult1 == 9 then
			Flag = true
			OfResult:next()
		else
			Flag = false
			OfResult:next()
			PositionResult1 = OfResult:position()
		end
	end
	local Source = OfResult:getSource(PositionResult, PositionResult1)
	
	if Source:getContent() == "" then
		return Meta.new(MatchMultipleResult, SourceLinesModule.empty())
	else
		return Meta.new(MatchMultipleResult, Source)
	end
end

local function isSetextHeadingRest(Content, A, B): boolean --[[ Line: 135 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: CharactersModule (copy)
	return #Content <= CharactersModule.skipSpaceTab(Content, CharactersModule.skip(B, Content, A, #Content), #Content)
end

local function getSetextHeadingLevel(p1, p2: number): number
	-- upvalues: ByteFunction (copy), CharactersModule (copy), isSetextHeadingRest (copy)
	local ByteResult = ByteFunction(p1, p2 + 1)
	
	if ByteResult == 61 then
		if isSetextHeadingRest(p1, p2 + 1, 61) then
			return 1
		end
	elseif ByteResult == 45 and isSetextHeadingRest(p1, p2 + 1, 45) then
		return 2
	end
	return 0
end

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({}, Module))
end

function Module:tryStart(p1, p2)
	-- upvalues: ParsingModule (copy), BlockStartModule (copy), ByteFunction (copy), getAtxHeading (copy), CharactersModule (copy), Meta (copy), isSetextHeadingRest (copy)
	local Indent = p1:getIndent()
	
	if ParsingModule.CODE_BLOCK_INDENT <= Indent then
		return BlockStartModule.none()
	end
	local Line = p1:getLine()
	local NextNonSpaceIndex: number = p1:getNextNonSpaceIndex()
	
	if ByteFunction(Line:getContent(), NextNonSpaceIndex + 1) == 35 then
		local AtxHeading = getAtxHeading(Line:substring(NextNonSpaceIndex, #Line:getContent()))
		
		if AtxHeading ~= nil then
			return BlockStartModule.of(AtxHeading):atIndex(#Line:getContent())
		end
	end
	local Content = Line:getContent()
	local ByteResult = ByteFunction(Content, NextNonSpaceIndex + 1)
	local Level = nil
	repeat
		if ByteResult == 61 then
			if isSetextHeadingRest(Content, NextNonSpaceIndex + 1, 61) then
				Level = 1
				break
			end
		elseif ByteResult == 45 and isSetextHeadingRest(Content, NextNonSpaceIndex + 1, 45) then
			Level = 2
			break
		end
		Level = 0
	until true
	if Level > 0 then
		local ParagraphLines = p2:getParagraphLines()
		
		if not ParagraphLines:isEmpty() then
			return BlockStartModule.of(Meta.new(Level, ParagraphLines)):atIndex(#Line:getContent()):replaceParagraphLines(#ParagraphLines:getLines())
		end
	end
	return BlockStartModule.none()
end

Meta.Factory = Module

return Meta