local CommonMark = script:FindFirstAncestor("CommonMark")
local BlockContinueModule = require(CommonMark.parser.block.BlockContinue)
local _ = require(CommonMark.parser.block.BlockParserFactory)
local BlockStartModule = require(CommonMark.parser.block.BlockStart)
local CharactersModule = require(CommonMark.text.Characters)
local _ = require(CommonMark.parser.InlineParser)
local _ = require(CommonMark.parser.block.MatchedBlockParser)
local _ = require(CommonMark.node.Node)
local _ = require(CommonMark.parser.block.ParserState)
local SourceLineModule = require(CommonMark.parser.SourceLine)
local SourceLinesModule = require(CommonMark.parser.SourceLines)
local _ = require(CommonMark.node.SourceSpan)
local TableBlockModule = require(CommonMark.ext.gfm.tables.TableBlock)
local TableBodyModule = require(CommonMark.ext.gfm.tables.TableBody)
local TableCellModule = require(CommonMark.ext.gfm.tables.TableCell)
local TableHeadModule = require(CommonMark.ext.gfm.tables.TableHead)
local TableRowModule = require(CommonMark.ext.gfm.tables.TableRow)
local ByteFunction = string.byte
local ConcatFunction = table.concat
local self = setmetatable({}, {
	__index = require(CommonMark.parser.block.AbstractBlockParser)
})
self.__index = self

local function new(_columns, p1, _maxCells)
	-- upvalues: TableBlockModule (copy), self (copy)
	return (setmetatable({
		_cells = 0,
		_canHaveLazyContinuationLines = true,
		_block = TableBlockModule(),
		_rowLines = { p1 },
		_columns = _columns,
		_maxCells = _maxCells
	}, self))
end

function self.canHaveLazyContinuationLines(p1)
	return p1._canHaveLazyContinuationLines
end

function self.getBlock(p1)
	return p1._block
end

function self.tryContinue(p1, p2)
	-- upvalues: CharactersModule (copy), BlockContinueModule (copy)
	local Content = p2:getLine():getContent()
	local FindResult: number = CharactersModule.find(124, Content, p2:getNextNonSpaceIndex())
	
	if FindResult == -1 then
		return BlockContinueModule.none()
	elseif FindResult == p2:getNextNonSpaceIndex() and CharactersModule.skipSpaceTab(Content, FindResult + 1, #Content) == #Content then
		p1._canHaveLazyContinuationLines = false
		
		return BlockContinueModule.none()
	else
		return BlockContinueModule.atIndex(p2:getIndex())
	end
end

function self.addLine(p1, p2)
	table.insert(p1._rowLines, p2)
end

local function _(List, Text: string, p1: number, EndIndex: number)
	if p1 < EndIndex then
		table.insert(List, (string.sub(Text, p1 + 1, EndIndex)))
	end
end

local function split(p1)
	-- upvalues: CharactersModule (copy), ByteFunction (copy), SourceLineModule (copy), ConcatFunction (copy)
	local Content: string = p1:getContent()
	local SkipSpaceTabResult: number = CharactersModule.skipSpaceTab(Content, 0, #Content)
	local SkipSpaceTabResult1: number = SkipSpaceTabResult
	local CountContent = #Content
	
	if ByteFunction(Content, SkipSpaceTabResult + 1) == 124 then
		SkipSpaceTabResult1 = SkipSpaceTabResult + 1
		CountContent = CharactersModule.skipSpaceTabBackwards(Content, #Content - 1, SkipSpaceTabResult1) + 1
	end
	local List = {}
	local List1 = {}
	local EndIndex: number = SkipSpaceTabResult1
	local SkipSpaceTabResult2: number = SkipSpaceTabResult1
	while EndIndex < CountContent do
		local ByteResult = ByteFunction(Content, EndIndex + 1)
		
		if ByteResult == 92 then
			if SkipSpaceTabResult2 < EndIndex then
				table.insert(List1, (string.sub(Content, SkipSpaceTabResult2 + 1, EndIndex)))
			end
			if EndIndex + 1 < CountContent and ByteFunction(Content, EndIndex + 2) == 124 then
				table.insert(List1, "|")
				EndIndex += 1
			else
				table.insert(List1, "\\")
			end
			SkipSpaceTabResult2 = EndIndex + 1
		elseif ByteResult == 124 then
			if SkipSpaceTabResult2 < EndIndex then
				table.insert(List1, (string.sub(Content, SkipSpaceTabResult2 + 1, EndIndex)))
			end
			table.insert(List, SourceLineModule.of(ConcatFunction(List1), p1:substring(SkipSpaceTabResult1, EndIndex):getSourceSpan()))
			table.clear(List1)
			SkipSpaceTabResult1 = EndIndex + 1
			SkipSpaceTabResult2 = EndIndex + 1
		end
		EndIndex += 1
	end
	if SkipSpaceTabResult2 < CountContent then
		table.insert(List1, (string.sub(Content, SkipSpaceTabResult2 + 1, CountContent)))
	end
	if #List1 > 0 then
		table.insert(List, SourceLineModule.of(ConcatFunction(List1), p1:substring(SkipSpaceTabResult1, #p1:getContent()):getSourceSpan()))
	end
	return List
end

local function parseCell(p2, p3, p4: number, p5)
	-- upvalues: TableCellModule (copy), CharactersModule (copy), SourceLinesModule (copy)
	local MaxCells = p2._maxCells
	
	if MaxCells ~= nil then
		if MaxCells <= p2._cells then
			error(`Aborting parsing because maximum number of cells reached (maxCells = {MaxCells})`, 0)
		end
		p2._cells += 1
	end
	local NewTableCell = TableCellModule.new()
	local SourceSpan = p3:getSourceSpan()
	
	if SourceSpan ~= nil then
		NewTableCell:addSourceSpan(SourceSpan)
	end
	local Column = p2._columns[p4 + 1]
	
	if Column ~= nil then
		NewTableCell.alignment = Column.alignment
		NewTableCell.width = Column.width
	end
	local Content = p3:getContent()
	local SkipSpaceTabResult = CharactersModule.skipSpaceTab(Content, 0, #Content)
	p5:parse(SourceLinesModule.of(p3:substring(SkipSpaceTabResult, CharactersModule.skipSpaceTabBackwards(Content, #Content - 1, SkipSpaceTabResult) + 1)), NewTableCell)
	
	return NewTableCell
end

function self.parseInlines(p2, p3)
	-- upvalues: TableHeadModule (copy), TableRowModule (copy), split (copy), parseCell (copy), SourceLineModule (copy), TableBodyModule (copy)
	local Block = p2._block
	local RowLines = p2._rowLines
	local SourceSpans = Block:getSourceSpans()
	local SourceSpan = SourceSpans[1]
	local TableHeadModuleResult = TableHeadModule()
	
	if SourceSpan ~= nil then
		TableHeadModuleResult:addSourceSpan(SourceSpan)
	end
	Block:appendChild(TableHeadModuleResult)
	local TableRowModuleResult = TableRowModule()
	TableRowModuleResult:setSourceSpans(TableHeadModuleResult:getSourceSpans())
	TableHeadModuleResult:appendChild(TableRowModuleResult)
	local SplitResult = split(RowLines[1])
	local CountSplitResult = #SplitResult
	
	for i = 0, CountSplitResult - 1 do
		local ParseCellResult = parseCell(p2, SplitResult[i + 1], i, p3)
		ParseCellResult.header = true
		TableRowModuleResult:appendChild(ParseCellResult)
	end
	local v1 = nil
	
	for i1 = 2, #RowLines - 1 do
		local SourceSpan1 = SourceSpans[i1 + 1]
		local SplitResult1 = split(RowLines[i1 + 1])
		local TableRowModuleResult1 = TableRowModule()
		
		if SourceSpan1 ~= nil then
			TableRowModuleResult1:addSourceSpan(SourceSpan1)
		end
		for i2 = 0, CountSplitResult - 1 do
			TableRowModuleResult1:appendChild((parseCell(p2, SplitResult1[i2 + 1] or SourceLineModule.of("", nil), i2, p3)))
		end
		if v1 == nil then
			v1 = TableBodyModule()
			Block:appendChild(v1)
		end
		v1:appendChild(TableRowModuleResult1)
		
		if SourceSpan1 ~= nil then
			v1:addSourceSpan(SourceSpan1)
		end
	end
end

local function parseSeparator(Content)
	-- upvalues: ByteFunction (copy), TableCellModule (copy)
	local List = {}
	local Count = 0
	local Flag = false
	local Count1 = 0
	local Count2 = 0
	local CountContent = #Content
	while Count1 < CountContent do
		local ByteResult = ByteFunction(Content, Count1 + 1)
		
		if ByteResult == 124 then
			Count1 += 1
			Count += 1
			
			if Count > 1 then
				return nil
			end
			Flag = true
		elseif ByteResult == 45 or ByteResult == 58 then
			if Count == 0 and #List > 0 then
				return nil
			end
			local Flag1 = false
			local Flag11 = false
			
			if ByteResult == 58 then
				Flag1 = true
				Count1 += 1
				Count2 += 1
			end
			local Flag2 = false
			while Count1 < CountContent and ByteFunction(Content, Count1 + 1) == 45 do
				Count1 += 1
				Count2 += 1
				Flag2 = true
			end
			if not Flag2 then
				return nil
			end
			if Count1 < CountContent and ByteFunction(Content, Count1 + 1) == 58 then
				Flag11 = true
				Count1 += 1
				Count2 += 1
			end
			table.insert(List, {
				alignment = if Flag1 and Flag11 then TableCellModule.Alignment.CENTER elseif Flag1 then TableCellModule.Alignment.LEFT elseif Flag11 then TableCellModule.Alignment.RIGHT else nil,
				width = Count2
			})
			Count2 = 0
			Count = 0
		else
			if ByteResult ~= 32 and ByteResult ~= 9 then
				return nil
			end
			Count1 += 1
		end
	end
	return if Flag then List else nil
end

local Module = {}
Module.__index = Module

function Module.new(_maxCells)
	-- upvalues: Module (copy)
	return (setmetatable({ _maxCells = _maxCells }, Module))
end

function Module:tryStart(p4, p5)
	-- upvalues: BlockStartModule (copy), CharactersModule (copy), parseSeparator (copy), split (copy), new (copy)
	local Lines = p5:getParagraphLines():getLines()
	
	if #Lines == 0 then
		return BlockStartModule.none()
	end
	if CharactersModule.find(124, Lines[#Lines]:getContent(), 0) ~= -1 then
		local Line = p4:getLine()
		local ParseSeparatorResult = parseSeparator(Line:substring(p4:getIndex(), #Line:getContent()):getContent())
		
		if ParseSeparatorResult ~= nil and #ParseSeparatorResult > 0 then
			local Line1 = Lines[#Lines]
			
			if #split(Line1) <= #ParseSeparatorResult then
				return BlockStartModule.of((new(ParseSeparatorResult, Line1, self._maxCells))):atIndex(p4:getIndex()):replaceParagraphLines(1)
			end
		end
	end
	return BlockStartModule.none()
end

self.Factory = Module

return self