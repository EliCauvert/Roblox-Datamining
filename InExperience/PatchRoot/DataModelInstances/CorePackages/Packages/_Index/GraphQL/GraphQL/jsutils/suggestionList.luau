-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Object = require(script.Parent.Parent.Parent.LuauPolyfill).Object
local NaturalCompareFunction = require(script.Parent.naturalCompare).naturalCompare
local Module = {}

local function suggestionList(Text, p1)
	-- upvalues: Module (copy), Object (copy), NaturalCompareFunction (copy)
	local MeasureResults = {}
	local NewModule = Module.new(Text)
	local NewFloored = math.floor(Text:len() * 0.4) + 1
	
	for i = 1, #p1 do
		local v1 = p1[i]
		local MeasureResult = NewModule:measure(v1, NewFloored)
		
		if MeasureResult ~= nil then
			MeasureResults[v1] = MeasureResult
		end
	end
	local KeysResult = Object.keys(MeasureResults)
	table.sort(KeysResult, function(A, B): boolean
		-- upvalues: MeasureResults (copy), NaturalCompareFunction (upval)
		local MeasureResultDelta = MeasureResults[A] - MeasureResults[B]
		
		return if MeasureResultDelta == 0 then NaturalCompareFunction(A, B) < 0 else MeasureResultDelta < 0
	end)
	
	return KeysResult
end

local Callback = nil
Module.__index = Module

function Module.new(Text: string)
	-- upvalues: Module (copy), Callback (ref)
	local Meta = setmetatable({}, Module)
	Meta._input = Text
	Meta._inputLowerCase = Text:lower()
	Meta._inputArray = Callback(Meta._inputLowerCase)
	local Length: number = Text:len()
	Meta._rows = {
		table.create(Length + 1, 0),
		table.create(Length + 1, 0),
		table.create(Length + 1, 0)
	}
	
	return Meta
end

function Module:measure(Text: string, NewFloored)
	-- upvalues: Callback (ref)
	if self._input == Text then
		return 0
	end
	local Lowered = Text:lower()
	
	if self._inputLowerCase == Lowered then
		return 1
	end
	local CallbackResult = Callback(Lowered)
	local InputArray = self._inputArray
	
	if #CallbackResult < #InputArray then
		local Temp = CallbackResult
		CallbackResult = InputArray
		InputArray = Temp
	end
	local CountCallbackResult = #CallbackResult
	local CountInputArray = #InputArray
	
	if NewFloored < CountCallbackResult - CountInputArray then
		return nil
	end
	local Rows = self._rows
	
	for i = 0, CountInputArray do
		Rows[1][i + 1] = i
	end
	for i = 1, CountCallbackResult do
		local Row = Rows[(i - 1) % 3 + 1]
		local Row1 = Rows[i % 3 + 1]
		Row1[1] = i
		local i2: number = i
		
		for i1 = 1, CountInputArray do
			local Smallest = math.min(Row[i1 + 1] + 1, Row1[i1] + 1, Row[i1] + (if CallbackResult[i] == InputArray[i1] then 0 else 1))
			
			if i > 1 and i1 > 1 and CallbackResult[i] == InputArray[i1 - 1] and CallbackResult[i - 1] == InputArray[i1] then
				Smallest = math.min(Smallest, Rows[(i - 2) % 3 + 1][i1 - 1] + 1)
			end
			if Smallest < i2 then
				i2 = Smallest
			end
			Row1[i1 + 1] = Smallest
		end
		if NewFloored < i2 then
			return nil
		end
	end
	local RowEntry = Rows[CountCallbackResult % 3 + 1][CountInputArray + 1]
	
	return if RowEntry <= NewFloored then RowEntry else nil
end

Callback = function(Text: string)
	local ByteValues = {}
	
	for i = 1, Text:len() do
		ByteValues[i] = Text:byte(i)
	end
	return ByteValues
end

return { suggestionList = suggestionList }