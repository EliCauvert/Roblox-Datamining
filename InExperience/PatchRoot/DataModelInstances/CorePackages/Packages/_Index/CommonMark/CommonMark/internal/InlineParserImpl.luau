-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 24.7ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local AutolinkInlineParserModule = require(CommonMark.internal.inline.AutolinkInlineParser)
local BackslashInlineParserModule = require(CommonMark.internal.inline.BackslashInlineParser)
local BackticksInlineParserModule = require(CommonMark.internal.inline.BackticksInlineParser)
local BracketModule = require(CommonMark.internal.Bracket)
local CharactersModule = require(CommonMark.text.Characters)
local CoreLinkProcessorModule = require(CommonMark.internal.inline.CoreLinkProcessor)
local DelimiterModule = require(CommonMark.internal.Delimiter)
local _ = require(CommonMark.parser.delimiter.DelimiterProcessor)
local EmphasisDelimiterProcessorModule = require(CommonMark.internal.inline.EmphasisDelimiterProcessor)
local EntityInlineParserModule = require(CommonMark.internal.inline.EntityInlineParser)
local EscapingModule = require(CommonMark.internal.util.Escaping)
local HtmlInlineParserModule = require(CommonMark.internal.inline.HtmlInlineParser)
local _ = require(CommonMark.parser.beta.InlineContentParser)
local _ = require(CommonMark.parser.beta.InlineContentParserFactory)
local _ = require(CommonMark.parser.InlineParserContext)
local IntegerModule = require(CommonMark.internal.port.Integer)
local _ = require(CommonMark.parser.beta.LinkInfo)
local _ = require(CommonMark.parser.beta.LinkProcessor)
local LinkResultModule = require(CommonMark.parser.beta.LinkResult)
local LinkScannerModule = require(CommonMark.internal.util.LinkScanner)
local _ = require(CommonMark.node.Node)
local NodesModule = require(CommonMark.node.Nodes)
local _ = require(CommonMark.parser.beta.Position)
local ScannerModule = require(CommonMark.parser.beta.Scanner)
local _ = require(CommonMark.parser.SourceLines)
local SourceSpansModule = require(CommonMark.node.SourceSpans)
local StaggeredDelimiterProcessorModule = require(CommonMark.internal.StaggeredDelimiterProcessor)
local _ = string.byte
local GsubFunction = string.gsub
local SubFunction = string.sub
local End = ScannerModule.END
local Module = {}
Module.__index = Module
local Frozen = table.freeze({
	"Code", "HtmlInline", "Autolink", "Entity", "BackslashEscape", "Emphasis",
	"Link", "Image", "HardLineBreak"
})
local Tbl = {}

for _, Value in ipairs(Frozen) do
	Tbl[Value] = true
end
table.freeze(Tbl)

function Module.getDefaultInlineTypes()
	-- upvalues: Frozen (copy)
	return Frozen
end

function Module.checkEnabledInlineTypes(List)
	-- upvalues: Tbl (copy), Frozen (copy)
	for _, Value in ipairs(List) do
		if not Tbl[Value] then
			error(`Can't enable inline type {Value}, possible options are: [{table.concat(Frozen, ", ")}]`)
		end
	end
end

local function calculateEnabledInlineTypes(_context)
	-- upvalues: Tbl (copy), Module (copy)
	local GetEnabledInlineTypesFunction = _context.getEnabledInlineTypes
	local EnabledInlineTypes = if GetEnabledInlineTypesFunction == nil then nil else GetEnabledInlineTypesFunction(_context)
	
	if EnabledInlineTypes == nil then
		return Tbl
	end
	Module.checkEnabledInlineTypes(EnabledInlineTypes)
	local T = {}
	
	for _, EnabledInlineType in ipairs(EnabledInlineTypes) do
		T[EnabledInlineType] = true
	end
	return T
end

local function addDelimiterProcessorForChar(OpeningCharacter: number, p1, NewResults) --[[ Line: 206 | Recovered 3 calls inlined by the compiler ]]
	local NewResult = NewResults[OpeningCharacter]
	NewResults[OpeningCharacter] = p1
	
	if NewResult ~= nil then
		error(`Delimiter processor conflict with delimiter char '{string.char(OpeningCharacter)}'`)
	end
end

local function addDelimiterProcessors(List, NewResults)
	-- upvalues: StaggeredDelimiterProcessorModule (copy), addDelimiterProcessorForChar (copy)
	for _, Value in ipairs(List) do
		local OpeningCharacter: number = Value:getOpeningCharacter()
		local ClosingCharacter: number = Value:getClosingCharacter()
		
		if OpeningCharacter == ClosingCharacter then
			local NewResult = NewResults[OpeningCharacter]
			
			if NewResult == nil or NewResult:getOpeningCharacter() ~= NewResult:getClosingCharacter() then
				addDelimiterProcessorForChar(OpeningCharacter, Value, NewResults)
			else
				local NewResult1 = nil
				if getmetatable(NewResult) == StaggeredDelimiterProcessorModule then
					NewResult1 = NewResult
				else
					NewResult1 = StaggeredDelimiterProcessorModule.new(OpeningCharacter)
					NewResult1:add(NewResult)
				end
				NewResult1:add(Value)
				NewResults[OpeningCharacter] = NewResult1
			end
		else
			addDelimiterProcessorForChar(OpeningCharacter, Value, NewResults)
			addDelimiterProcessorForChar(ClosingCharacter, Value, NewResults)
		end
	end
end

local function calculateDelimiterProcessors(CustomDelimiterProcessors, _enabledInlineTypes)
	-- upvalues: addDelimiterProcessors (copy), EmphasisDelimiterProcessorModule (copy)
	local T = {}
	
	if _enabledInlineTypes.Emphasis then
		addDelimiterProcessors({
			EmphasisDelimiterProcessorModule.new(42),
			EmphasisDelimiterProcessorModule.new(95)
		}, T)
	end
	addDelimiterProcessors(CustomDelimiterProcessors, T)
	
	return T
end

local function calculateLinkMarkers(CustomLinkMarkers, _enabledInlineTypes) --[[ Line: 268 | Recovered 1 call inlined by the compiler ]]
	local T = {}
	
	for CustomLinkMarker in pairs(CustomLinkMarkers) do
		T[CustomLinkMarker] = true
	end
	if _enabledInlineTypes.Image then
		T[33] = true
	end
	return T
end

local function calculateSpecialCharacters(Tbl, DelimiterProcessors, InlineContentParserFactories, BracketsEnabled)
	local Copy = table.clone(Tbl)
	
	for DelimiterProcessor in pairs(DelimiterProcessors) do
		Copy[DelimiterProcessor] = true
	end
	for _, InlineContentParserFactory in ipairs(InlineContentParserFactories) do
		for TriggerCharacter in pairs(InlineContentParserFactory:getTriggerCharacters()) do
			Copy[TriggerCharacter] = true
		end
	end
	if BracketsEnabled then
		Copy[91] = true
		Copy[93] = true
	end
	Copy[33] = true
	Copy[10] = true
	
	return Copy
end

function Module.new(_context)
	-- upvalues: Module (copy), calculateEnabledInlineTypes (copy), calculateDelimiterProcessors (copy), IntegerModule (copy), calculateSpecialCharacters (copy), calculateLinkMarkers (copy)
	local Meta = setmetatable({
		_nestingDepths = {},
		_delimiterIndexes = {},
		_disallowWalked = {}
	}, Module)
	Meta._context = _context
	local EnabledInlineTypes = calculateEnabledInlineTypes(_context)
	Meta._enabledInlineTypes = EnabledInlineTypes
	local CustomLinkProcessors = _context:getCustomLinkProcessors()
	local CustomLinkMarkers = _context:getCustomLinkMarkers()
	Meta._bracketsEnabled = EnabledInlineTypes.Link == true or (EnabledInlineTypes.Image == true or (#CustomLinkProcessors > 0 or next(CustomLinkMarkers) ~= nil))
	Meta._inlineContentParserFactories = Meta:calculateInlineContentParserFactories(_context:getCustomInlineContentParserFactories())
	Meta._delimiterProcessors = calculateDelimiterProcessors(_context:getCustomDelimiterProcessors(), EnabledInlineTypes)
	Meta._linkProcessors = Meta:calculateLinkProcessors(CustomLinkProcessors)
	Meta._linkMarkers = calculateLinkMarkers(CustomLinkMarkers, EnabledInlineTypes)
	Meta._maxInlineNesting = _context:getMaxInlineNesting()
	Meta._limitInlineNesting = Meta._maxInlineNesting ~= IntegerModule.MAX_VALUE
	Meta._specialCharacters = calculateSpecialCharacters(Meta._linkMarkers, Meta._delimiterProcessors, Meta._inlineContentParserFactories, Meta._bracketsEnabled)
	
	return Meta
end

function Module:calculateInlineContentParserFactories(Tbl)
	-- upvalues: BackslashInlineParserModule (copy), BackticksInlineParserModule (copy), EntityInlineParserModule (copy), AutolinkInlineParserModule (copy), HtmlInlineParserModule (copy)
	local Copy = table.clone(Tbl)
	local EnabledInlineTypes = self._enabledInlineTypes
	
	if EnabledInlineTypes.BackslashEscape then
		table.insert(Copy, BackslashInlineParserModule.Factory.new(EnabledInlineTypes.HardLineBreak == true))
	end
	if EnabledInlineTypes.Code then
		table.insert(Copy, BackticksInlineParserModule.Factory.new())
	end
	if EnabledInlineTypes.Entity then
		table.insert(Copy, EntityInlineParserModule.Factory.new())
	end
	if EnabledInlineTypes.Autolink then
		table.insert(Copy, AutolinkInlineParserModule.Factory.new())
	end
	if EnabledInlineTypes.HtmlInline then
		table.insert(Copy, HtmlInlineParserModule.Factory.new())
	end
	return Copy
end

function Module:calculateLinkProcessors(Tbl)
	-- upvalues: CoreLinkProcessorModule (copy)
	local Copy = table.clone(Tbl)
	local EnabledInlineTypes = self._enabledInlineTypes
	
	if EnabledInlineTypes.Link or EnabledInlineTypes.Image then
		table.insert(Copy, CoreLinkProcessorModule.new(EnabledInlineTypes.Link == true, EnabledInlineTypes.Image == true))
	end
	return Copy
end

function Module.createInlineContentParsers(p1)
	local T = {}
	
	for _, InlineContentParserFactory in ipairs(p1._inlineContentParserFactories) do
		local CreateResult = InlineContentParserFactory:create()
		
		for TriggerCharacter in pairs(InlineContentParserFactory:getTriggerCharacters()) do
			local List = T[TriggerCharacter]
			
			if List == nil then
				List = {}
				T[TriggerCharacter] = List
			end
			table.insert(List, CreateResult)
		end
	end
	return T
end

function Module:scanner()
	return self._scanner
end

function Module:parse(p2, p3)
	self:reset(p2)
	while true do
		local ParseInlineResult = self:parseInline()
		if ParseInlineResult == nil then break end
		for _, Value in ipairs(ParseInlineResult) do
			p3:appendChild(Value)
		end
	end
	self:processDelimiters(nil)
	self:mergeChildTextNodes(p3)
end

function Module:reset(p4)
	-- upvalues: ScannerModule (copy)
	self._scanner = ScannerModule.of(p4)
	self._includeSourceSpans = #p4:getSourceSpans() > 0
	self._trailingSpaces = 0
	self._lastDelimiter = nil
	self._lastBracket = nil
	table.clear(self._disallowWalked)
	table.clear(self._nestingDepths)
	table.clear(self._delimiterIndexes)
	self._delimiterCount = 0
	self._inlineParsers = self:createInlineContentParsers()
end

function Module:text(p4)
	-- upvalues: NodesModule (copy)
	local TextResult = NodesModule.Text(p4:getContent())
	TextResult:setSourceSpans(p4:getSourceSpans())
	
	return TextResult
end

function Module:parseInline()
	-- upvalues: End (copy)
	local Scanner = self._scanner
	local PeekResult = Scanner:peek()
	
	if PeekResult == 91 and self._bracketsEnabled then
		return { self:parseOpenBracket() }
	end
	if PeekResult == 93 and self._bracketsEnabled then
		return { self:parseCloseBracket() }
	end
	if PeekResult == 10 then
		return { self:parseLineBreak() }
	end
	if PeekResult == End then
		return nil
	end
	if self._linkMarkers[PeekResult] then
		local PositionResult = Scanner:position()
		local ParseLinkMarkerResult = self:parseLinkMarker()
		
		if ParseLinkMarkerResult ~= nil then
			return ParseLinkMarkerResult
		end
		Scanner:setPosition(PositionResult)
	end
	if not self._specialCharacters[PeekResult] then
		return { self:parseText() }
	end
	local InlineParser = self._inlineParsers[PeekResult]
	
	if InlineParser ~= nil then
		local PositionResult = Scanner:position()
		local TryParseResult = nil
		
		for _, Value in ipairs(InlineParser) do
			TryParseResult = Value:tryParse(self)
			
			if TryParseResult == nil then
				Scanner:setPosition(PositionResult)
			else
				local Node = TryParseResult:getNode()
				Scanner:setPosition(TryParseResult:getPosition())
				
				if self._includeSourceSpans and #Node:getSourceSpans() == 0 then
					Node:setSourceSpans(Scanner:getSource(PositionResult, Scanner:position()):getSourceSpans())
				end
				return { Node }
			end
		end
	end
	local DelimiterProcessor = self._delimiterProcessors[PeekResult]
	
	if DelimiterProcessor ~= nil then
		local ParseDelimitersResult = self:parseDelimiters(DelimiterProcessor, PeekResult)
		
		if ParseDelimitersResult ~= nil then
			return ParseDelimitersResult
		end
	end
	return { self:parseText() }
end

function Module:parseDelimiters(DelimiterProcessor, PeekResult)
	-- upvalues: DelimiterModule (copy)
	local ScanDelimitersResult = self:scanDelimiters(DelimiterProcessor, PeekResult)
	
	if ScanDelimitersResult == nil then
		return nil
	end
	local Characters = ScanDelimitersResult.characters
	local NewDelimiter = DelimiterModule.new(Characters, PeekResult, ScanDelimitersResult.canOpen, ScanDelimitersResult.canClose, self._lastDelimiter)
	self._lastDelimiter = NewDelimiter
	self._delimiterCount += 1
	self._delimiterIndexes[NewDelimiter] = self._delimiterCount
	
	if NewDelimiter.previous ~= nil then
		NewDelimiter.previous.next = NewDelimiter
	end
	return Characters
end

function Module:parseOpenBracket()
	-- upvalues: BracketModule (copy)
	local Scanner = self._scanner
	local PositionResult = Scanner:position()
	Scanner:next()
	local PositionResult1 = Scanner:position()
	local TextResult = self:text(Scanner:getSource(PositionResult, PositionResult1))
	self:addBracket(BracketModule.link(TextResult, PositionResult, PositionResult1, self._lastBracket, self._lastDelimiter))
	
	return TextResult
end

function Module:parseLinkMarker()
	-- upvalues: BracketModule (copy)
	local Scanner = self._scanner
	local PositionResult = Scanner:position()
	Scanner:next()
	local PositionResult1 = Scanner:position()
	
	if Scanner:nextChar(91) then
		local PositionResult2 = Scanner:position()
		local TextResult = self:text(Scanner:getSource(PositionResult, PositionResult1))
		local TextResult1 = self:text(Scanner:getSource(PositionResult1, PositionResult2))
		self:addBracket(BracketModule.withMarker(TextResult, PositionResult, TextResult1, PositionResult1, PositionResult2, self._lastBracket, self._lastDelimiter))
		
		return { TextResult, TextResult1 }
	else
		return nil
	end
end

function Module:parseCloseBracket()
	local Scanner = self._scanner
	local PositionResult = Scanner:position()
	Scanner:next()
	local PositionResult1 = Scanner:position()
	local LastBracket = self._lastBracket
	
	if LastBracket == nil then
		return self:text(Scanner:getSource(PositionResult, PositionResult1))
	elseif not LastBracket.allowed then
		self:removeLastBracket()
		
		return self:text(Scanner:getSource(PositionResult, PositionResult1))
	else
		local ParseLinkOrImageResult = self:parseLinkOrImage(LastBracket, PositionResult)
		
		if ParseLinkOrImageResult == nil then
			Scanner:setPosition(PositionResult1)
			self:removeLastBracket()
			
			return self:text(Scanner:getSource(PositionResult, PositionResult1))
		else
			return ParseLinkOrImageResult
		end
	end
end

function Module:parseLinkOrImage(LastBracket, PositionResult)
	-- upvalues: LinkResultModule (copy)
	local Scanner = self._scanner
	local ParseLinkInfoResult = self:parseLinkInfo(LastBracket, PositionResult)
	
	if ParseLinkInfoResult == nil then
		return nil
	end
	local PositionResult1 = Scanner:position()
	local Node = nil
	local Position = nil
	local IsIncludeMarker = nil
	
	for _, LinkProcessor in ipairs(self._linkProcessors) do
		local ProcessResult = LinkProcessor:process(ParseLinkInfoResult, Scanner, self._context)
		
		if ProcessResult == nil then
			Scanner:setPosition(PositionResult1)
		else
			Node = ProcessResult:getNode()
			Position = ProcessResult:getPosition()
			IsIncludeMarker = ProcessResult:isIncludeMarker()
			local Type = ProcessResult:getType()
			
			if Type == LinkResultModule.Type.WRAP then
				Scanner:setPosition(Position)
				
				return self:wrapBracket(LastBracket, Node, IsIncludeMarker)
			elseif Type == LinkResultModule.Type.REPLACE then
				Scanner:setPosition(Position)
				
				return self:replaceBracket(LastBracket, Node, IsIncludeMarker)
			end
			continue
		end
	end
	return nil
end

local Module1 = {}
Module1.__index = Module1

function Module1.new(Destination, Title)
	-- upvalues: Module1 (copy)
	return (setmetatable({ destination = Destination, title = Title }, Module1))
end

local Module2 = {}
Module2.__index = Module2

function Module2.new(MarkerNode, BracketNode, Scanner, ContentPosition, TextEnd, _label, _destination, _title, PositionResult)
	-- upvalues: Module2 (copy)
	return (setmetatable({
		_text = nil,
		_marker = MarkerNode,
		_openingBracket = BracketNode,
		_scanner = Scanner,
		_textStart = ContentPosition,
		_textEnd = TextEnd,
		_label = _label,
		_destination = _destination,
		_title = _title,
		_afterTextBracket = PositionResult
	}, Module2))
end

function Module2:marker()
	return self._marker
end

function Module2:openingBracket()
	return self._openingBracket
end

function Module2:text()
	local Text = self._text
	
	if Text == nil then
		local Content = self._scanner:getSource(self._textStart, self._textEnd):getContent()
		self._text = Content
		
		return Content
	else
		return Text
	end
end

function Module2:label()
	return self._label
end

function Module2:destination()
	return self._destination
end

function Module2:title()
	return self._title
end

function Module2:afterTextBracket()
	return self._afterTextBracket
end

local function parseLinkDestination(p4)
	-- upvalues: LinkScannerModule (copy), SubFunction (copy), EscapingModule (copy)
	local PeekResult = p4:peek()
	local PositionResult = p4:position()
	
	if not LinkScannerModule.scanLinkDestination(p4) then
		return nil
	end
	local SubResult = nil
	if PeekResult == 60 then
		local Content = p4:getSource(PositionResult, p4:position()):getContent()
		SubResult = SubFunction(Content, 2, #Content - 1)
	else
		SubResult = p4:getSource(PositionResult, p4:position()):getContent()
	end
	return EscapingModule.unescapeString(SubResult)
end

local function parseLinkTitle(p4)
	-- upvalues: LinkScannerModule (copy), SubFunction (copy), EscapingModule (copy)
	local PositionResult = p4:position()
	
	if LinkScannerModule.scanLinkTitle(p4) then
		local Content = p4:getSource(PositionResult, p4:position()):getContent()
		
		return EscapingModule.unescapeString((SubFunction(Content, 2, #Content - 1)))
	else
		return nil
	end
end

local function parseInlineDestinationTitle(Scanner)
	-- upvalues: parseLinkDestination (copy), parseLinkTitle (copy), Module1 (copy)
	if not Scanner:nextChar(40) then
		return nil
	end
	Scanner:whitespace()
	local ParseLinkDestinationResult = parseLinkDestination(Scanner)
	
	if ParseLinkDestinationResult == nil then
		return nil
	end
	local Title = nil
	
	if Scanner:whitespace() >= 1 then
		Title = parseLinkTitle(Scanner)
		Scanner:whitespace()
	end
	if Scanner:nextChar(41) then
		return Module1.new(ParseLinkDestinationResult, Title)
	else
		return nil
	end
end

function Module:parseLinkInfo(p4, TextEnd)
	-- upvalues: parseInlineDestinationTitle (copy), Module2 (copy), Module (copy)
	local Scanner = self._scanner
	local PositionResult = Scanner:position()
	local ParseInlineDestinationTitleResult = parseInlineDestinationTitle(Scanner)
	
	if ParseInlineDestinationTitleResult ~= nil then
		return Module2.new(p4.markerNode, p4.bracketNode, Scanner, p4.contentPosition, TextEnd, nil, ParseInlineDestinationTitleResult.destination, ParseInlineDestinationTitleResult.title, PositionResult)
	end
	Scanner:setPosition(PositionResult)
	local ParseLinkLabelResult = Module.parseLinkLabel(Scanner)
	
	if ParseLinkLabelResult == nil then
		Scanner:setPosition(PositionResult)
	end
	if p4.bracketAfter and (ParseLinkLabelResult == nil or ParseLinkLabelResult == "") and p4.markerNode == nil then
		return nil
	else
		return Module2.new(p4.markerNode, p4.bracketNode, Scanner, p4.contentPosition, TextEnd, ParseLinkLabelResult, nil, nil, PositionResult)
	end
end

function Module:wrapBracket(p4, Node, IsIncludeMarker)
	local Scanner = self._scanner
	
	if self._limitInlineNesting and self._maxInlineNesting <= p4.contentNestingDepth then
		return nil
	end
	local Next1 = p4.bracketNode:getNext()
	while Next1 ~= nil do
		local Next2 = Next1:getNext()
		Node:appendChild(Next1)
		Next1 = Next2
	end
	if self._includeSourceSpans then
		Node:setSourceSpans(Scanner:getSource(if IsIncludeMarker and p4.markerPosition ~= nil then p4.markerPosition else p4.bracketPosition, Scanner:position()):getSourceSpans())
	end
	self:processDelimiters(p4.previousDelimiter)
	self:mergeChildTextNodes(Node)
	
	if IsIncludeMarker and p4.markerNode ~= nil then
		p4.markerNode:unlink()
	end
	p4.bracketNode:unlink()
	self:removeLastBracket()
	self:recordNestingDepth(Node, p4.contentNestingDepth + 1)
	
	if p4.markerNode == nil then
		self:disallowPreviousLinks()
	end
	return Node
end

function Module:replaceBracket(p5, Node, IsIncludeMarker)
	local Scanner = self._scanner
	while self._lastDelimiter ~= nil and self._lastDelimiter ~= p5.previousDelimiter do
		self:removeDelimiterKeepNode(self._lastDelimiter)
	end
	if self._includeSourceSpans then
		Node:setSourceSpans(Scanner:getSource(if IsIncludeMarker and p5.markerPosition ~= nil then p5.markerPosition else p5.bracketPosition, Scanner:position()):getSourceSpans())
	end
	self:removeLastBracket()
	local MarkerNode = if IsIncludeMarker and p5.markerNode ~= nil then p5.markerNode else p5.bracketNode
	while MarkerNode ~= nil do
		local Next1 = MarkerNode:getNext()
		MarkerNode:unlink()
		MarkerNode = Next1
	end
	self:recordNestingDepth(Node, self:nestingDepthOfSiblings(Node:getFirstChild(), nil) + 1)
	
	if p5.markerNode == nil or not IsIncludeMarker then
		self:disallowPreviousLinks()
	end
	return Node
end

function Module:addBracket(_lastBracket)
	if self._lastBracket ~= nil then
		self._lastBracket.bracketAfter = true
	end
	self._lastBracket = _lastBracket
end

function Module:removeLastBracket()
	local LastBracket = self._lastBracket
	self._lastBracket = LastBracket.previous
	
	if self._lastBracket ~= nil and self._lastBracket.contentNestingDepth < LastBracket.contentNestingDepth then
		self._lastBracket.contentNestingDepth = LastBracket.contentNestingDepth
	end
end

function Module:disallowPreviousLinks()
	local LastBracket = self._lastBracket
	while LastBracket ~= nil and not self._disallowWalked[LastBracket] do
		self._disallowWalked[LastBracket] = true
		
		if LastBracket.markerNode == nil then
			LastBracket.allowed = false
		end
		LastBracket = LastBracket.previous
	end
end

local function codePointCount(p6)
	-- upvalues: GsubFunction (copy)
	local _, v1 = GsubFunction(p6, "[^\128-\191]", "")
	
	return v1
end

function Module:parseLinkLabel()
	-- upvalues: LinkScannerModule (copy), GsubFunction (copy)
	if not self:nextChar(91) then
		return nil
	end
	local PositionResult = self:position()
	
	if not LinkScannerModule.scanLinkLabelContent(self) then
		return nil
	end
	local PositionResult1 = self:position()
	
	if self:nextChar(93) then
		local Content = self:getSource(PositionResult, PositionResult1):getContent()
		local _, A = GsubFunction(Content, "[^\128-\191]", "")
		
		return if A > 999 then nil else Content
	else
		return nil
	end
end

function Module:parseLineBreak()
	-- upvalues: NodesModule (copy)
	self._scanner:next()
	local IsHardLineBreak: boolean = self._trailingSpaces >= 2 and self._enabledInlineTypes.HardLineBreak == true
	self._trailingSpaces = 0
	
	if IsHardLineBreak then
		return NodesModule.HardLineBreak()
	else
		return NodesModule.SoftLineBreak()
	end
end

function Module:parseText()
	-- upvalues: End (copy), CharactersModule (copy), SubFunction (copy), NodesModule (copy)
	local Scanner = self._scanner
	local SpecialCharacters = self._specialCharacters
	local PositionResult = Scanner:position()
	Scanner:next()
	local PeekResult = nil
	while true do
		PeekResult = Scanner:peek()
		if PeekResult == End or SpecialCharacters[PeekResult] then break end
		Scanner:next()
	end
	local Source = Scanner:getSource(PositionResult, Scanner:position())
	local Content = Source:getContent()
	
	if PeekResult == 10 then
		local NewSkipBackwardsResult = CharactersModule.skipBackwards(32, Content, #Content - 1, 0) + 1
		self._trailingSpaces = #Content - NewSkipBackwardsResult
		Content = SubFunction(Content, 1, NewSkipBackwardsResult)
	elseif PeekResult == End then
		Content = SubFunction(Content, 1, CharactersModule.skipSpaceTabBackwards(Content, #Content - 1, 0) + 1)
	end
	local TextResult = NodesModule.Text(Content)
	TextResult:setSourceSpans(Source:getSourceSpans())
	
	return TextResult
end

local Methods = {
	new = function(Scale: number, p6): number
		return Scale * 6 + p6
	end
}
local Module3 = {}
Module3.__index = Module3

function Module3.new(Characters, CanOpen, CanClose)
	-- upvalues: Module3 (copy)
	return (setmetatable({
		characters = Characters,
		canOpen = CanOpen,
		canClose = CanClose
	}, Module3))
end

function Module:scanDelimiters(p6, ClosingCharacter)
	-- upvalues: End (copy), CharactersModule (copy), Module3 (copy)
	local Scanner = self._scanner
	local PeekPreviousCodePointResult = Scanner:peekPreviousCodePoint()
	local PositionResult = Scanner:position()
	
	if Scanner:matchMultiple(ClosingCharacter) < p6:getMinLength() then
		Scanner:setPosition(PositionResult)
		
		return nil
	end
	local Characters = {}
	Scanner:setPosition(PositionResult)
	local PositionResult1 = PositionResult
	while Scanner:nextChar(ClosingCharacter) do
		table.insert(Characters, self:text(Scanner:getSource(PositionResult1, Scanner:position())))
		PositionResult1 = Scanner:position()
	end
	local PeekCodePointResult = Scanner:peekCodePoint()
	local IsPeekPreviousCodePointResultMatch = PeekPreviousCodePointResult == End or CharactersModule.isPunctuationCodePoint(PeekPreviousCodePointResult)
	local IsPeekPreviousCodePointResultMatch1 = PeekPreviousCodePointResult == End or CharactersModule.isWhitespaceCodePoint(PeekPreviousCodePointResult)
	local IsPeekCodePointResultMatch = PeekCodePointResult == End or CharactersModule.isPunctuationCodePoint(PeekCodePointResult)
	local IsPeekCodePointResultMatch1 = PeekCodePointResult == End or CharactersModule.isWhitespaceCodePoint(PeekCodePointResult)
	local NoIsPeekCodePointResultMatch = not IsPeekCodePointResultMatch1 and (not IsPeekCodePointResultMatch or (IsPeekPreviousCodePointResultMatch1 or IsPeekPreviousCodePointResultMatch))
	local NoIsPeekPreviousCodePointResultMatch = not IsPeekPreviousCodePointResultMatch1 and (not IsPeekPreviousCodePointResultMatch or (IsPeekCodePointResultMatch1 or IsPeekCodePointResultMatch))
	local NoNoIsPeekPreviousCodePointResultMatch = nil
	local NoNoIsPeekCodePointResultMatch = nil
	
	if ClosingCharacter == 95 then
		NoNoIsPeekPreviousCodePointResultMatch = NoIsPeekCodePointResultMatch and (not NoIsPeekPreviousCodePointResultMatch or IsPeekPreviousCodePointResultMatch)
		NoNoIsPeekCodePointResultMatch = NoIsPeekPreviousCodePointResultMatch and (not NoIsPeekCodePointResultMatch or IsPeekCodePointResultMatch)
	else
		NoNoIsPeekPreviousCodePointResultMatch = NoIsPeekCodePointResultMatch and ClosingCharacter == p6:getOpeningCharacter()
		NoNoIsPeekCodePointResultMatch = NoIsPeekPreviousCodePointResultMatch and ClosingCharacter == p6:getClosingCharacter()
	end
	return Module3.new(Characters, NoNoIsPeekPreviousCodePointResultMatch, NoNoIsPeekCodePointResultMatch)
end

function Module:processDelimiters(Previous)
	-- upvalues: Methods (copy)
	local Previouses = {}
	local LastDelimiter = self._lastDelimiter
	local Largest = nil
	local Next1 = nil
	local Flag = nil
	local Previous2 = nil
	local ContentNestingDepth = nil
	while LastDelimiter ~= nil and LastDelimiter.previous ~= Previous do
		LastDelimiter = LastDelimiter.previous
	end
	while LastDelimiter ~= nil do
		local DelimiterProcessor = self._delimiterProcessors[LastDelimiter.delimiterChar]
		
		if not LastDelimiter:canClose() or DelimiterProcessor == nil then
			LastDelimiter = LastDelimiter.next
			continue
		end
		local NewMethods = Methods.new(LastDelimiter.delimiterChar, LastDelimiter:originalLength() % 3 + (if LastDelimiter:canOpen() then 3 else 0))
		local Previous1 = Previouses[NewMethods]
		local DelimiterIndex = if Previous1 == nil or DelimiterProcessor._rejectsByMultipleOf3Rule ~= true then nil else self._delimiterIndexes[Previous1]
		local OpeningCharacter = DelimiterProcessor:getOpeningCharacter()
		local ProcessResult = 0
		Flag = false
		ContentNestingDepth = 0
		Next1 = nil
		Previous2 = LastDelimiter.previous
		local Closer = LastDelimiter:getCloser()
		Largest = 0
		while Previous2 ~= nil and (Previous2 ~= Previous and Previous2 ~= Previous1 and (DelimiterIndex == nil or DelimiterIndex < self._delimiterIndexes[Previous2])) do
			if self._limitInlineNesting then
				Largest = math.max(Largest, self:nestingDepthOfSiblings(Previous2:getOpener():getNext(), Closer))
				Closer = Previous2:getOpener()
				
				if self._maxInlineNesting <= Largest then break end
			end
			if Previous2:canOpen() and Previous2.delimiterChar == OpeningCharacter then
				ProcessResult = DelimiterProcessor:process(Previous2, LastDelimiter)
				
				if ProcessResult > 0 then
					Flag = true
					ContentNestingDepth = Largest + 1
					Next1 = Previous2:getOpener():getNext()
					break
				end
			end
			Previous2 = Previous2.previous
		end
		if Flag then
			local Previous3 = Previous2
			
			for _ = 0, ProcessResult - 1 do
				table.remove(Previous3.characters):unlink()
			end
			for _ = 0, ProcessResult - 1 do
				table.remove(LastDelimiter.characters, 1):unlink()
			end
			self:removeDelimitersBetween(Previous3, LastDelimiter)
			
			if Next1 ~= nil then
				self:recordNestingDepth(Next1, ContentNestingDepth)
			end
			if Previous3:length() == 0 then
				self:removeDelimiterAndNodes(Previous3)
			end
			if LastDelimiter:length() ~= 0 then continue end
			local Next2 = LastDelimiter.next
			self:removeDelimiterAndNodes(LastDelimiter)
			LastDelimiter = Next2
			continue
		else
			Previouses[NewMethods] = LastDelimiter.previous
			
			if not LastDelimiter:canOpen() then
				self:removeDelimiterKeepNode(LastDelimiter)
			end
			LastDelimiter = LastDelimiter.next
		end
	end
	while self._lastDelimiter ~= nil and self._lastDelimiter ~= Previous do
		self:removeDelimiterKeepNode(self._lastDelimiter)
	end
end

function Module:recordNestingDepth(Next1, ContentNestingDepth)
	if not self._limitInlineNesting then return end
	self._nestingDepths[Next1] = ContentNestingDepth
	
	if self._lastBracket ~= nil and self._lastBracket.contentNestingDepth < ContentNestingDepth then
		self._lastBracket.contentNestingDepth = ContentNestingDepth
	end
end

function Module:nestingDepthOfSiblings(Next1, Closer): number
	local A = 0
	local Next2 = Next1
	while Next2 ~= nil and Next2 ~= Closer do
		local NestingDepth = self._nestingDepths[Next2]
		
		if NestingDepth ~= nil and A < NestingDepth then
			A = NestingDepth
		end
		Next2 = Next2:getNext()
	end
	return A
end

function Module:removeDelimitersBetween(Previous, LastDelimiter)
	local Previous1 = LastDelimiter.previous
	while Previous1 ~= nil and Previous1 ~= Previous do
		local Previous2 = Previous1.previous
		self:removeDelimiterKeepNode(Previous1)
		Previous1 = Previous2
	end
end

function Module:removeDelimiterAndNodes(LastDelimiter)
	self:removeDelimiter(LastDelimiter)
end

function Module:removeDelimiterKeepNode(LastDelimiter)
	self:removeDelimiter(LastDelimiter)
end

function Module:removeDelimiter(p7)
	if p7.previous ~= nil then
		p7.previous.next = p7.next
	end
	if p7.next == nil then
		self._lastDelimiter = p7.previous
	else
		p7.next.previous = p7.previous
	end
end

function Module:mergeChildTextNodes(p7)
	if p7:getFirstChild() == nil then return end
	local List = { p7 }
	while #List > 0 do
		self:mergeTextNodesInclusive(table.remove(List), List)
	end
end

function Module:mergeTextNodesInclusive(Removed, List)
	local v1 = nil
	local v2 = nil
	local Total = 0
	local FirstChild = Removed:getFirstChild()
	local LastChild = Removed:getLastChild()
	while FirstChild ~= nil do
		if FirstChild.kind == "Text" then
			local FirstChild1 = FirstChild
			
			if v1 == nil then
				v1 = FirstChild1
			end
			Total += #FirstChild1.literal
			v2 = FirstChild1
		else
			self:mergeIfNeeded(v1, v2, Total)
			v1 = nil
			v2 = nil
			Total = 0
			
			if FirstChild:getFirstChild() ~= nil then
				table.insert(List, FirstChild)
			end
		end
		if FirstChild == LastChild then break end
		FirstChild = FirstChild:getNext()
	end
	self:mergeIfNeeded(v1, v2, Total)
end

function Module:mergeIfNeeded(p8, p9, _)
	-- upvalues: SourceSpansModule (copy)
	if p8 ~= nil and p9 ~= nil and p8 ~= p9 then
		local Literals = { p8.literal }
		local Index = 1
		local v3 = nil
		
		if self._includeSourceSpans then
			local NewSourceSpans = SourceSpansModule.new()
			NewSourceSpans:addAll(p8:getSourceSpans())
			v3 = NewSourceSpans
		end
		local Next1 = p8:getNext()
		local Next2 = p9:getNext()
		while Next1 ~= Next2 do
			local Next3 = Next1
			Index += 1
			Literals[Index] = Next3.literal
			
			if v3 ~= nil then
				v3:addAll(Next3:getSourceSpans())
			end
			Next1 = Next3:getNext()
			Next3:unlink()
		end
		p8.literal = table.concat(Literals)
		
		if v3 ~= nil then
			p8:setSourceSpans(v3:getSourceSpans())
		end
	end
end

return Module