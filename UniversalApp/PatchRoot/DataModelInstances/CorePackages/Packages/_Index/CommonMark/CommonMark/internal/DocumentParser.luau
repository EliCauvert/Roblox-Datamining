-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.5ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.parser.block.BlockParser)
local _ = require(CommonMark.parser.block.BlockParserFactory)
local BlockQuoteParserModule = require(CommonMark.internal.BlockQuoteParser)
local _ = require(CommonMark.parser.block.BlockStart)
local CharactersModule = require(CommonMark.text.Characters)
local DefinitionsModule = require(CommonMark.internal.Definitions)
local _ = require(CommonMark.parser.delimiter.DelimiterProcessor)
local DocumentBlockParserModule = require(CommonMark.internal.DocumentBlockParser)
local FencedCodeBlockParserModule = require(CommonMark.internal.FencedCodeBlockParser)
local HeadingParserModule = require(CommonMark.internal.HeadingParser)
local HtmlBlockParserModule = require(CommonMark.internal.HtmlBlockParser)
local IncludeSourceSpansModule = require(CommonMark.parser.IncludeSourceSpans)
local IndentedCodeBlockParserModule = require(CommonMark.internal.IndentedCodeBlockParser)
local _ = require(CommonMark.parser.beta.InlineContentParserFactory)
local InlineParserContextImplModule = require(CommonMark.internal.InlineParserContextImpl)
local _ = require(CommonMark.parser.InlineParserFactory)
local IntegerModule = require(CommonMark.internal.port.Integer)
local LineReaderModule = require(CommonMark.internal.util.LineReader)
local _ = require(CommonMark.parser.beta.LinkProcessor)
local ListBlockParserModule = require(CommonMark.internal.ListBlockParser)
local _ = require(CommonMark.parser.block.MatchedBlockParser)
local _ = require(CommonMark.node.Nodes)
local ParagraphParserModule = require(CommonMark.internal.ParagraphParser)
local _ = require(CommonMark.parser.block.ParserState)
local ParsingModule = require(CommonMark.internal.util.Parsing)
local SourceLineModule = require(CommonMark.parser.SourceLine)
local SourceLinesModule = require(CommonMark.parser.SourceLines)
local SourceSpanModule = require(CommonMark.node.SourceSpan)
local ThematicBreakParserModule = require(CommonMark.internal.ThematicBreakParser)
local ByteFunction = string.byte
local FindFunction = string.find
local GsubFunction = string.gsub
local RepFunction = string.rep
local SubFunction = string.sub
local List = {
	"BlockQuote", "Heading", "FencedCodeBlock", "HtmlBlock", "ThematicBreak",
	"ListBlock", "IndentedCodeBlock"
}
local Frozen = table.freeze({
	BlockQuote = BlockQuoteParserModule.Factory.new(),
	Heading = HeadingParserModule.Factory.new(),
	FencedCodeBlock = FencedCodeBlockParserModule.Factory.new(),
	HtmlBlock = HtmlBlockParserModule.Factory.new(),
	ThematicBreak = ThematicBreakParserModule.Factory.new(),
	ListBlock = ListBlockParserModule.Factory.new(),
	IndentedCodeBlock = IndentedCodeBlockParserModule.Factory.new()
})
local Module1 = {}
Module1.__index = Module1

function Module1.new(_matchedBlockParser)
	-- upvalues: Module1 (copy)
	return (setmetatable({ _matchedBlockParser = _matchedBlockParser }, Module1))
end

function Module1:getMatchedBlockParser()
	return self._matchedBlockParser
end

local function isParagraphParser(ActiveBlockParser): boolean --[[ Line: 106 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: ParagraphParserModule (copy)
	return getmetatable(ActiveBlockParser) == ParagraphParserModule
end

function Module1:getParagraphLines()
	-- upvalues: ParagraphParserModule (copy), SourceLinesModule (copy), isParagraphParser (copy)
	if isParagraphParser(self._matchedBlockParser) then
		return self._matchedBlockParser:getParagraphLines()
	else
		return SourceLinesModule.empty()
	end
end

local Module2 = {}
Module2.__index = Module2

function Module2.new(_blockParser, Index)
	-- upvalues: Module2 (copy)
	return (setmetatable({ _blockParser = _blockParser, _sourceIndex = Index }, Module2))
end

local Module = {}
Module.__index = Module

function Module.new(_blockParserFactories, _inlineParserFactory, _inlineContentParserFactories, _delimiterProcessors, _linkProcessors, _linkMarkers, _includeSourceSpans, _maxOpenBlockParsers, _maxInlineNesting, _enabledInlineTypes, Enabled)
	-- upvalues: DocumentBlockParserModule (copy), DefinitionsModule (copy), Module (copy), Module2 (copy)
	local Meta = setmetatable({
		_line = nil,
		_lineIndex = -1,
		_index = 0,
		_column = 0,
		_columnIsInTab = false,
		_nextNonSpace = 0,
		_nextNonSpaceColumn = 0,
		_indent = 0,
		_blank = false,
		_blockParserFactories = _blockParserFactories,
		_inlineParserFactory = _inlineParserFactory,
		_inlineContentParserFactories = _inlineContentParserFactories,
		_delimiterProcessors = _delimiterProcessors,
		_linkProcessors = _linkProcessors,
		_linkMarkers = _linkMarkers,
		_includeSourceSpans = _includeSourceSpans,
		_maxOpenBlockParsers = _maxOpenBlockParsers,
		_maxInlineNesting = _maxInlineNesting,
		_enabledInlineTypes = _enabledInlineTypes,
		_linkReferenceDefinitions = Enabled ~= false,
		_documentBlockParser = DocumentBlockParserModule.new(),
		_definitions = DefinitionsModule.new(),
		_openBlockParsers = {},
		_allBlockParsers = {}
	}, Module)
	Meta:activateBlockParser(Module2.new(Meta._documentBlockParser, 0))
	
	return Meta
end

function Module.getDefaultBlockParserTypes()
	-- upvalues: List (copy)
	return List
end

function Module.calculateBlockParserFactories(Tbl, List)
	-- upvalues: Frozen (copy)
	local Copy = table.clone(Tbl)
	
	for _, Value in ipairs(List) do
		table.insert(Copy, Frozen[Value])
	end
	return Copy
end

function Module.checkEnabledBlockTypes(List1)
	-- upvalues: Frozen (copy), List (copy)
	for _, Value in ipairs(List1) do
		if Frozen[Value] == nil then
			error(`Can't enable block type {Value}, possible options are: [{table.concat(List, ", ")}]`)
		end
	end
end

function Module:parse(p1)
	-- upvalues: CharactersModule (copy), SubFunction (copy), ByteFunction (copy)
	local A = 0
	local LineBreak = CharactersModule.findLineBreak(p1, A)
	while LineBreak ~= -1 do
		self:parseLine(SubFunction(p1, A + 1, LineBreak), A)
		A = if LineBreak + 1 < #p1 and ByteFunction(p1, LineBreak + 1) == 13 and ByteFunction(p1, LineBreak + 1 + 1) == 10 then LineBreak + 2 else LineBreak + 1
		LineBreak = CharactersModule.findLineBreak(p1, A)
	end
	if p1 ~= "" and (A == 0 or A < #p1) then
		self:parseLine(SubFunction(p1, A + 1), A)
	end
	return self:finalizeAndProcess()
end

function Module:parseReader(p2)
	-- upvalues: LineReaderModule (copy)
	local NewLineReader = LineReaderModule.new(p2)
	local Total = 0
	local Line = NewLineReader:readLine()
	while Line ~= nil do
		self:parseLine(Line, Total)
		Total += #Line
		local LineTerminator = NewLineReader:getLineTerminator()
		
		if LineTerminator ~= nil then
			Total += #LineTerminator
		end
		Line = NewLineReader:readLine()
	end
	return self:finalizeAndProcess()
end

function Module:getLine()
	return self._line
end

function Module:getIndex()
	return self._index
end

function Module:getNextNonSpaceIndex()
	return self._nextNonSpace
end

function Module:getColumn()
	return self._column
end

function Module:getIndent()
	return self._indent
end

function Module:isBlank()
	return self._blank
end

function Module:getActiveBlockParser()
	local OpenBlockParsers = self._openBlockParsers
	
	return OpenBlockParsers[#OpenBlockParsers - 1 + 1]._blockParser
end

function Module:parseLine(Line, Total)
	-- upvalues: ParsingModule (copy), CharactersModule (copy), ParagraphParserModule (copy), IntegerModule (copy), Module2 (copy), isParagraphParser (copy)
	self:setLine(Line, Total)
	local OpenBlockParsers = self._openBlockParsers
	local Count = 1
	
	for i = 1, #OpenBlockParsers - 1 do
		local OpenBlockParser = OpenBlockParsers[i + 1]
		local BlockParser = OpenBlockParser._blockParser
		self:findNextNonSpace()
		local TryContinueResult = BlockParser:tryContinue(self)
		
		if TryContinueResult == nil then break end
		OpenBlockParser._sourceIndex = self:getIndex()
		
		if TryContinueResult:isFinalize() then
			self:addSourceSpans()
			self:closeBlockParsers(#OpenBlockParsers - i)
			
			return
		end
		if TryContinueResult:getNewIndex() == -1 then
			if TryContinueResult:getNewColumn() ~= -1 then
				self:setNewColumn(TryContinueResult:getNewColumn())
			end
		else
			self:setNewIndex(TryContinueResult:getNewIndex())
		end
		Count += 1
	end
	local A = #OpenBlockParsers - Count
	local BlockParser = OpenBlockParsers[Count - 1 + 1]._blockParser
	local Flag = false
	local Index = self._index
	local IsParagraph = BlockParser:getBlock().kind == "Paragraph" or BlockParser:isContainer()
	while IsParagraph do
		Index = self._index
		self:findNextNonSpace()
		
		if self:isBlank() or self._indent < ParsingModule.CODE_BLOCK_INDENT and CharactersModule.isLetter(self._line:getContent(), self._nextNonSpace) then
			self:setNewIndex(self._nextNonSpace)
			break
		end
		local BlockStart = self:findBlockStart(BlockParser)
		
		if BlockStart == nil then
			self:setNewIndex(self._nextNonSpace)
			break
		end
		Flag = true
		local Index1 = self:getIndex()
		
		if A > 0 then
			self:closeBlockParsers(A)
			A = 0
		end
		if BlockStart:getNewIndex() == -1 then
			if BlockStart:getNewColumn() ~= -1 then
				self:setNewColumn(BlockStart:getNewColumn())
			end
		else
			self:setNewIndex(BlockStart:getNewIndex())
		end
		local PrepareActiveBlockParserForReplacementResult = nil
		
		if BlockStart:getReplaceParagraphLines() >= 1 or BlockStart:isReplaceActiveBlockParser() then
			local ActiveBlockParser = self:getActiveBlockParser()
			
			if isParagraphParser(ActiveBlockParser) then
				PrepareActiveBlockParserForReplacementResult = self:replaceParagraphLines(if BlockStart:isReplaceActiveBlockParser() then IntegerModule.MAX_VALUE else BlockStart:getReplaceParagraphLines(), ActiveBlockParser)
			elseif BlockStart:isReplaceActiveBlockParser() then
				PrepareActiveBlockParserForReplacementResult = self:prepareActiveBlockParserForReplacement(ActiveBlockParser)
			end
		end
		for _, BlockParser1 in ipairs(BlockStart:getBlockParsers()) do
			self:addChild(Module2.new(BlockParser1, Index1))
			
			if PrepareActiveBlockParserForReplacementResult ~= nil then
				BlockParser1:getBlock():setSourceSpans(PrepareActiveBlockParserForReplacementResult)
			end
			BlockParser = BlockParser1
			IsParagraph = BlockParser1:isContainer()
		end
	end
	if not Flag and not self:isBlank() and self:getActiveBlockParser():canHaveLazyContinuationLines() then
		OpenBlockParsers[#OpenBlockParsers - 1 + 1]._sourceIndex = Index
		self:addLine()
		
		return
	end
	if A > 0 then
		self:closeBlockParsers(A)
	end
	if not BlockParser:isContainer() then
		self:addLine()
		
		return
	end
	if self:isBlank() then
		self:addSourceSpans()
	else
		self:addChild(Module2.new(ParagraphParserModule.new(self._linkReferenceDefinitions), Index))
		self:addLine()
	end
end

local function prepareLine(p3) --[[ Line: 502 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FindFunction (copy), GsubFunction (copy)
	return if FindFunction(p3, "\0", 1, true) == nil then p3 else GsubFunction(p3, "%z", "\239\191\189")
end

function Module:setLine(p3, p4)
	-- upvalues: FindFunction (copy), GsubFunction (copy), IncludeSourceSpansModule (copy), SourceSpanModule (copy), SourceLineModule (copy), prepareLine (copy)
	self._lineIndex += 1
	self._index = 0
	self._column = 0
	self._columnIsInTab = false
	local PrepareLineResult = prepareLine(p3)
	local OfResult = if self._includeSourceSpans == IncludeSourceSpansModule.NONE then nil else SourceSpanModule.of(self._lineIndex, 0, p4, #PrepareLineResult)
	self._line = SourceLineModule.of(PrepareLineResult, OfResult)
end

function Module:findNextNonSpace()
	-- upvalues: ByteFunction (copy)
	local Index = self._index
	local Column = self._column
	self._blank = true
	local Content = self._line:getContent()
	local CountContent = #Content
	while Index < CountContent do
		local ByteResult = ByteFunction(Content, Index + 1)
		
		if ByteResult == 32 then
			Index += 1
			Column += 1
		else
			if ByteResult ~= 9 then
				self._blank = false
				self._nextNonSpace = Index
				self._nextNonSpaceColumn = Column
				self._indent = self._nextNonSpaceColumn - self._column
				
				return
			end
			Index += 1
			Column += 4 - Column % 4
		end
	end
	self._nextNonSpace = Index
	self._nextNonSpaceColumn = Column
	self._indent = self._nextNonSpaceColumn - self._column
end

function Module:setNewIndex(NewIndex)
	if self._nextNonSpace <= NewIndex then
		self._index = self._nextNonSpace
		self._column = self._nextNonSpaceColumn
	end
	local Count = #self._line:getContent()
	while self._index < NewIndex and self._index ~= Count do
		self:advance()
	end
	self._columnIsInTab = false
end

function Module:setNewColumn(NewColumn)
	if self._nextNonSpaceColumn <= NewColumn then
		self._index = self._nextNonSpace
		self._column = self._nextNonSpaceColumn
	end
	local Count = #self._line:getContent()
	while self._column < NewColumn and self._index ~= Count do
		self:advance()
	end
	if NewColumn < self._column then
		self._index -= 1
		self._column = NewColumn
		self._columnIsInTab = true
	else
		self._columnIsInTab = false
	end
end

function Module:advance()
	-- upvalues: ByteFunction (copy), ParsingModule (copy)
	local ByteResult = ByteFunction(self._line:getContent(), self._index + 1)
	self._index += 1
	
	if ByteResult == 9 then
		self._column += ParsingModule.columnsToNextTabStop(self._column)
	else
		self._column += 1
	end
end

function Module:addLine()
	-- upvalues: SubFunction (copy), ParsingModule (copy), RepFunction (copy), IncludeSourceSpansModule (copy), SourceLineModule (copy)
	local Line = self._line
	local Index: number = self._index
	local Text = nil
	
	if self._columnIsInTab then
		local SubResult = SubFunction(Line:getContent(), Index + 1 + 1, #Line:getContent())
		Text = RepFunction(" ", (ParsingModule.columnsToNextTabStop(self._column))) .. SubResult
	else
		Text = if Index == 0 then Line:getContent() else SubFunction(Line:getContent(), Index + 1, #Line:getContent())
	end
	local SubSpanResult = nil
	
	if self._includeSourceSpans == IncludeSourceSpansModule.BLOCKS_AND_INLINES then
		local SourceSpan = Line:getSourceSpan()
		
		if Index < SourceSpan:getLength() then
			SubSpanResult = SourceSpan:subSpan(Index)
		end
	end
	self:getActiveBlockParser():addLine(SourceLineModule.of(Text, SubSpanResult))
	self:addSourceSpans()
end

function Module:addSourceSpans()
	-- upvalues: IncludeSourceSpansModule (copy)
	if self._includeSourceSpans ~= IncludeSourceSpansModule.NONE then
		local OpenBlockParsers = self._openBlockParsers
		local Line = self._line
		
		for i = 1, #OpenBlockParsers - 1 do
			local OpenBlockParser = OpenBlockParsers[i + 1]
			local Smallest = math.min(OpenBlockParser._sourceIndex, self._index)
			
			if #Line:getContent() - Smallest ~= 0 then
				OpenBlockParser._blockParser:addSourceSpan(Line:getSourceSpan():subSpan(Smallest))
			end
		end
	end
end

function Module:findBlockStart(BlockParser)
	-- upvalues: Module1 (copy)
	if self._maxOpenBlockParsers < #self._openBlockParsers then
		return nil
	end
	local NewModule = Module1.new(BlockParser)
	local TryStartResult = nil
	
	for _, BlockParserFactory in ipairs(self._blockParserFactories) do
		TryStartResult = BlockParserFactory:tryStart(self, NewModule)
		
		if TryStartResult ~= nil then
			return TryStartResult
		end
	end
	return nil
end

function Module:processInlines()
	-- upvalues: InlineParserContextImplModule (copy)
	local CreateResult = self._inlineParserFactory:create((InlineParserContextImplModule.new(self._inlineContentParserFactories, self._delimiterProcessors, self._linkProcessors, self._linkMarkers, self._maxInlineNesting, self._definitions, self._enabledInlineTypes)))
	
	for _, AllBlockParser in ipairs(self._allBlockParsers) do
		AllBlockParser:parseInlines(CreateResult)
	end
end

function Module:addChild(NewResult)
	while not self:getActiveBlockParser():canContain(NewResult._blockParser:getBlock()) do
		self:closeBlockParsers(1)
	end
	self:getActiveBlockParser():getBlock():appendChild(NewResult._blockParser:getBlock())
	self:activateBlockParser(NewResult)
end

function Module:activateBlockParser(NewResult)
	table.insert(self._openBlockParsers, NewResult)
end

function Module:deactivateBlockParser()
	return (table.remove(self._openBlockParsers))
end

function Module:replaceParagraphLines(MaxValue, ActiveBlockParser)
	local RemoveLinesResult = ActiveBlockParser:removeLines(MaxValue)
	self:closeBlockParsers(1)
	
	return RemoveLinesResult
end

function Module:prepareActiveBlockParserForReplacement(ActiveBlockParser)
	self:deactivateBlockParser()
	ActiveBlockParser:closeBlock()
	ActiveBlockParser:getBlock():unlink()
	
	return ActiveBlockParser:getBlock():getSourceSpans()
end

function Module:finalizeAndProcess()
	self:closeBlockParsers(#self._openBlockParsers)
	self:processInlines()
	
	return self._documentBlockParser:getBlock()
end

function Module:closeBlockParsers(CountOpenBlockParsers: number)
	for _ = 0, CountOpenBlockParsers - 1 do
		local BlockParser = self:deactivateBlockParser()._blockParser
		self:finalize(BlockParser)
		table.insert(self._allBlockParsers, BlockParser)
	end
end

function Module:finalize(BlockParser)
	self:addDefinitionsFrom(BlockParser)
	BlockParser:closeBlock()
end

function Module:addDefinitionsFrom(p3)
	for _, Definition in ipairs(p3:getDefinitions()) do
		self._definitions:addDefinitions(Definition)
	end
end

return Module