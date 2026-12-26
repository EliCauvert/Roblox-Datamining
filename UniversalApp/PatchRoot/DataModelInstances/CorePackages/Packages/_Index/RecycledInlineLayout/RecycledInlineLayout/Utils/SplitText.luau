-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.6ms ]]

local Frozen = table.freeze({ Word = "Word", Symbol = "Symbol" })

local function isWhitespace(Segment): boolean --[[ Line: 15 | Recovered 1 call inlined by the compiler ]]
	return Segment:match("%s") ~= nil
end

local function codepointEnd(p1, CodepointIndex: number): number --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
	local OffsetResult = utf8.offset(p1, CodepointIndex + 1)
	
	return if OffsetResult == nil then #p1 else OffsetResult - 1
end

local function newState(_text)
	return {
		_initialGuess = 1,
		_index = 1,
		_codepointIndex = 1,
		_step = 0,
		direction = 1,
		_text = _text
	}
end

local T = {}

function T.new(_text, p1, p2, p3)
	-- upvalues: T (copy)
	local Data = {
		_initialGuess = 1,
		_index = 1,
		_codepointIndex = 1,
		_step = 0,
		direction = 1,
		_text = _text
	}
	Data._initialGuess = T._guessInitialBreak(Data, p1, p2, p3)
	Data._index = Data._initialGuess
	T.setDirection(Data, 1)
	
	return Data
end

function T._guessInitialBreak(p1, _, p2, Scale): number
	return (math.max(math.floor(#p1._text * Scale / p2), 1))
end

function T.findPossibleBreak(State)
	-- upvalues: isWhitespace (copy)
	local Index = State._index
	while State.direction == 1 and Index <= #State._text or State.direction == -1 and Index > 0 do
		if isWhitespace(State._text:sub(Index, Index)) then
			State._index = Index + State._step
			
			return Index - 1
		end
		Index += State._step
	end
	return Index
end

function T.setDirection(State, Direction)
	State.direction = Direction
	
	if Direction ~= 1 then
		State._index = State._initialGuess
	end
	State._step = if Direction == 1 then 1 else -1
end

local T1 = {}

function T1.new(_text, p1, p2, p3)
	-- upvalues: T1 (copy)
	local Data = {
		_initialGuess = 1,
		_index = 1,
		_codepointIndex = 1,
		_step = 0,
		direction = 1,
		_text = _text
	}
	Data._initialGuess = T1._guessInitialBreak(Data, p1, p2, p3)
	Data._codepointIndex = Data._initialGuess
	
	return Data
end

function T1:_guessInitialBreak(Scale, p1, Scale1): number
	return (math.max(math.floor(Scale * Scale1 / p1), 1))
end

function T1.findPossibleBreak(State): number
	-- upvalues: codepointEnd (copy)
	State._codepointIndex += State._step
	local Text = State._text
	
	return codepointEnd(Text, State._codepointIndex)
end

function T1.setDirection(State, Direction)
	State.direction = Direction
	State._step = if Direction == 1 then 1 else -1
end

local function splitWith(p1, Callback, Text: string, Length, p2, p3)
	local NewResult = p1.new(Text, Length, p2, p3)
	local PossibleBreak = p1.findPossibleBreak(NewResult)
	local Segment = Text:sub(1, PossibleBreak)
	local A: number = if p3 < Callback(Segment) then -1 else 1
	local PossibleBreak1: number = PossibleBreak
	p1.setDirection(NewResult, A)
	local Count = 0
	while Count < Length do
		PossibleBreak = p1.findPossibleBreak(NewResult)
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

return {
	split = function(Word, Callback, Text: string, p4)
		-- upvalues: Frozen (copy), T (copy), T1 (copy), splitWith (copy)
		local Length = utf8.len(Text)
		
		if Length == nil then
			warn("Failed to get string length, it is probably malformed or non utf8")
			
			return Text
		end
		local CallbackResult = Callback(Text)
		
		if CallbackResult <= p4 then
			return Text
		end
		local SplitWithResult, SplitWithResult2 = splitWith(if Word == Frozen.Word then T else T1, Callback, Text, Length, CallbackResult, p4)
		
		if SplitWithResult2 == 0 or SplitWithResult2 == #Text then
			return Text
		else
			return SplitWithResult, (Text:sub(SplitWithResult2 + 1))
		end
	end,
	SplitBy = Frozen
}