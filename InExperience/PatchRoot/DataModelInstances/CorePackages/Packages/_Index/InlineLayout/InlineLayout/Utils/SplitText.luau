-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local TextSplitByModule = require(script:FindFirstAncestor("Utils").Parent.Enums.TextSplitBy)

local function isWhitespace(Segment): boolean --[[ Line: 9 | Recovered 1 call inlined by the compiler ]]
	return Segment:match("%s") ~= nil
end

local function codepointEnd(p1, CodepointIndex: number): number --[[ Line: 14 | Recovered 1 call inlined by the compiler ]]
	local OffsetResult = utf8.offset(p1, CodepointIndex + 1)
	
	return if OffsetResult == nil then #p1 else OffsetResult - 1
end

local Module = {}
Module.__index = Module

function Module.new(_text, p1, p2, p3)
	-- upvalues: Module (copy)
	local Meta = setmetatable({}, Module)
	Meta._text = _text
	Meta._initialGuess = Meta:_guessInitialBreak(p1, p2, p3)
	Meta._index = Meta._initialGuess
	Meta:setDirection(1)
	
	return Meta
end

function Module:_guessInitialBreak(_, p1, Scale): number
	return (math.max(math.floor(#self._text * Scale / p1), 1))
end

function Module:findPossibleBreak()
	-- upvalues: isWhitespace (copy)
	local Index = self._index
	while self.direction == 1 and Index <= #self._text or self.direction == -1 and Index > 0 do
		if isWhitespace(self._text:sub(Index, Index)) then
			self._index = Index + self._step
			
			return Index - 1
		end
		Index += self._step
	end
	return Index
end

function Module:setDirection(Direction)
	self.direction = Direction
	
	if Direction ~= 1 then
		self._index = self._initialGuess
	end
	self._step = if Direction == 1 then 1 else -1
end

local Module1 = {}
Module1.__index = Module1

function Module1.new(_text, p1, p2, p3)
	-- upvalues: Module1 (copy)
	local Meta = setmetatable({}, Module1)
	Meta._text = _text
	Meta._initialGuess = Meta:_guessInitialBreak(p1, p2, p3)
	Meta._codepointIndex = Meta._initialGuess
	Meta._step = 0
	
	return Meta
end

function Module1:_guessInitialBreak(Scale, p1, Scale1): number
	return (math.max(math.floor(Scale * Scale1 / p1), 1))
end

function Module1:findPossibleBreak(): number
	-- upvalues: codepointEnd (copy)
	self._codepointIndex += self._step
	local Text = self._text
	
	return codepointEnd(Text, self._codepointIndex)
end

function Module1:setDirection(Direction)
	self.direction = Direction
	self._step = if Direction == 1 then 1 else -1
end

local function splitWith(p1, Callback, Text: string, Length, p2, p3)
	local NewResult = p1.new(Text, Length, p2, p3)
	local PossibleBreak = NewResult:findPossibleBreak()
	local Segment = Text:sub(1, PossibleBreak)
	local A: number = if p3 < Callback(Segment) then -1 else 1
	local PossibleBreak1: number = PossibleBreak
	NewResult:setDirection(A)
	local Count = 0
	while Count < Length do
		PossibleBreak = NewResult:findPossibleBreak()
		Segment = Text:sub(1, PossibleBreak)
		local B: number = if p3 < Callback(Segment) then -1 else 1
		
		if A == B then
			A = B
			PossibleBreak1 = PossibleBreak
			Count += 1
			continue
		elseif A == 1 then
			PossibleBreak = PossibleBreak1
			Segment = Text:sub(1, PossibleBreak)
			
			return Segment, PossibleBreak
		else
			break
		end
	end
	return Segment, PossibleBreak
end

return function(Word, Callback, Text: string, p4)
	-- upvalues: TextSplitByModule (copy), Module (copy), Module1 (copy), splitWith (copy)
	local Length = utf8.len(Text)
	
	if Length == nil then
		warn("Failed to get string length, it is probably malformed or non utf8")
		
		return Text
	end
	local CallbackResult = Callback(Text)
	
	if CallbackResult <= p4 then
		return Text
	end
	local SplitWithResult, SplitWithResult2 = splitWith(if Word == TextSplitByModule.Word then Module else Module1, Callback, Text, Length, CallbackResult, p4)
	
	if SplitWithResult2 == 0 or SplitWithResult2 == #Text then
		return Text
	else
		return SplitWithResult, (Text:sub(SplitWithResult2 + 1))
	end
end