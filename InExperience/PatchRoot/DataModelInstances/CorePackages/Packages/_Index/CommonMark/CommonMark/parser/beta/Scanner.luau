-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local CommonMark = script:FindFirstAncestor("CommonMark")
local _ = require(CommonMark.text.CharMatcher)
local PositionModule = require(CommonMark.parser.beta.Position)
local SourceLineModule = require(CommonMark.parser.SourceLine)
local SourceLinesModule = require(CommonMark.parser.SourceLines)
local _ = require(CommonMark.node.SourceSpan)
local Utf8Module = require(CommonMark.internal.port.Utf8)
local ByteFunction = string.byte
local CharFunction = string.char
local FindFunction = string.find
local SubFunction = string.sub
local Module = {}
Module.__index = Module
Module.END = 0

function Module.new(_lines, _lineIndex: number, _index)
	-- upvalues: SourceLineModule (copy), Module (copy)
	local Meta = setmetatable({
		_lineLength = 0,
		_lines = _lines,
		_lineIndex = _lineIndex,
		_index = _index,
		_line = SourceLineModule.of("", nil)
	}, Module)
	
	if #_lines > 0 then
		Meta:checkPosition(_lineIndex, _index)
		Meta:setLine(_lines[_lineIndex + 1])
	end
	return Meta
end

function Module:of()
	-- upvalues: Module (copy)
	return Module.new(self:getLines(), 0, 0)
end

function Module:peek()
	-- upvalues: ByteFunction (copy)
	if self._index < self._lineLength then
		return ByteFunction(self._line:getContent(), self._index + 1)
	else
		return if self._lineIndex < #self._lines - 1 then 10 else 0
	end
end

function Module:peekCodePoint()
	-- upvalues: Utf8Module (copy)
	if self._index < self._lineLength then
		return Utf8Module.codePointAt(self._line:getContent(), self._index)
	else
		return if self._lineIndex < #self._lines - 1 then 10 else 0
	end
end

function Module:peekPreviousCodePoint()
	-- upvalues: Utf8Module (copy)
	if self._index > 0 then
		return Utf8Module.codePointBefore(self._line:getContent(), self._index)
	else
		return if self._lineIndex > 0 then 10 else 0
	end
end

function Module:hasNext(): boolean
	return self._index < self._lineLength or self._lineIndex < #self._lines - 1
end

function Module:next()
	-- upvalues: SourceLineModule (copy)
	self._index += 1
	
	if self._lineLength < self._index then
		self._lineIndex += 1
		
		if self._lineIndex < #self._lines then
			self:setLine(self._lines[self._lineIndex + 1])
		else
			self:setLine(SourceLineModule.of("", nil))
		end
		self._index = 0
	end
end

function Module:nextChar(p1): boolean
	if self:peek() == p1 then
		self:next()
		
		return true
	else
		return false
	end
end

function Module:nextString(p1): boolean
	-- upvalues: SubFunction (copy)
	if not (self._index < self._lineLength and self._index + #p1 <= self._lineLength) then
		return false
	elseif SubFunction(self._line:getContent(), self._index + 1, self._index + #p1) == p1 then
		self._index += #p1
		
		return true
	else
		return false
	end
end

function Module:matchMultiple(p1): number
	local Count = 0
	while self:peek() == p1 do
		Count += 1
		self:next()
	end
	return Count
end

function Module:match(p2): number
	local Count = 0
	while p2:matches(self:peek()) do
		Count += 1
		self:next()
	end
	return Count
end

function Module:whitespace(): number
	local Count = 0
	while true do
		local PeekResult = self:peek()
		if PeekResult ~= 32 and (PeekResult ~= 9 and PeekResult ~= 10 and PeekResult ~= 11 and PeekResult ~= 12 and PeekResult ~= 13) then
			break
		end
		Count += 1
		self:next()
	end
	return Count
end

local T = {}

local function findCharPattern(A: number) --[[ Line: 208 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (copy), CharFunction (copy)
	local Entry = T[A]
	
	if Entry == nil then
		local Enabled: boolean = A >= 48 and A <= 57 or (A >= 65 and A <= 90 or A >= 97 and A <= 122)
		Entry = "[\0" .. (if Enabled then "" else "%") .. CharFunction(A) .. "]"
		T[A] = Entry
	end
	return Entry
end

function Module:findChar(p3: number): number
	-- upvalues: FindFunction (copy), T (copy), CharFunction (copy), findCharPattern (copy)
	local NewIndex = 0
	while true do
		if self._index < self._lineLength then
			local Content = self._line:getContent()
			local FindResult: number = FindFunction(Content, findCharPattern(p3), self._index + 1)
			local LineLength = if FindResult == nil then self._lineLength else FindResult - 1
			NewIndex += LineLength - self._index
			self._index = LineLength
		end
		local PeekResult = self:peek()
		
		if PeekResult == 0 then
			return -1
		elseif PeekResult == p3 then
			return NewIndex
		else
			NewIndex += 1
			self:next()
		end
	end
end

function Module:findMatcher(p4): number
	local Count = 0
	while true do
		local PeekResult = self:peek()
		if PeekResult == 0 then
			return -1
		elseif not p4:matches(PeekResult) then
			Count += 1
			self:next()
		else
			return Count
		end
	end
end

function Module:position()
	-- upvalues: PositionModule (copy)
	return PositionModule.new(self._lineIndex, self._index)
end

function Module:setPosition(p5)
	self:checkPosition(p5.lineIndex, p5.index)
	self._lineIndex = p5.lineIndex
	self._index = p5.index
	self:setLine(self._lines[self._lineIndex + 1])
end

function Module:getSource(p5, p6)
	-- upvalues: SubFunction (copy), SourceLinesModule (copy), SourceLineModule (copy)
	if p5.lineIndex == p6.lineIndex then
		local Line = self._lines[p5.lineIndex + 1]
		local Content = Line:getContent()
		
		if p5.index < 0 or p6.index < p5.index or #Content < p6.index then
			error(`begin {p5.index}, end {p6.index}, length {#Content}`)
		end
		local SubResult = SubFunction(Content, p5.index + 1, p6.index)
		local SubSpanResult = nil
		local SourceSpan = Line:getSourceSpan()
		
		if SourceSpan ~= nil then
			SubSpanResult = SourceSpan:subSpan(p5.index, p6.index)
		end
		return SourceLinesModule.of(SourceLineModule.of(SubResult, SubSpanResult))
	else
		local EmptyResult = SourceLinesModule.empty()
		local Line1 = self._lines[p5.lineIndex + 1]
		EmptyResult:addLine(Line1:substring(p5.index, #Line1:getContent()))
		
		for i = p5.lineIndex + 1, p6.lineIndex - 1 do
			EmptyResult:addLine(self._lines[i + 1])
		end
		EmptyResult:addLine(self._lines[p6.lineIndex + 1]:substring(0, p6.index))
		
		return EmptyResult
	end
end

function Module:setLine(Line)
	self._line = Line
	self._lineLength = #Line:getContent()
end

function Module:checkPosition(LineIndex: number, Index: number)
	if LineIndex < 0 or #self._lines <= LineIndex then
		error(`Line index {LineIndex} out of range, number of lines: {#self._lines}`)
	end
	local Line = self._lines[LineIndex + 1]
	
	if Index < 0 or #Line:getContent() < Index then
		error(`Index {Index} out of range, line length: {#Line:getContent()}`)
	end
end

return Module