local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local ErrorFunction = LuauPolyfillModule.Error
local Number = LuauPolyfillModule.Number
local String1 = LuauPolyfillModule.String
local SymbolModule = require(Parent1.Symbol)
local GetTypeFunction = require(Parent1.JestGetType).getType
local IsPrimitiveFunction = require(Parent1.JestGetType).isPrimitive
local JestMatcherUtilsModule = require(Parent1.JestMatcherUtils)
local DIMCOLORFunction = JestMatcherUtilsModule.DIM_COLOR
local EXPECTEDCOLORFunction = JestMatcherUtilsModule.EXPECTED_COLOR
local RECEIVEDCOLORFunction = JestMatcherUtilsModule.RECEIVED_COLOR
local DiffFunction = JestMatcherUtilsModule.diff
local EnsureExpectedIsNonNegativeIntegerFunction = JestMatcherUtilsModule.ensureExpectedIsNonNegativeInteger
local EnsureNoExpectedFunction = JestMatcherUtilsModule.ensureNoExpected
local MatcherErrorMessageFunction = JestMatcherUtilsModule.matcherErrorMessage
local MatcherHintFunction = JestMatcherUtilsModule.matcherHint
local PrintExpectedFunction = JestMatcherUtilsModule.printExpected
local PrintReceivedFunction = JestMatcherUtilsModule.printReceived
local PrintWithTypeFunction = JestMatcherUtilsModule.printWithType
local StringifyFunction = JestMatcherUtilsModule.stringify
local EqualsFunction = require(Parent.jasmineUtils).equals
local IterableEquality = require(Parent.utils).iterableEquality
local isExpand = nil
local printExpectedArgs = nil
local printReceivedArgs = nil
local Callback1 = nil
local Callback = nil
local isEqualCall = nil
local isEqualReturn = nil
local countReturns = nil
local printNumberOfReturns = nil
local getRightAlignedPrinter = nil
local printReceivedCallsNegative = nil
local printExpectedReceivedCallsPositive = nil
local Callback4 = nil
local Callback2 = nil
local Callback3 = nil
local printResult = nil
local printReceivedResults = nil
local isMock = nil
local Callback6 = nil
local Callback5 = nil
local Callback7 = nil

isExpand = function(Enabled): boolean
	return Enabled ~= false
end

printExpectedArgs = function(Nils)
	-- upvalues: Array (copy), PrintExpectedFunction (copy)
	return if #Nils == 0 then "called with 0 arguments" else Array.join(Array.map(Nils, function(p1)
		-- upvalues: PrintExpectedFunction (upval)
		return PrintExpectedFunction(p1)
	end), ", ")
end

printReceivedArgs = function(p1, p2)
	-- upvalues: Array (copy), Callback (ref), Callback1 (ref), PrintReceivedFunction (copy)
	local P3 = p2 or {}
	
	return if #p1 == 0 then "called with 0 arguments" else Array.join(Array.map(p1, function(p3, p4)
		-- upvalues: Array (upval), P3 (copy), Callback (upval), Callback1 (upval), PrintReceivedFunction (upval)
		return if Array.isArray(P3) and p4 <= #P3 and Callback(P3[p4], p3) then Callback1(p3) else PrintReceivedFunction(p3)
	end), ", ")
end

Callback1 = function(p1)
	-- upvalues: DIMCOLORFunction (copy), StringifyFunction (copy)
	return DIMCOLORFunction(StringifyFunction(p1))
end

Callback = function(p1, p2)
	-- upvalues: EqualsFunction (copy), IterableEquality (copy)
	return EqualsFunction(p1, p2, { IterableEquality })
end

isEqualCall = function(Nils, p1)
	-- upvalues: Callback (ref)
	return Callback(Nils, p1)
end

isEqualReturn = function(p1, p2)
	-- upvalues: Callback (ref)
	return p2.type == "return" and Callback(p1, p2.value)
end

countReturns = function(Results)
	-- upvalues: Array (copy)
	return Array.reduce(Results, function(p1: number, p2): number
		return if p2.type == "return" then p1 + 1 else p1
	end, 0)
end

printNumberOfReturns = function(p1, Count): string
	-- upvalues: PrintReceivedFunction (copy)
	local Formatted = string.format("\nNumber of returns: %s", PrintReceivedFunction(p1))
	
	if Count ~= p1 then
		Formatted ..= string.format("\nNumber of calls:   %s", PrintReceivedFunction(Count))
	end
	return Formatted
end

getRightAlignedPrinter = function(Text: string)
	local v1: number = Text:find(":")
	local Segment: string = Text:sub(v1)
	
	return function(Text, p1): string
		-- upvalues: v1 (copy), Segment (copy)
		return (if p1 then "->" .. string.rep(" ", (math.max(0, v1 - 3 - #Text))) else string.rep(" ", (math.max(0, v1 - 1 - #Text)))) .. Text .. Segment
	end
end

printReceivedCallsNegative = function(Nils, Entry, p1, Count): string
	-- upvalues: printReceivedArgs (ref), getRightAlignedPrinter (ref), Array (copy)
	if #Entry == 0 then
		return ""
	elseif p1 then
		return "Received:       " .. printReceivedArgs(Entry[1], Nils) .. "\n"
	else
		local Received = getRightAlignedPrinter("Received:       ")
		
		return "Received\n" .. Array.reduce(Entry, function(Text, Entry): string
			-- upvalues: Received (copy), Count (copy), printReceivedArgs (upval), Nils (copy)
			local Entry1 = Entry[1]
			
			return Text .. Received(tostring(Entry1), Entry1 == Count) .. printReceivedArgs(Entry[2], Nils) .. "\n"
		end, "")
	end
end

printExpectedReceivedCallsPositive = function(Nils, Entry, Expand, p1, Count): string
	-- upvalues: printExpectedArgs (ref), Callback2 (ref), EXPECTEDCOLORFunction (copy), RECEIVEDCOLORFunction (copy), Callback (ref), Callback1 (ref), Callback3 (ref), DiffFunction (copy), Array (copy), StringifyFunction (copy), printReceivedArgs (ref), getRightAlignedPrinter (ref), Callback4 (ref)
	local Formatted = string.format("Expected: %s\n", printExpectedArgs(Nils))
	
	if #Entry == 0 then
		return Formatted
	end
	if not p1 or Count ~= 1 and Count ~= nil then
		local Received = getRightAlignedPrinter("Received: ")
		
		return Formatted .. "Received\n" .. Array.reduce(Entry, function(Text, Entry): string
			-- upvalues: Received (copy), Count (copy), Callback2 (upval), Nils (copy), Callback4 (upval), Expand (copy), printReceivedArgs (upval)
			local Entry1 = Entry[1]
			local Entry2 = Entry[2]
			local ReceivedResult: string = Received(tostring(Entry1), Entry1 == Count)
			
			if (Entry1 == Count or Count == nil) and Callback2(Nils, Entry2) then
				return Text .. ReceivedResult:sub(1, ReceivedResult:find(":") - 1) .. "\n" .. ReceivedResult:sub(ReceivedResult:find(":") + 1, #ReceivedResult) .. Callback4(Nils, Entry2, Expand) .. "\n"
			else
				return Text .. ReceivedResult .. printReceivedArgs(Entry2, Nils) .. "\n"
			end
		end, "")
	end
	local Entry1 = Entry[1][2]
	
	if not Callback2(Nils, Entry1) then
		return Formatted .. "Received: " .. printReceivedArgs(Entry1, Nils) .. "\n"
	end
	local List = {
		EXPECTEDCOLORFunction("- Expected"),
		RECEIVEDCOLORFunction("+ Received"),
		""
	}
	
	for i = 1, math.max(#Nils, #Entry1) do
		local i1: number = i
		local Flag = false
		
		if i1 <= #Nils and i1 <= #Entry1 then
			if Callback(Nils[i1], Entry1[i1]) then
				table.insert(List, "  " .. Callback1(Entry1[i1]) .. ",")
				Flag = true
			end
			if not Flag and Callback3(Nils[i1], Entry1[i1]) then
				local DiffResult: string = DiffFunction(Nils[i1], Entry1[i1], { Expand })
				
				if typeof(DiffResult) == "string" and DiffResult:find("%- Expected") and DiffResult:find("%+ Received") then
					local List1 = {}
					
					for i2 in DiffResult:gmatch("[^\n]+") do
						table.insert(List1, i2)
					end
					table.insert(List, Array.join(Array.slice(List1, 3), "\n") .. ",")
					Flag = true
				end
			end
		end
		if not Flag then
			if i1 <= #Nils then
				table.insert(List, EXPECTEDCOLORFunction("- " .. StringifyFunction(Nils[i1])) .. ",")
			end
			if i1 <= #Entry1 then
				table.insert(List, RECEIVEDCOLORFunction("+ " .. StringifyFunction(Entry1[i1])) .. ",")
			end
		end
		local _ = i1 + 1
	end
	return table.concat(List, "\n") .. "\n"
end

local Replaced = string.gsub("Received", "[a-zA-Z0-9_]", " ")

Callback4 = function(p2, p3, Expand)
	-- upvalues: Array (copy), Callback (ref), Replaced (copy), Callback1 (ref), Callback3 (ref), DiffFunction (copy), PrintReceivedFunction (copy), RECEIVEDCOLORFunction (copy), StringifyFunction (copy)
	return Array.join(Array.map(p3, function(p4, p5): string
		-- upvalues: p2 (copy), Callback (upval), Replaced (upval), Callback1 (upval), Callback3 (upval), DiffFunction (upval), Expand (copy), Array (upval), PrintReceivedFunction (upval), RECEIVEDCOLORFunction (upval), StringifyFunction (upval)
		if p5 <= #p2 then
			if Callback(p2[p5], p4) then
				return Replaced .. "  " .. Callback1(p4) .. ","
			end
			if Callback3(p2[p5], p4) then
				local DiffResult: string = DiffFunction(p2[p5], p4, { expand = Expand })
				
				if typeof(DiffResult) == "string" and DiffResult:find("%- Expected") and DiffResult:find("%+ Received") then
					local List = {}
					
					for i in DiffResult:gmatch("[^\n]+") do
						table.insert(List, i)
					end
					return Array.join(Array.map(Array.slice(List, 3), function(Text): string
						-- upvalues: Replaced (upval)
						return Replaced .. Text
					end), "\n") .. ","
				end
			end
		end
		return Replaced .. (if p5 <= #p2 then "  " .. PrintReceivedFunction(p4) else RECEIVEDCOLORFunction("+ " .. StringifyFunction(p4))) .. ","
	end), "\n")
end

Callback2 = function(p4, p5)
	-- upvalues: Array (copy), Callback3 (ref)
	return Array.some(p4, function(p6, p7)
		-- upvalues: p5 (copy), Callback3 (upval)
		return p7 <= #p5 and Callback3(p6, p5[p7])
	end)
end

Callback3 = function(p4, p5): boolean
	-- upvalues: GetTypeFunction (copy), IsPrimitiveFunction (copy)
	local Type = GetTypeFunction(p4)
	local Type1 = GetTypeFunction(p5)
	
	return Type == Type1 and (not IsPrimitiveFunction(p4) and (Type ~= "date" and Type ~= "function" and Type ~= "regexp" and Type ~= "error" and ((Type ~= "table" or typeof(p4.asymmetricMatch) ~= "function") and (Type1 ~= "table" or typeof(p5.asymmetricMatch) ~= "function"))))
end

printResult = function(p4, p5)
	-- upvalues: Callback (ref), Callback1 (ref), PrintReceivedFunction (copy)
	return if p4.type == "throw" then "function call threw an error" elseif p4.type == "incomplete" then "function call has not returned yet" elseif Callback(p5, p4.value) then Callback1(p4.value) else PrintReceivedFunction(p4.value)
end

printReceivedResults = function(Text: string, p4, Entry, p5, Count): string
	-- upvalues: printResult (ref), getRightAlignedPrinter (ref), String1 (copy), Array (copy)
	if #Entry == 0 then
		return ""
	elseif p5 and (Count == 1 or Count == nil) then
		return Text .. printResult(Entry[1][2], p4) .. "\n"
	else
		local RightAlignedPrinter = getRightAlignedPrinter(Text)
		local v1 = Text:find(":") or 1
		
		return String1.trim(Text:sub(1, v1 - 1) .. Text:sub(v1 + 1, #Text)) .. "\n" .. Array.reduce(Entry, function(Text, Entry): string
			-- upvalues: RightAlignedPrinter (copy), Count (copy), printResult (upval), p4 (copy)
			local Entry1 = Entry[1]
			
			return Text .. RightAlignedPrinter(tostring(Entry1), Entry1 == Count) .. printResult(Entry[2], p4) .. "\n"
		end, "")
	end
end

local function _(p4)
	-- upvalues: EnsureNoExpectedFunction (copy), Callback5 (ref), Callback6 (ref), Array (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy), printReceivedArgs (ref)
	return function(p5, p6, p7)
		-- upvalues: EnsureNoExpectedFunction (upval), p4 (copy), Callback5 (upval), Callback6 (upval), Array (upval), MatcherHintFunction (upval), PrintExpectedFunction (upval), PrintReceivedFunction (upval), printReceivedArgs (upval)
		local config = { isNot = p5.isNot, promise = p5.promise }
		EnsureNoExpectedFunction(p7, p4, config)
		Callback5(p6, p4, "", config)
		local CallbackResult = Callback6(p6)
		local Spy = nil
		Spy = if CallbackResult then "spy" else p6.getMockName()
		local CountResult = nil
		CountResult = if CallbackResult then p6.calls:count() else #p6.mock.calls
		local MapResult = nil
		MapResult = if CallbackResult then Array.map(p6.calls:all(), function(p8)
			return p8.args
		end) else p6.mock.calls
		local IsCountResultAbove = CountResult > 0
		
		return {
			message = if IsCountResultAbove then function(): string
				-- upvalues: MatcherHintFunction (upval), p4 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), CountResult (ref), Array (upval), MapResult (ref), printReceivedArgs (upval)
				return MatcherHintFunction(p4, Spy, "", config) .. "\n\n" .. ("Expected number of calls: %s\n"):format(PrintExpectedFunction(0)) .. ("Received number of calls: %s\n\n"):format(PrintReceivedFunction(CountResult)) .. Array.join(Array.reduce(MapResult, function(List, p8, p9)
					-- upvalues: printReceivedArgs (upval)
					if #List < 3 then
						table.insert(List, ("%s: %s"):format(tostring(p9), printReceivedArgs(p8)))
					end
					return List
				end, {}), "\n")
			end else function(): string
				-- upvalues: MatcherHintFunction (upval), p4 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), CountResult (ref)
				return MatcherHintFunction(p4, Spy, "", config) .. "\n\n" .. ("Expected number of calls: >= %s\n"):format(PrintExpectedFunction(1)) .. ("Received number of calls:    %s"):format(PrintReceivedFunction(CountResult))
			end,
			pass = IsCountResultAbove
		}
	end
end

local _ = function(p4)
	-- upvalues: EnsureNoExpectedFunction (copy), Callback7 (ref), Array (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
	return function(p5, p6, p7)
		-- upvalues: EnsureNoExpectedFunction (upval), p4 (copy), Callback7 (upval), Array (upval), MatcherHintFunction (upval), PrintExpectedFunction (upval), PrintReceivedFunction (upval)
		local config = { isNot = p5.isNot, promise = p5.promise }
		EnsureNoExpectedFunction(p7, p4, config)
		Callback7(p6, p4, "", config)
		local MockName = p6.getMockName()
		local ReduceResult: number = Array.reduce(p6.mock.results, function(p8: number, p9): number
			return if p9.type == "return" then p8 + 1 else p8
		end, 0)
		local IsReduceResultAbove = ReduceResult > 0
		
		return {
			message = if IsReduceResultAbove then function(): string
				-- upvalues: MatcherHintFunction (upval), p4 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), ReduceResult (copy), Array (upval), p6 (copy)
				local Text = MatcherHintFunction(p4, MockName, "", config) .. "\n\n" .. ("Expected number of returns: %s\n"):format(PrintExpectedFunction(0)) .. ("Received number of returns: %s\n\n"):format(PrintReceivedFunction(ReduceResult)) .. Array.join(Array.reduce(p6.mock.results, function(List, p8, p9)
					-- upvalues: PrintReceivedFunction (upval)
					if p8.type == "return" and #List < 3 then
						table.insert(List, ("%s: %s"):format(tostring(p9), PrintReceivedFunction(p8.value)))
					end
					return List
				end, {}), "\n")
				
				if #p6.mock.calls ~= ReduceResult then
					Text ..= "\n\nReceived number of calls:   " .. PrintReceivedFunction(#p6.mock.calls)
				end
				return Text
			end else function(): string
				-- upvalues: MatcherHintFunction (upval), p4 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), ReduceResult (copy), p6 (copy)
				local Text = MatcherHintFunction(p4, MockName, "", config) .. "\n\n" .. ("Expected number of returns: >= %s\n"):format(PrintExpectedFunction(1)) .. ("Received number of returns:    %s"):format(PrintReceivedFunction(ReduceResult))
				
				if #p6.mock.calls ~= ReduceResult then
					Text ..= ("\nReceived number of calls:      %s"):format(PrintReceivedFunction(#p6.mock.calls))
				end
				return Text
			end,
			pass = IsReduceResultAbove
		}
	end
end

local _ = function(p4)
	-- upvalues: EnsureExpectedIsNonNegativeIntegerFunction (copy), Callback5 (ref), Callback6 (ref), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
	return function(p5, p6, p7)
		-- upvalues: EnsureExpectedIsNonNegativeIntegerFunction (upval), p4 (copy), Callback5 (upval), Callback6 (upval), MatcherHintFunction (upval), PrintExpectedFunction (upval), PrintReceivedFunction (upval)
		local config = { isNot = p5.isNot, promise = p5.promise }
		EnsureExpectedIsNonNegativeIntegerFunction(p7, p4, config)
		Callback5(p6, p4, "expected", config)
		local CallbackResult = Callback6(p6)
		local Spy = nil
		Spy = if CallbackResult then "spy" else p6.getMockName()
		local CountResult = nil
		CountResult = if CallbackResult then p6.calls:count() else #p6.mock.calls
		local IsCountResultMatch = CountResult == p7
		
		return {
			message = if IsCountResultMatch then function(): string
				-- upvalues: MatcherHintFunction (upval), p4 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), p7 (copy)
				return MatcherHintFunction(p4, Spy, "expected", config) .. "\n\n" .. ("Expected number of calls: never %s"):format(PrintExpectedFunction(p7))
			end else function(): string
				-- upvalues: MatcherHintFunction (upval), p4 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), p7 (copy), PrintReceivedFunction (upval), CountResult (ref)
				return MatcherHintFunction(p4, Spy, "expected", config) .. "\n\n" .. ("Expected number of calls: %s\n"):format(PrintExpectedFunction(p7)) .. ("Received number of calls: %s"):format(PrintReceivedFunction(CountResult))
			end,
			pass = IsCountResultMatch
		}
	end
end

local _ = function(p4)
	-- upvalues: EnsureExpectedIsNonNegativeIntegerFunction (copy), Callback7 (ref), Array (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
	return function(p5, p6, p7)
		-- upvalues: EnsureExpectedIsNonNegativeIntegerFunction (upval), p4 (copy), Callback7 (upval), Array (upval), MatcherHintFunction (upval), PrintExpectedFunction (upval), PrintReceivedFunction (upval)
		local config = { isNot = p5.isNot, promise = p5.promise }
		EnsureExpectedIsNonNegativeIntegerFunction(p7, p4, config)
		Callback7(p6, p4, "expected", config)
		local MockName = p6.getMockName()
		local ReduceResult = Array.reduce(p6.mock.results, function(p8: number, p9): number
			return if p9.type == "return" then p8 + 1 else p8
		end, 0)
		local IsReduceResultMatch = ReduceResult == p7
		
		return {
			message = if IsReduceResultMatch then function(): string
				-- upvalues: MatcherHintFunction (upval), p4 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p7 (copy), p6 (copy), ReduceResult (copy), PrintReceivedFunction (upval)
				local Text = MatcherHintFunction(p4, MockName, "expected", config) .. "\n\n" .. ("Expected number of returns: never %s"):format(PrintExpectedFunction(p7))
				
				if #p6.mock.calls ~= ReduceResult then
					Text ..= ("\n\nReceived number of calls:         %s"):format(PrintReceivedFunction(#p6.mock.calls))
				end
				return Text
			end else function(): string
				-- upvalues: MatcherHintFunction (upval), p4 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p7 (copy), PrintReceivedFunction (upval), ReduceResult (copy), p6 (copy)
				local Text = MatcherHintFunction(p4, MockName, "expected", config) .. "\n\n" .. ("Expected number of returns: %s\n"):format(PrintExpectedFunction(p7)) .. ("Received number of returns: %s"):format(PrintReceivedFunction(ReduceResult))
				
				if #p6.mock.calls ~= ReduceResult then
					Text ..= ("\nReceived number of calls:   %s"):format(PrintReceivedFunction(#p6.mock.calls))
				end
				return Text
			end,
			pass = IsReduceResultMatch
		}
	end
end

local _ = function(p4)
	-- upvalues: SymbolModule (copy), Callback5 (ref), Callback6 (ref), Array (copy), isEqualCall (ref), MatcherHintFunction (copy), printExpectedArgs (ref), StringifyFunction (copy), printReceivedCallsNegative (ref), PrintReceivedFunction (copy), printExpectedReceivedCallsPositive (ref), isExpand (ref)
	return function(p5, p6, ...)
		-- upvalues: SymbolModule (upval), Callback5 (upval), p4 (copy), Callback6 (upval), Array (upval), isEqualCall (upval), MatcherHintFunction (upval), printExpectedArgs (upval), StringifyFunction (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval), printExpectedReceivedCallsPositive (upval), isExpand (upval)
		local Nils = { ... }
		
		for i = 1, select("#", ...) do
			if Nils[i] == nil then
				Nils[i] = SymbolModule.for_("$$nil")
			end
		end
		local config = { isNot = p5.isNot, promise = p5.promise }
		Callback5(p6, p4, "...expected", config)
		local CallbackResult = Callback6(p6)
		local Spy = nil
		Spy = if CallbackResult then "spy" else p6.getMockName()
		local MapResult = nil
		MapResult = if CallbackResult then Array.map(p6.calls:all(), function(p7)
			return p7.args
		end) else p6.mock.calls
		local SomeResult = Array.some(MapResult, function(p7)
			-- upvalues: isEqualCall (upval), Nils (copy)
			return isEqualCall(Nils, p7)
		end)
		
		return {
			message = if SomeResult then function(): string
				-- upvalues: MapResult (ref), isEqualCall (upval), Nils (copy), MatcherHintFunction (upval), p4 (upval), Spy (ref), config (copy), printExpectedArgs (upval), StringifyFunction (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval)
				local List = {}
				local Count = 1
				while Count <= #MapResult and #List < 3 do
					if isEqualCall(Nils, MapResult[Count]) then
						table.insert(List, { Count, MapResult[Count] })
					end
					Count += 1
				end
				local Text = MatcherHintFunction(p4, Spy, "...expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(printExpectedArgs(Nils))
				
				if #MapResult ~= 1 or StringifyFunction(MapResult[1]) ~= StringifyFunction(Nils) then
					Text ..= printReceivedCallsNegative(Nils, List, #MapResult == 1)
				end
				return Text .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
			end else function(): string
				-- upvalues: MapResult (ref), MatcherHintFunction (upval), p4 (upval), Spy (ref), config (copy), printExpectedReceivedCallsPositive (upval), Nils (copy), isExpand (upval), p5 (copy), PrintReceivedFunction (upval)
				local List = {}
				local Count = 1
				while Count <= #MapResult and #List < 3 do
					table.insert(List, { Count, MapResult[Count] })
					Count += 1
				end
				return MatcherHintFunction(p4, Spy, "...expected", config) .. "\n\n" .. printExpectedReceivedCallsPositive(Nils, List, isExpand(p5.expand), #MapResult == 1) .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
			end,
			pass = SomeResult
		}
	end
end

local _ = function(p7)
	-- upvalues: Callback7 (ref), Array (copy), isEqualReturn (ref), MatcherHintFunction (copy), PrintExpectedFunction (copy), StringifyFunction (copy), printReceivedResults (ref), printNumberOfReturns (ref), countReturns (ref)
	return function(p8, p9, p10)
		-- upvalues: Callback7 (upval), p7 (copy), Array (upval), isEqualReturn (upval), MatcherHintFunction (upval), PrintExpectedFunction (upval), StringifyFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval)
		local config = { isNot = p8.isNot, promise = p8.promise }
		Callback7(p9, p7, "expected", config)
		local MockName = p9.getMockName()
		local Mock = p9.mock
		local Calls = Mock.calls
		local Results = Mock.results
		local SomeResult = Array.some(Results, function(p11)
			-- upvalues: isEqualReturn (upval), p10 (copy)
			return isEqualReturn(p10, p11)
		end)
		
		return {
			message = if SomeResult then function(): string
				-- upvalues: Results (copy), isEqualReturn (upval), p10 (copy), MatcherHintFunction (upval), p7 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), StringifyFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
				local List = {}
				local Count = 1
				while Count <= #Results and #List < 3 do
					if isEqualReturn(p10, Results[Count]) then
						table.insert(List, { Count, Results[Count] })
					end
					Count += 1
				end
				local Text = MatcherHintFunction(p7, MockName, "expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(PrintExpectedFunction(p10))
				
				if #Results ~= 1 or Results[1].type ~= "return" or StringifyFunction(Results[1].value) ~= StringifyFunction(p10) then
					Text ..= printReceivedResults("Received:       ", p10, List, #Results == 1)
				end
				return Text .. printNumberOfReturns(countReturns(Results), #Calls)
			end else function(): string
				-- upvalues: Results (copy), MatcherHintFunction (upval), p7 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p10 (copy), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
				local List = {}
				local Count = 1
				while Count <= #Results and #List < 3 do
					table.insert(List, { Count, Results[Count] })
					Count += 1
				end
				return MatcherHintFunction(p7, MockName, "expected", config) .. "\n\n" .. ("Expected: %s\n"):format(PrintExpectedFunction(p10)) .. printReceivedResults("Received: ", p10, List, #Results == 1) .. printNumberOfReturns(countReturns(Results), #Calls)
			end,
			pass = SomeResult
		}
	end
end

local _ = function(p11)
	-- upvalues: SymbolModule (copy), Callback5 (ref), Callback6 (ref), Array (copy), isEqualCall (ref), MatcherHintFunction (copy), printExpectedArgs (ref), StringifyFunction (copy), printReceivedCallsNegative (ref), PrintReceivedFunction (copy), printExpectedReceivedCallsPositive (ref), isExpand (ref)
	return function(p12, p13, ...)
		-- upvalues: SymbolModule (upval), Callback5 (upval), p11 (copy), Callback6 (upval), Array (upval), isEqualCall (upval), MatcherHintFunction (upval), printExpectedArgs (upval), StringifyFunction (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval), printExpectedReceivedCallsPositive (upval), isExpand (upval)
		local Nils = { ... }
		
		for i = 1, select("#", ...) do
			if Nils[i] == nil then
				Nils[i] = SymbolModule.for_("$$nil")
			end
		end
		local config = { isNot = p12.isNot, promise = p12.promise }
		Callback5(p13, p11, "...expected", config)
		local CallbackResult = Callback6(p13)
		local Spy = nil
		Spy = if CallbackResult then "spy" else p13.getMockName()
		local MapResult = nil
		MapResult = if CallbackResult then Array.map(p13.calls:all(), function(p14)
			return p14.args
		end) else p13.mock.calls
		local CountMapResult = #MapResult
		local IsEqualCall = CountMapResult >= 1 and isEqualCall(Nils, MapResult[CountMapResult])
		
		return {
			message = if IsEqualCall then function(): string
				-- upvalues: CountMapResult (copy), MapResult (ref), MatcherHintFunction (upval), p11 (upval), Spy (ref), config (copy), printExpectedArgs (upval), Nils (copy), StringifyFunction (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval)
				local List = {}
				
				if CountMapResult > 1 then
					table.insert(List, { CountMapResult - 1, MapResult[CountMapResult - 1] })
				end
				table.insert(List, { CountMapResult, MapResult[CountMapResult] })
				local Text = MatcherHintFunction(p11, Spy, "...expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(printExpectedArgs(Nils))
				
				if #MapResult ~= 1 or StringifyFunction(MapResult[1]) ~= StringifyFunction(Nils) then
					Text ..= printReceivedCallsNegative(Nils, List, #MapResult == 1, CountMapResult)
				end
				return Text .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
			end else function(): string
				-- upvalues: CountMapResult (copy), isEqualCall (upval), Nils (copy), MapResult (ref), MatcherHintFunction (upval), p11 (upval), Spy (ref), config (copy), printExpectedReceivedCallsPositive (upval), isExpand (upval), p12 (copy), PrintReceivedFunction (upval)
				local List = {}
				
				if CountMapResult >= 1 then
					if CountMapResult > 1 then
						local CountMapResultDelta = CountMapResult - 1
						while CountMapResultDelta >= 1 and not isEqualCall(Nils, MapResult[CountMapResultDelta]) do
							CountMapResultDelta -= 1
						end
						if CountMapResultDelta < 1 then
							CountMapResultDelta = CountMapResult - 1
						end
						table.insert(List, { CountMapResultDelta, MapResult[CountMapResultDelta] })
					end
					table.insert(List, { CountMapResult, MapResult[CountMapResult] })
				end
				return MatcherHintFunction(p11, Spy, "...expected", config) .. "\n\n" .. printExpectedReceivedCallsPositive(Nils, List, isExpand(p12.expand), #MapResult == 1, CountMapResult) .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
			end,
			pass = IsEqualCall
		}
	end
end

local _ = function(p14)
	-- upvalues: Callback7 (ref), isEqualReturn (ref), MatcherHintFunction (copy), PrintExpectedFunction (copy), StringifyFunction (copy), printReceivedResults (ref), printNumberOfReturns (ref), countReturns (ref)
	return function(p15, p16, p17)
		-- upvalues: Callback7 (upval), p14 (copy), isEqualReturn (upval), MatcherHintFunction (upval), PrintExpectedFunction (upval), StringifyFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval)
		local config = { isNot = p15.isNot, promise = p15.promise }
		Callback7(p16, p14, "expected", config)
		local MockName = p16.getMockName()
		local Mock = p16.mock
		local Calls = Mock.calls
		local Results = Mock.results
		local CountResults = #Results
		local IsEqualReturn = CountResults >= 1 and isEqualReturn(p17, Results[CountResults])
		
		return {
			message = if IsEqualReturn then function(): string
				-- upvalues: CountResults (copy), Results (copy), MatcherHintFunction (upval), p14 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p17 (copy), StringifyFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
				local List = {}
				
				if CountResults > 1 then
					table.insert(List, { CountResults - 1, Results[CountResults - 1] })
				end
				table.insert(List, { CountResults, Results[CountResults] })
				local Text = MatcherHintFunction(p14, MockName, "expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(PrintExpectedFunction(p17))
				
				if #Results ~= 1 or Results[1].type ~= "return" or StringifyFunction(Results[1].value) ~= StringifyFunction(p17) then
					Text ..= printReceivedResults("Received:       ", p17, List, #Results == 1, CountResults)
				end
				return Text .. printNumberOfReturns(countReturns(Results), #Calls)
			end else function(): string
				-- upvalues: CountResults (copy), isEqualReturn (upval), p17 (copy), Results (copy), MatcherHintFunction (upval), p14 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
				local List = {}
				
				if CountResults >= 1 then
					if CountResults > 1 then
						local CountResultsDelta = CountResults - 1
						while CountResultsDelta >= 1 and not isEqualReturn(p17, Results[CountResultsDelta]) do
							CountResultsDelta -= 1
						end
						if CountResultsDelta < 1 then
							CountResultsDelta = CountResults - 1
						end
						table.insert(List, { CountResultsDelta, Results[CountResultsDelta] })
					end
					table.insert(List, { CountResults, Results[CountResults] })
				end
				return MatcherHintFunction(p14, MockName, "expected", config) .. "\n\n" .. ("Expected: %s\n"):format(PrintExpectedFunction(p17)) .. printReceivedResults("Received: ", p17, List, #Results == 1, CountResults) .. printNumberOfReturns(countReturns(Results), #Calls)
			end,
			pass = IsEqualReturn
		}
	end
end

local _ = function(p15)
	-- upvalues: SymbolModule (copy), Callback5 (ref), Number (copy), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), PrintWithTypeFunction (copy), StringifyFunction (copy), Callback6 (ref), Array (copy), isEqualCall (ref), printExpectedArgs (ref), printReceivedCallsNegative (ref), PrintReceivedFunction (copy), printExpectedReceivedCallsPositive (ref), isExpand (ref)
	return function(p16, p17, p18: number, ...)
		-- upvalues: SymbolModule (upval), Callback5 (upval), p15 (copy), Number (upval), ErrorFunction (upval), MatcherErrorMessageFunction (upval), MatcherHintFunction (upval), PrintWithTypeFunction (upval), StringifyFunction (upval), Callback6 (upval), Array (upval), isEqualCall (upval), printExpectedArgs (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval), printExpectedReceivedCallsPositive (upval), isExpand (upval)
		local Nils = { ... }
		
		for i = 1, select("#", ...) do
			if Nils[i] == nil then
				Nils[i] = SymbolModule.for_("$$nil")
			end
		end
		local config = {
			secondArgument = "...expected",
			expectedColor = function(p19)
				return p19
			end,
			isNot = p16.isNot,
			promise = p16.promise
		}
		Callback5(p17, p15, "n", config)
		
		if not Number.isSafeInteger(p18) or p18 < 1 then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(p15, nil, "n", config), ("%s must be a positive integer"):format("n"), PrintWithTypeFunction("n", p18, StringifyFunction))))
		end
		local CallbackResult = Callback6(p17)
		local Spy = nil
		Spy = if CallbackResult then "spy" else p17.getMockName()
		local MapResult = nil
		MapResult = if CallbackResult then Array.map(p17.calls:all(), function(p19)
			return p19.args
		end) else p17.mock.calls
		local CountMapResult = #MapResult
		local IsEqualCall = p18 <= CountMapResult and isEqualCall(Nils, MapResult[p18])
		
		return {
			message = if IsEqualCall then function(): string
				-- upvalues: p18 (copy), MapResult (ref), CountMapResult (copy), MatcherHintFunction (upval), p15 (upval), Spy (ref), config (copy), p18 (copy), printExpectedArgs (upval), Nils (copy), StringifyFunction (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval)
				local List = {}
				
				if p18 - 1 >= 1 then
					table.insert(List, { p18 - 1, MapResult[p18 - 1] })
				end
				table.insert(List, { p18, MapResult[p18] })
				
				if p18 + 1 <= CountMapResult then
					table.insert(List, { p18 + 1, MapResult[p18 + 1] })
				end
				local Text = MatcherHintFunction(p15, Spy, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p18))) .. ("Expected: never %s\n"):format(printExpectedArgs(Nils))
				
				if #MapResult ~= 1 or StringifyFunction(MapResult[1]) ~= StringifyFunction(Nils) then
					Text ..= printReceivedCallsNegative(Nils, List, #MapResult == 1, p18)
				end
				return Text .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
			end else function(): string
				-- upvalues: p18 (copy), CountMapResult (copy), isEqualCall (upval), Nils (copy), MapResult (ref), MatcherHintFunction (upval), p15 (upval), Spy (ref), config (copy), p18 (copy), printExpectedReceivedCallsPositive (upval), isExpand (upval), p16 (copy), PrintReceivedFunction (upval)
				local List = {}
				
				if p18 <= CountMapResult then
					if p18 - 1 >= 1 then
						local Count = p18 - 1
						while Count >= 1 and not isEqualCall(Nils, MapResult[Count]) do
							Count -= 1
						end
						if Count < 1 then
							Count = p18 - 1
						end
						table.insert(List, { Count, MapResult[Count] })
					end
					table.insert(List, { p18, MapResult[p18] })
					
					if p18 + 1 <= CountMapResult then
						local Count = p18 + 1
						while Count <= CountMapResult and not isEqualCall(Nils, MapResult[Count]) do
							Count += 1
						end
						if CountMapResult <= Count then
							Count = p18 + 1
						end
						table.insert(List, { Count, MapResult[Count] })
					end
				elseif CountMapResult > 1 then
					local CountMapResultDelta = CountMapResult - 1
					while CountMapResultDelta >= 1 and not isEqualCall(Nils, MapResult[CountMapResultDelta]) do
						CountMapResultDelta -= 1
					end
					if CountMapResultDelta < 1 then
						CountMapResultDelta = CountMapResult - 1
					end
					table.insert(List, { CountMapResultDelta, MapResult[CountMapResultDelta] })
				end
				return MatcherHintFunction(p15, Spy, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p18))) .. printExpectedReceivedCallsPositive(Nils, List, isExpand(p16.expand), #MapResult == 1, p18) .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
			end,
			pass = IsEqualCall
		}
	end
end

local _ = function(p19)
	-- upvalues: Callback7 (ref), Number (copy), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), PrintWithTypeFunction (copy), StringifyFunction (copy), isEqualReturn (ref), PrintExpectedFunction (copy), printReceivedResults (ref), printNumberOfReturns (ref), countReturns (ref)
	return function(p20, p21, p22: number, p23)
		-- upvalues: Callback7 (upval), p19 (copy), Number (upval), ErrorFunction (upval), MatcherErrorMessageFunction (upval), MatcherHintFunction (upval), PrintWithTypeFunction (upval), StringifyFunction (upval), isEqualReturn (upval), PrintExpectedFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval)
		local config = {
			secondArgument = "expected",
			expectedColor = function(p24)
				return p24
			end,
			isNot = p20.isNot,
			promise = p20.promise
		}
		Callback7(p21, p19, "n", config)
		
		if not Number.isSafeInteger(p22) or p22 < 1 then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(p19, nil, "n", config), ("%s must be a positive integer"):format("n"), PrintWithTypeFunction("n", p22, StringifyFunction))))
		end
		local MockName = p21.getMockName()
		local Mock = p21.mock
		local Calls = Mock.calls
		local Results = Mock.results
		local CountResults = #Results
		local IsEqualReturn = p22 <= CountResults and isEqualReturn(p23, Results[p22])
		
		return {
			message = if IsEqualReturn then function(): string
				-- upvalues: p22 (copy), Results (copy), CountResults (copy), MatcherHintFunction (upval), p19 (upval), MockName (copy), config (copy), p22 (copy), PrintExpectedFunction (upval), p23 (copy), StringifyFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
				local List = {}
				
				if p22 - 1 >= 1 then
					table.insert(List, { p22 - 1, Results[p22 - 1] })
				end
				table.insert(List, { p22, Results[p22] })
				
				if p22 + 1 <= CountResults then
					table.insert(List, { p22 + 1, Results[p22 + 1] })
				end
				local Text = MatcherHintFunction(p19, MockName, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p22))) .. ("Expected: never %s\n"):format(PrintExpectedFunction(p23))
				
				if #Results ~= 1 or Results[1].type ~= "return" or StringifyFunction(Results[1].value) ~= StringifyFunction(p23) then
					Text ..= printReceivedResults("Received:       ", p23, List, #Results == 1, p22)
				end
				return Text .. printNumberOfReturns(countReturns(Results), #Calls)
			end else function(): string
				-- upvalues: p22 (copy), CountResults (copy), isEqualReturn (upval), p23 (copy), Results (copy), MatcherHintFunction (upval), p19 (upval), MockName (copy), config (copy), p22 (copy), PrintExpectedFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
				local List = {}
				
				if p22 <= CountResults then
					if p22 - 1 >= 1 then
						local Count = p22 - 1
						while Count >= 1 and not isEqualReturn(p23, Results[Count]) do
							Count -= 1
						end
						if Count < 1 then
							Count = p22 - 1
						end
						table.insert(List, { Count, Results[Count] })
					end
					table.insert(List, { p22, Results[p22] })
					
					if p22 + 1 <= CountResults then
						local Count = p22 + 1
						while Count <= CountResults and not isEqualReturn(p23, Results[Count]) do
							Count += 1
						end
						if CountResults < Count then
							Count = p22 + 1
						end
						table.insert(List, { Count, Results[Count] })
					end
				elseif CountResults > 0 then
					local Count: number = CountResults
					while Count >= 1 and not isEqualReturn(p23, Results[Count]) do
						Count -= 1
					end
					if Count < 1 then
						Count = CountResults - 1
					end
					table.insert(List, { Count, Results[Count] })
				end
				return MatcherHintFunction(p19, MockName, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p22))) .. ("Expected: %s\n"):format(PrintExpectedFunction(p23)) .. printReceivedResults("Received: ", p23, List, #Results == 1, p22) .. printNumberOfReturns(countReturns(Results), #Calls)
			end,
			pass = IsEqualReturn
		}
	end
end

local v1 = "lastCalledWith"

local function LastCalledWith(p24, p25, ...)
	-- upvalues: SymbolModule (copy), Callback5 (ref), v1 (copy), Callback6 (ref), Array (copy), isEqualCall (ref), MatcherHintFunction (copy), printExpectedArgs (ref), StringifyFunction (copy), printReceivedCallsNegative (ref), PrintReceivedFunction (copy), printExpectedReceivedCallsPositive (ref), isExpand (ref)
	local Nils = { ... }
	
	for i = 1, select("#", ...) do
		if Nils[i] == nil then
			Nils[i] = SymbolModule.for_("$$nil")
		end
	end
	local config = { isNot = p24.isNot, promise = p24.promise }
	Callback5(p25, v1, "...expected", config)
	local CallbackResult = Callback6(p25)
	local Spy = nil
	Spy = if CallbackResult then "spy" else p25.getMockName()
	local MapResult = nil
	MapResult = if CallbackResult then Array.map(p25.calls:all(), function(p26)
		return p26.args
	end) else p25.mock.calls
	local CountMapResult = #MapResult
	local IsEqualCall = CountMapResult >= 1 and isEqualCall(Nils, MapResult[CountMapResult])
	
	return {
		message = if IsEqualCall then function(): string
			-- upvalues: CountMapResult (copy), MapResult (ref), MatcherHintFunction (upval), v1 (upval), Spy (ref), config (copy), printExpectedArgs (upval), Nils (copy), StringifyFunction (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval)
			local List = {}
			
			if CountMapResult > 1 then
				table.insert(List, { CountMapResult - 1, MapResult[CountMapResult - 1] })
			end
			table.insert(List, { CountMapResult, MapResult[CountMapResult] })
			local Text = MatcherHintFunction(v1, Spy, "...expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(printExpectedArgs(Nils))
			
			if #MapResult ~= 1 or StringifyFunction(MapResult[1]) ~= StringifyFunction(Nils) then
				Text ..= printReceivedCallsNegative(Nils, List, #MapResult == 1, CountMapResult)
			end
			return Text .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end else function(): string
			-- upvalues: CountMapResult (copy), isEqualCall (upval), Nils (copy), MapResult (ref), MatcherHintFunction (upval), v1 (upval), Spy (ref), config (copy), printExpectedReceivedCallsPositive (upval), isExpand (upval), p24 (copy), PrintReceivedFunction (upval)
			local List = {}
			
			if CountMapResult >= 1 then
				if CountMapResult > 1 then
					local CountMapResultDelta = CountMapResult - 1
					while CountMapResultDelta >= 1 and not isEqualCall(Nils, MapResult[CountMapResultDelta]) do
						CountMapResultDelta -= 1
					end
					if CountMapResultDelta < 1 then
						CountMapResultDelta = CountMapResult - 1
					end
					table.insert(List, { CountMapResultDelta, MapResult[CountMapResultDelta] })
				end
				table.insert(List, { CountMapResult, MapResult[CountMapResult] })
			end
			return MatcherHintFunction(v1, Spy, "...expected", config) .. "\n\n" .. printExpectedReceivedCallsPositive(Nils, List, isExpand(p24.expand), #MapResult == 1, CountMapResult) .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end,
		pass = IsEqualCall
	}
end

local v2 = "lastReturnedWith"

local function LastReturnedWith(p26, p27, p28)
	-- upvalues: Callback7 (ref), v2 (copy), isEqualReturn (ref), MatcherHintFunction (copy), PrintExpectedFunction (copy), StringifyFunction (copy), printReceivedResults (ref), printNumberOfReturns (ref), countReturns (ref)
	local config = { isNot = p26.isNot, promise = p26.promise }
	Callback7(p27, v2, "expected", config)
	local MockName = p27.getMockName()
	local Mock = p27.mock
	local Calls = Mock.calls
	local Results = Mock.results
	local CountResults = #Results
	local IsEqualReturn = CountResults >= 1 and isEqualReturn(p28, Results[CountResults])
	
	return {
		message = if IsEqualReturn then function(): string
			-- upvalues: CountResults (copy), Results (copy), MatcherHintFunction (upval), v2 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p28 (copy), StringifyFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
			local List = {}
			
			if CountResults > 1 then
				table.insert(List, { CountResults - 1, Results[CountResults - 1] })
			end
			table.insert(List, { CountResults, Results[CountResults] })
			local Text = MatcherHintFunction(v2, MockName, "expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(PrintExpectedFunction(p28))
			
			if #Results ~= 1 or Results[1].type ~= "return" or StringifyFunction(Results[1].value) ~= StringifyFunction(p28) then
				Text ..= printReceivedResults("Received:       ", p28, List, #Results == 1, CountResults)
			end
			return Text .. printNumberOfReturns(countReturns(Results), #Calls)
		end else function(): string
			-- upvalues: CountResults (copy), isEqualReturn (upval), p28 (copy), Results (copy), MatcherHintFunction (upval), v2 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
			local List = {}
			
			if CountResults >= 1 then
				if CountResults > 1 then
					local CountResultsDelta = CountResults - 1
					while CountResultsDelta >= 1 and not isEqualReturn(p28, Results[CountResultsDelta]) do
						CountResultsDelta -= 1
					end
					if CountResultsDelta < 1 then
						CountResultsDelta = CountResults - 1
					end
					table.insert(List, { CountResultsDelta, Results[CountResultsDelta] })
				end
				table.insert(List, { CountResults, Results[CountResults] })
			end
			return MatcherHintFunction(v2, MockName, "expected", config) .. "\n\n" .. ("Expected: %s\n"):format(PrintExpectedFunction(p28)) .. printReceivedResults("Received: ", p28, List, #Results == 1, CountResults) .. printNumberOfReturns(countReturns(Results), #Calls)
		end,
		pass = IsEqualReturn
	}
end

local v3 = "nthCalledWith"

local function NthCalledWith(p29, p30, p31: number, ...)
	-- upvalues: SymbolModule (copy), Callback5 (ref), v3 (copy), Number (copy), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), PrintWithTypeFunction (copy), StringifyFunction (copy), Callback6 (ref), Array (copy), isEqualCall (ref), printExpectedArgs (ref), printReceivedCallsNegative (ref), PrintReceivedFunction (copy), printExpectedReceivedCallsPositive (ref), isExpand (ref)
	local Nils = { ... }
	
	for i = 1, select("#", ...) do
		if Nils[i] == nil then
			Nils[i] = SymbolModule.for_("$$nil")
		end
	end
	local config = {
		secondArgument = "...expected",
		expectedColor = function(p32)
			return p32
		end,
		isNot = p29.isNot,
		promise = p29.promise
	}
	Callback5(p30, v3, "n", config)
	
	if not Number.isSafeInteger(p31) or p31 < 1 then
		error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(v3, nil, "n", config), ("%s must be a positive integer"):format("n"), PrintWithTypeFunction("n", p31, StringifyFunction))))
	end
	local CallbackResult = Callback6(p30)
	local Spy = nil
	Spy = if CallbackResult then "spy" else p30.getMockName()
	local MapResult = nil
	MapResult = if CallbackResult then Array.map(p30.calls:all(), function(p32)
		return p32.args
	end) else p30.mock.calls
	local CountMapResult = #MapResult
	local IsEqualCall = p31 <= CountMapResult and isEqualCall(Nils, MapResult[p31])
	
	return {
		message = if IsEqualCall then function(): string
			-- upvalues: p31 (copy), MapResult (ref), CountMapResult (copy), MatcherHintFunction (upval), v3 (upval), Spy (ref), config (copy), p31 (copy), printExpectedArgs (upval), Nils (copy), StringifyFunction (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval)
			local List = {}
			
			if p31 - 1 >= 1 then
				table.insert(List, { p31 - 1, MapResult[p31 - 1] })
			end
			table.insert(List, { p31, MapResult[p31] })
			
			if p31 + 1 <= CountMapResult then
				table.insert(List, { p31 + 1, MapResult[p31 + 1] })
			end
			local Text = MatcherHintFunction(v3, Spy, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p31))) .. ("Expected: never %s\n"):format(printExpectedArgs(Nils))
			
			if #MapResult ~= 1 or StringifyFunction(MapResult[1]) ~= StringifyFunction(Nils) then
				Text ..= printReceivedCallsNegative(Nils, List, #MapResult == 1, p31)
			end
			return Text .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end else function(): string
			-- upvalues: p31 (copy), CountMapResult (copy), isEqualCall (upval), Nils (copy), MapResult (ref), MatcherHintFunction (upval), v3 (upval), Spy (ref), config (copy), p31 (copy), printExpectedReceivedCallsPositive (upval), isExpand (upval), p29 (copy), PrintReceivedFunction (upval)
			local List = {}
			
			if p31 <= CountMapResult then
				if p31 - 1 >= 1 then
					local Count = p31 - 1
					while Count >= 1 and not isEqualCall(Nils, MapResult[Count]) do
						Count -= 1
					end
					if Count < 1 then
						Count = p31 - 1
					end
					table.insert(List, { Count, MapResult[Count] })
				end
				table.insert(List, { p31, MapResult[p31] })
				
				if p31 + 1 <= CountMapResult then
					local Count = p31 + 1
					while Count <= CountMapResult and not isEqualCall(Nils, MapResult[Count]) do
						Count += 1
					end
					if CountMapResult <= Count then
						Count = p31 + 1
					end
					table.insert(List, { Count, MapResult[Count] })
				end
			elseif CountMapResult > 1 then
				local CountMapResultDelta = CountMapResult - 1
				while CountMapResultDelta >= 1 and not isEqualCall(Nils, MapResult[CountMapResultDelta]) do
					CountMapResultDelta -= 1
				end
				if CountMapResultDelta < 1 then
					CountMapResultDelta = CountMapResult - 1
				end
				table.insert(List, { CountMapResultDelta, MapResult[CountMapResultDelta] })
			end
			return MatcherHintFunction(v3, Spy, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p31))) .. printExpectedReceivedCallsPositive(Nils, List, isExpand(p29.expand), #MapResult == 1, p31) .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end,
		pass = IsEqualCall
	}
end

local v4 = "nthReturnedWith"

local function NthReturnedWith(p32, p33, p34: number, p35)
	-- upvalues: Callback7 (ref), v4 (copy), Number (copy), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), PrintWithTypeFunction (copy), StringifyFunction (copy), isEqualReturn (ref), PrintExpectedFunction (copy), printReceivedResults (ref), printNumberOfReturns (ref), countReturns (ref)
	local config = {
		secondArgument = "expected",
		expectedColor = function(p36)
			return p36
		end,
		isNot = p32.isNot,
		promise = p32.promise
	}
	Callback7(p33, v4, "n", config)
	
	if not Number.isSafeInteger(p34) or p34 < 1 then
		error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(v4, nil, "n", config), ("%s must be a positive integer"):format("n"), PrintWithTypeFunction("n", p34, StringifyFunction))))
	end
	local MockName = p33.getMockName()
	local Mock = p33.mock
	local Calls = Mock.calls
	local Results = Mock.results
	local CountResults = #Results
	local IsEqualReturn = p34 <= CountResults and isEqualReturn(p35, Results[p34])
	
	return {
		message = if IsEqualReturn then function(): string
			-- upvalues: p34 (copy), Results (copy), CountResults (copy), MatcherHintFunction (upval), v4 (upval), MockName (copy), config (copy), p34 (copy), PrintExpectedFunction (upval), p35 (copy), StringifyFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
			local List = {}
			
			if p34 - 1 >= 1 then
				table.insert(List, { p34 - 1, Results[p34 - 1] })
			end
			table.insert(List, { p34, Results[p34] })
			
			if p34 + 1 <= CountResults then
				table.insert(List, { p34 + 1, Results[p34 + 1] })
			end
			local Text = MatcherHintFunction(v4, MockName, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p34))) .. ("Expected: never %s\n"):format(PrintExpectedFunction(p35))
			
			if #Results ~= 1 or Results[1].type ~= "return" or StringifyFunction(Results[1].value) ~= StringifyFunction(p35) then
				Text ..= printReceivedResults("Received:       ", p35, List, #Results == 1, p34)
			end
			return Text .. printNumberOfReturns(countReturns(Results), #Calls)
		end else function(): string
			-- upvalues: p34 (copy), CountResults (copy), isEqualReturn (upval), p35 (copy), Results (copy), MatcherHintFunction (upval), v4 (upval), MockName (copy), config (copy), p34 (copy), PrintExpectedFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
			local List = {}
			
			if p34 <= CountResults then
				if p34 - 1 >= 1 then
					local Count = p34 - 1
					while Count >= 1 and not isEqualReturn(p35, Results[Count]) do
						Count -= 1
					end
					if Count < 1 then
						Count = p34 - 1
					end
					table.insert(List, { Count, Results[Count] })
				end
				table.insert(List, { p34, Results[p34] })
				
				if p34 + 1 <= CountResults then
					local Count = p34 + 1
					while Count <= CountResults and not isEqualReturn(p35, Results[Count]) do
						Count += 1
					end
					if CountResults < Count then
						Count = p34 + 1
					end
					table.insert(List, { Count, Results[Count] })
				end
			elseif CountResults > 0 then
				local Count: number = CountResults
				while Count >= 1 and not isEqualReturn(p35, Results[Count]) do
					Count -= 1
				end
				if Count < 1 then
					Count = CountResults - 1
				end
				table.insert(List, { Count, Results[Count] })
			end
			return MatcherHintFunction(v4, MockName, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p34))) .. ("Expected: %s\n"):format(PrintExpectedFunction(p35)) .. printReceivedResults("Received: ", p35, List, #Results == 1, p34) .. printNumberOfReturns(countReturns(Results), #Calls)
		end,
		pass = IsEqualReturn
	}
end

local v5 = "toBeCalled"

local function ToBeCalled(p36, p37, p38)
	-- upvalues: EnsureNoExpectedFunction (copy), v5 (copy), Callback5 (ref), Callback6 (ref), Array (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy), printReceivedArgs (ref)
	local config = { isNot = p36.isNot, promise = p36.promise }
	EnsureNoExpectedFunction(p38, v5, config)
	Callback5(p37, v5, "", config)
	local CallbackResult = Callback6(p37)
	local Spy = nil
	Spy = if CallbackResult then "spy" else p37.getMockName()
	local CountResult = nil
	CountResult = if CallbackResult then p37.calls:count() else #p37.mock.calls
	local MapResult = nil
	MapResult = if CallbackResult then Array.map(p37.calls:all(), function(p39)
		return p39.args
	end) else p37.mock.calls
	local IsCountResultAbove = CountResult > 0
	
	return {
		message = if IsCountResultAbove then function(): string
			-- upvalues: MatcherHintFunction (upval), v5 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), CountResult (ref), Array (upval), MapResult (ref), printReceivedArgs (upval)
			return MatcherHintFunction(v5, Spy, "", config) .. "\n\n" .. ("Expected number of calls: %s\n"):format(PrintExpectedFunction(0)) .. ("Received number of calls: %s\n\n"):format(PrintReceivedFunction(CountResult)) .. Array.join(Array.reduce(MapResult, function(List, p39, p40)
				-- upvalues: printReceivedArgs (upval)
				if #List < 3 then
					table.insert(List, ("%s: %s"):format(tostring(p40), printReceivedArgs(p39)))
				end
				return List
			end, {}), "\n")
		end else function(): string
			-- upvalues: MatcherHintFunction (upval), v5 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), CountResult (ref)
			return MatcherHintFunction(v5, Spy, "", config) .. "\n\n" .. ("Expected number of calls: >= %s\n"):format(PrintExpectedFunction(1)) .. ("Received number of calls:    %s"):format(PrintReceivedFunction(CountResult))
		end,
		pass = IsCountResultAbove
	}
end

local v6 = "toBeCalledTimes"

local function ToBeCalledTimes(p36, p37, p38)
	-- upvalues: EnsureExpectedIsNonNegativeIntegerFunction (copy), v6 (copy), Callback5 (ref), Callback6 (ref), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
	local config = { isNot = p36.isNot, promise = p36.promise }
	EnsureExpectedIsNonNegativeIntegerFunction(p38, v6, config)
	Callback5(p37, v6, "expected", config)
	local CallbackResult = Callback6(p37)
	local Spy = nil
	Spy = if CallbackResult then "spy" else p37.getMockName()
	local CountResult = nil
	CountResult = if CallbackResult then p37.calls:count() else #p37.mock.calls
	local IsCountResultMatch = CountResult == p38
	
	return {
		message = if IsCountResultMatch then function(): string
			-- upvalues: MatcherHintFunction (upval), v6 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), p38 (copy)
			return MatcherHintFunction(v6, Spy, "expected", config) .. "\n\n" .. ("Expected number of calls: never %s"):format(PrintExpectedFunction(p38))
		end else function(): string
			-- upvalues: MatcherHintFunction (upval), v6 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), p38 (copy), PrintReceivedFunction (upval), CountResult (ref)
			return MatcherHintFunction(v6, Spy, "expected", config) .. "\n\n" .. ("Expected number of calls: %s\n"):format(PrintExpectedFunction(p38)) .. ("Received number of calls: %s"):format(PrintReceivedFunction(CountResult))
		end,
		pass = IsCountResultMatch
	}
end

local v7 = "toBeCalledWith"

local function ToBeCalledWith(p36, p37, ...)
	-- upvalues: SymbolModule (copy), Callback5 (ref), v7 (copy), Callback6 (ref), Array (copy), isEqualCall (ref), MatcherHintFunction (copy), printExpectedArgs (ref), StringifyFunction (copy), printReceivedCallsNegative (ref), PrintReceivedFunction (copy), printExpectedReceivedCallsPositive (ref), isExpand (ref)
	local Nils = { ... }
	
	for i = 1, select("#", ...) do
		if Nils[i] == nil then
			Nils[i] = SymbolModule.for_("$$nil")
		end
	end
	local config = { isNot = p36.isNot, promise = p36.promise }
	Callback5(p37, v7, "...expected", config)
	local CallbackResult = Callback6(p37)
	local Spy = nil
	Spy = if CallbackResult then "spy" else p37.getMockName()
	local MapResult = nil
	MapResult = if CallbackResult then Array.map(p37.calls:all(), function(p38)
		return p38.args
	end) else p37.mock.calls
	local SomeResult = Array.some(MapResult, function(p38)
		-- upvalues: isEqualCall (upval), Nils (copy)
		return isEqualCall(Nils, p38)
	end)
	
	return {
		message = if SomeResult then function(): string
			-- upvalues: MapResult (ref), isEqualCall (upval), Nils (copy), MatcherHintFunction (upval), v7 (upval), Spy (ref), config (copy), printExpectedArgs (upval), StringifyFunction (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval)
			local List = {}
			local Count = 1
			while Count <= #MapResult and #List < 3 do
				if isEqualCall(Nils, MapResult[Count]) then
					table.insert(List, { Count, MapResult[Count] })
				end
				Count += 1
			end
			local Text = MatcherHintFunction(v7, Spy, "...expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(printExpectedArgs(Nils))
			
			if #MapResult ~= 1 or StringifyFunction(MapResult[1]) ~= StringifyFunction(Nils) then
				Text ..= printReceivedCallsNegative(Nils, List, #MapResult == 1)
			end
			return Text .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end else function(): string
			-- upvalues: MapResult (ref), MatcherHintFunction (upval), v7 (upval), Spy (ref), config (copy), printExpectedReceivedCallsPositive (upval), Nils (copy), isExpand (upval), p36 (copy), PrintReceivedFunction (upval)
			local List = {}
			local Count = 1
			while Count <= #MapResult and #List < 3 do
				table.insert(List, { Count, MapResult[Count] })
				Count += 1
			end
			return MatcherHintFunction(v7, Spy, "...expected", config) .. "\n\n" .. printExpectedReceivedCallsPositive(Nils, List, isExpand(p36.expand), #MapResult == 1) .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end,
		pass = SomeResult
	}
end

local v8 = "toHaveBeenCalled"

local function ToHaveBeenCalled(p38, p39, p40)
	-- upvalues: EnsureNoExpectedFunction (copy), v8 (copy), Callback5 (ref), Callback6 (ref), Array (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy), printReceivedArgs (ref)
	local config = { isNot = p38.isNot, promise = p38.promise }
	EnsureNoExpectedFunction(p40, v8, config)
	Callback5(p39, v8, "", config)
	local CallbackResult = Callback6(p39)
	local Spy = nil
	Spy = if CallbackResult then "spy" else p39.getMockName()
	local CountResult = nil
	CountResult = if CallbackResult then p39.calls:count() else #p39.mock.calls
	local MapResult = nil
	MapResult = if CallbackResult then Array.map(p39.calls:all(), function(p41)
		return p41.args
	end) else p39.mock.calls
	local IsCountResultAbove = CountResult > 0
	
	return {
		message = if IsCountResultAbove then function(): string
			-- upvalues: MatcherHintFunction (upval), v8 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), CountResult (ref), Array (upval), MapResult (ref), printReceivedArgs (upval)
			return MatcherHintFunction(v8, Spy, "", config) .. "\n\n" .. ("Expected number of calls: %s\n"):format(PrintExpectedFunction(0)) .. ("Received number of calls: %s\n\n"):format(PrintReceivedFunction(CountResult)) .. Array.join(Array.reduce(MapResult, function(List, p41, p42)
				-- upvalues: printReceivedArgs (upval)
				if #List < 3 then
					table.insert(List, ("%s: %s"):format(tostring(p42), printReceivedArgs(p41)))
				end
				return List
			end, {}), "\n")
		end else function(): string
			-- upvalues: MatcherHintFunction (upval), v8 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), CountResult (ref)
			return MatcherHintFunction(v8, Spy, "", config) .. "\n\n" .. ("Expected number of calls: >= %s\n"):format(PrintExpectedFunction(1)) .. ("Received number of calls:    %s"):format(PrintReceivedFunction(CountResult))
		end,
		pass = IsCountResultAbove
	}
end

local v9 = "toHaveBeenCalledTimes"

local function ToHaveBeenCalledTimes(p38, p39, p40)
	-- upvalues: EnsureExpectedIsNonNegativeIntegerFunction (copy), v9 (copy), Callback5 (ref), Callback6 (ref), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
	local config = { isNot = p38.isNot, promise = p38.promise }
	EnsureExpectedIsNonNegativeIntegerFunction(p40, v9, config)
	Callback5(p39, v9, "expected", config)
	local CallbackResult = Callback6(p39)
	local Spy = nil
	Spy = if CallbackResult then "spy" else p39.getMockName()
	local CountResult = nil
	CountResult = if CallbackResult then p39.calls:count() else #p39.mock.calls
	local IsCountResultMatch = CountResult == p40
	
	return {
		message = if IsCountResultMatch then function(): string
			-- upvalues: MatcherHintFunction (upval), v9 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), p40 (copy)
			return MatcherHintFunction(v9, Spy, "expected", config) .. "\n\n" .. ("Expected number of calls: never %s"):format(PrintExpectedFunction(p40))
		end else function(): string
			-- upvalues: MatcherHintFunction (upval), v9 (upval), Spy (ref), config (copy), PrintExpectedFunction (upval), p40 (copy), PrintReceivedFunction (upval), CountResult (ref)
			return MatcherHintFunction(v9, Spy, "expected", config) .. "\n\n" .. ("Expected number of calls: %s\n"):format(PrintExpectedFunction(p40)) .. ("Received number of calls: %s"):format(PrintReceivedFunction(CountResult))
		end,
		pass = IsCountResultMatch
	}
end

local v10 = "toHaveBeenCalledWith"

local function ToHaveBeenCalledWith(p38, p39, ...)
	-- upvalues: SymbolModule (copy), Callback5 (ref), v10 (copy), Callback6 (ref), Array (copy), isEqualCall (ref), MatcherHintFunction (copy), printExpectedArgs (ref), StringifyFunction (copy), printReceivedCallsNegative (ref), PrintReceivedFunction (copy), printExpectedReceivedCallsPositive (ref), isExpand (ref)
	local Nils = { ... }
	
	for i = 1, select("#", ...) do
		if Nils[i] == nil then
			Nils[i] = SymbolModule.for_("$$nil")
		end
	end
	local config = { isNot = p38.isNot, promise = p38.promise }
	Callback5(p39, v10, "...expected", config)
	local CallbackResult = Callback6(p39)
	local Spy = nil
	Spy = if CallbackResult then "spy" else p39.getMockName()
	local MapResult = nil
	MapResult = if CallbackResult then Array.map(p39.calls:all(), function(p40)
		return p40.args
	end) else p39.mock.calls
	local SomeResult = Array.some(MapResult, function(p40)
		-- upvalues: isEqualCall (upval), Nils (copy)
		return isEqualCall(Nils, p40)
	end)
	
	return {
		message = if SomeResult then function(): string
			-- upvalues: MapResult (ref), isEqualCall (upval), Nils (copy), MatcherHintFunction (upval), v10 (upval), Spy (ref), config (copy), printExpectedArgs (upval), StringifyFunction (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval)
			local List = {}
			local Count = 1
			while Count <= #MapResult and #List < 3 do
				if isEqualCall(Nils, MapResult[Count]) then
					table.insert(List, { Count, MapResult[Count] })
				end
				Count += 1
			end
			local Text = MatcherHintFunction(v10, Spy, "...expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(printExpectedArgs(Nils))
			
			if #MapResult ~= 1 or StringifyFunction(MapResult[1]) ~= StringifyFunction(Nils) then
				Text ..= printReceivedCallsNegative(Nils, List, #MapResult == 1)
			end
			return Text .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end else function(): string
			-- upvalues: MapResult (ref), MatcherHintFunction (upval), v10 (upval), Spy (ref), config (copy), printExpectedReceivedCallsPositive (upval), Nils (copy), isExpand (upval), p38 (copy), PrintReceivedFunction (upval)
			local List = {}
			local Count = 1
			while Count <= #MapResult and #List < 3 do
				table.insert(List, { Count, MapResult[Count] })
				Count += 1
			end
			return MatcherHintFunction(v10, Spy, "...expected", config) .. "\n\n" .. printExpectedReceivedCallsPositive(Nils, List, isExpand(p38.expand), #MapResult == 1) .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end,
		pass = SomeResult
	}
end

local v11 = "toHaveBeenLastCalledWith"

local function ToHaveBeenLastCalledWith(p40, p41, ...)
	-- upvalues: SymbolModule (copy), Callback5 (ref), v11 (copy), Callback6 (ref), Array (copy), isEqualCall (ref), MatcherHintFunction (copy), printExpectedArgs (ref), StringifyFunction (copy), printReceivedCallsNegative (ref), PrintReceivedFunction (copy), printExpectedReceivedCallsPositive (ref), isExpand (ref)
	local Nils = { ... }
	
	for i = 1, select("#", ...) do
		if Nils[i] == nil then
			Nils[i] = SymbolModule.for_("$$nil")
		end
	end
	local config = { isNot = p40.isNot, promise = p40.promise }
	Callback5(p41, v11, "...expected", config)
	local CallbackResult = Callback6(p41)
	local Spy = nil
	Spy = if CallbackResult then "spy" else p41.getMockName()
	local MapResult = nil
	MapResult = if CallbackResult then Array.map(p41.calls:all(), function(p42)
		return p42.args
	end) else p41.mock.calls
	local CountMapResult = #MapResult
	local IsEqualCall = CountMapResult >= 1 and isEqualCall(Nils, MapResult[CountMapResult])
	
	return {
		message = if IsEqualCall then function(): string
			-- upvalues: CountMapResult (copy), MapResult (ref), MatcherHintFunction (upval), v11 (upval), Spy (ref), config (copy), printExpectedArgs (upval), Nils (copy), StringifyFunction (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval)
			local List = {}
			
			if CountMapResult > 1 then
				table.insert(List, { CountMapResult - 1, MapResult[CountMapResult - 1] })
			end
			table.insert(List, { CountMapResult, MapResult[CountMapResult] })
			local Text = MatcherHintFunction(v11, Spy, "...expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(printExpectedArgs(Nils))
			
			if #MapResult ~= 1 or StringifyFunction(MapResult[1]) ~= StringifyFunction(Nils) then
				Text ..= printReceivedCallsNegative(Nils, List, #MapResult == 1, CountMapResult)
			end
			return Text .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end else function(): string
			-- upvalues: CountMapResult (copy), isEqualCall (upval), Nils (copy), MapResult (ref), MatcherHintFunction (upval), v11 (upval), Spy (ref), config (copy), printExpectedReceivedCallsPositive (upval), isExpand (upval), p40 (copy), PrintReceivedFunction (upval)
			local List = {}
			
			if CountMapResult >= 1 then
				if CountMapResult > 1 then
					local CountMapResultDelta = CountMapResult - 1
					while CountMapResultDelta >= 1 and not isEqualCall(Nils, MapResult[CountMapResultDelta]) do
						CountMapResultDelta -= 1
					end
					if CountMapResultDelta < 1 then
						CountMapResultDelta = CountMapResult - 1
					end
					table.insert(List, { CountMapResultDelta, MapResult[CountMapResultDelta] })
				end
				table.insert(List, { CountMapResult, MapResult[CountMapResult] })
			end
			return MatcherHintFunction(v11, Spy, "...expected", config) .. "\n\n" .. printExpectedReceivedCallsPositive(Nils, List, isExpand(p40.expand), #MapResult == 1, CountMapResult) .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end,
		pass = IsEqualCall
	}
end

local v12 = "toHaveBeenNthCalledWith"

local function ToHaveBeenNthCalledWith(p42, p43, p44: number, ...)
	-- upvalues: SymbolModule (copy), Callback5 (ref), v12 (copy), Number (copy), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), PrintWithTypeFunction (copy), StringifyFunction (copy), Callback6 (ref), Array (copy), isEqualCall (ref), printExpectedArgs (ref), printReceivedCallsNegative (ref), PrintReceivedFunction (copy), printExpectedReceivedCallsPositive (ref), isExpand (ref)
	local Nils = { ... }
	
	for i = 1, select("#", ...) do
		if Nils[i] == nil then
			Nils[i] = SymbolModule.for_("$$nil")
		end
	end
	local config = {
		secondArgument = "...expected",
		expectedColor = function(p45)
			return p45
		end,
		isNot = p42.isNot,
		promise = p42.promise
	}
	Callback5(p43, v12, "n", config)
	
	if not Number.isSafeInteger(p44) or p44 < 1 then
		error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(v12, nil, "n", config), ("%s must be a positive integer"):format("n"), PrintWithTypeFunction("n", p44, StringifyFunction))))
	end
	local CallbackResult = Callback6(p43)
	local Spy = nil
	Spy = if CallbackResult then "spy" else p43.getMockName()
	local MapResult = nil
	MapResult = if CallbackResult then Array.map(p43.calls:all(), function(p45)
		return p45.args
	end) else p43.mock.calls
	local CountMapResult = #MapResult
	local IsEqualCall = p44 <= CountMapResult and isEqualCall(Nils, MapResult[p44])
	
	return {
		message = if IsEqualCall then function(): string
			-- upvalues: p44 (copy), MapResult (ref), CountMapResult (copy), MatcherHintFunction (upval), v12 (upval), Spy (ref), config (copy), p44 (copy), printExpectedArgs (upval), Nils (copy), StringifyFunction (upval), printReceivedCallsNegative (upval), PrintReceivedFunction (upval)
			local List = {}
			
			if p44 - 1 >= 1 then
				table.insert(List, { p44 - 1, MapResult[p44 - 1] })
			end
			table.insert(List, { p44, MapResult[p44] })
			
			if p44 + 1 <= CountMapResult then
				table.insert(List, { p44 + 1, MapResult[p44 + 1] })
			end
			local Text = MatcherHintFunction(v12, Spy, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p44))) .. ("Expected: never %s\n"):format(printExpectedArgs(Nils))
			
			if #MapResult ~= 1 or StringifyFunction(MapResult[1]) ~= StringifyFunction(Nils) then
				Text ..= printReceivedCallsNegative(Nils, List, #MapResult == 1, p44)
			end
			return Text .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end else function(): string
			-- upvalues: p44 (copy), CountMapResult (copy), isEqualCall (upval), Nils (copy), MapResult (ref), MatcherHintFunction (upval), v12 (upval), Spy (ref), config (copy), p44 (copy), printExpectedReceivedCallsPositive (upval), isExpand (upval), p42 (copy), PrintReceivedFunction (upval)
			local List = {}
			
			if p44 <= CountMapResult then
				if p44 - 1 >= 1 then
					local Count = p44 - 1
					while Count >= 1 and not isEqualCall(Nils, MapResult[Count]) do
						Count -= 1
					end
					if Count < 1 then
						Count = p44 - 1
					end
					table.insert(List, { Count, MapResult[Count] })
				end
				table.insert(List, { p44, MapResult[p44] })
				
				if p44 + 1 <= CountMapResult then
					local Count = p44 + 1
					while Count <= CountMapResult and not isEqualCall(Nils, MapResult[Count]) do
						Count += 1
					end
					if CountMapResult <= Count then
						Count = p44 + 1
					end
					table.insert(List, { Count, MapResult[Count] })
				end
			elseif CountMapResult > 1 then
				local CountMapResultDelta = CountMapResult - 1
				while CountMapResultDelta >= 1 and not isEqualCall(Nils, MapResult[CountMapResultDelta]) do
					CountMapResultDelta -= 1
				end
				if CountMapResultDelta < 1 then
					CountMapResultDelta = CountMapResult - 1
				end
				table.insert(List, { CountMapResultDelta, MapResult[CountMapResultDelta] })
			end
			return MatcherHintFunction(v12, Spy, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p44))) .. printExpectedReceivedCallsPositive(Nils, List, isExpand(p42.expand), #MapResult == 1, p44) .. ("\nNumber of calls: %s"):format(PrintReceivedFunction(#MapResult))
		end,
		pass = IsEqualCall
	}
end

local v13 = "toHaveLastReturnedWith"

local function ToHaveLastReturnedWith(p45, p46, p47)
	-- upvalues: Callback7 (ref), v13 (copy), isEqualReturn (ref), MatcherHintFunction (copy), PrintExpectedFunction (copy), StringifyFunction (copy), printReceivedResults (ref), printNumberOfReturns (ref), countReturns (ref)
	local config = { isNot = p45.isNot, promise = p45.promise }
	Callback7(p46, v13, "expected", config)
	local MockName = p46.getMockName()
	local Mock = p46.mock
	local Calls = Mock.calls
	local Results = Mock.results
	local CountResults = #Results
	local IsEqualReturn = CountResults >= 1 and isEqualReturn(p47, Results[CountResults])
	
	return {
		message = if IsEqualReturn then function(): string
			-- upvalues: CountResults (copy), Results (copy), MatcherHintFunction (upval), v13 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p47 (copy), StringifyFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
			local List = {}
			
			if CountResults > 1 then
				table.insert(List, { CountResults - 1, Results[CountResults - 1] })
			end
			table.insert(List, { CountResults, Results[CountResults] })
			local Text = MatcherHintFunction(v13, MockName, "expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(PrintExpectedFunction(p47))
			
			if #Results ~= 1 or Results[1].type ~= "return" or StringifyFunction(Results[1].value) ~= StringifyFunction(p47) then
				Text ..= printReceivedResults("Received:       ", p47, List, #Results == 1, CountResults)
			end
			return Text .. printNumberOfReturns(countReturns(Results), #Calls)
		end else function(): string
			-- upvalues: CountResults (copy), isEqualReturn (upval), p47 (copy), Results (copy), MatcherHintFunction (upval), v13 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
			local List = {}
			
			if CountResults >= 1 then
				if CountResults > 1 then
					local CountResultsDelta = CountResults - 1
					while CountResultsDelta >= 1 and not isEqualReturn(p47, Results[CountResultsDelta]) do
						CountResultsDelta -= 1
					end
					if CountResultsDelta < 1 then
						CountResultsDelta = CountResults - 1
					end
					table.insert(List, { CountResultsDelta, Results[CountResultsDelta] })
				end
				table.insert(List, { CountResults, Results[CountResults] })
			end
			return MatcherHintFunction(v13, MockName, "expected", config) .. "\n\n" .. ("Expected: %s\n"):format(PrintExpectedFunction(p47)) .. printReceivedResults("Received: ", p47, List, #Results == 1, CountResults) .. printNumberOfReturns(countReturns(Results), #Calls)
		end,
		pass = IsEqualReturn
	}
end

local v14 = "toHaveNthReturnedWith"

local function ToHaveNthReturnedWith(p48, p49, p50: number, p51)
	-- upvalues: Callback7 (ref), v14 (copy), Number (copy), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), PrintWithTypeFunction (copy), StringifyFunction (copy), isEqualReturn (ref), PrintExpectedFunction (copy), printReceivedResults (ref), printNumberOfReturns (ref), countReturns (ref)
	local config = {
		secondArgument = "expected",
		expectedColor = function(p52)
			return p52
		end,
		isNot = p48.isNot,
		promise = p48.promise
	}
	Callback7(p49, v14, "n", config)
	
	if not Number.isSafeInteger(p50) or p50 < 1 then
		error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(v14, nil, "n", config), ("%s must be a positive integer"):format("n"), PrintWithTypeFunction("n", p50, StringifyFunction))))
	end
	local MockName = p49.getMockName()
	local Mock = p49.mock
	local Calls = Mock.calls
	local Results = Mock.results
	local CountResults = #Results
	local IsEqualReturn = p50 <= CountResults and isEqualReturn(p51, Results[p50])
	
	return {
		message = if IsEqualReturn then function(): string
			-- upvalues: p50 (copy), Results (copy), CountResults (copy), MatcherHintFunction (upval), v14 (upval), MockName (copy), config (copy), p50 (copy), PrintExpectedFunction (upval), p51 (copy), StringifyFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
			local List = {}
			
			if p50 - 1 >= 1 then
				table.insert(List, { p50 - 1, Results[p50 - 1] })
			end
			table.insert(List, { p50, Results[p50] })
			
			if p50 + 1 <= CountResults then
				table.insert(List, { p50 + 1, Results[p50 + 1] })
			end
			local Text = MatcherHintFunction(v14, MockName, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p50))) .. ("Expected: never %s\n"):format(PrintExpectedFunction(p51))
			
			if #Results ~= 1 or Results[1].type ~= "return" or StringifyFunction(Results[1].value) ~= StringifyFunction(p51) then
				Text ..= printReceivedResults("Received:       ", p51, List, #Results == 1, p50)
			end
			return Text .. printNumberOfReturns(countReturns(Results), #Calls)
		end else function(): string
			-- upvalues: p50 (copy), CountResults (copy), isEqualReturn (upval), p51 (copy), Results (copy), MatcherHintFunction (upval), v14 (upval), MockName (copy), config (copy), p50 (copy), PrintExpectedFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
			local List = {}
			
			if p50 <= CountResults then
				if p50 - 1 >= 1 then
					local Count = p50 - 1
					while Count >= 1 and not isEqualReturn(p51, Results[Count]) do
						Count -= 1
					end
					if Count < 1 then
						Count = p50 - 1
					end
					table.insert(List, { Count, Results[Count] })
				end
				table.insert(List, { p50, Results[p50] })
				
				if p50 + 1 <= CountResults then
					local Count = p50 + 1
					while Count <= CountResults and not isEqualReturn(p51, Results[Count]) do
						Count += 1
					end
					if CountResults < Count then
						Count = p50 + 1
					end
					table.insert(List, { Count, Results[Count] })
				end
			elseif CountResults > 0 then
				local Count: number = CountResults
				while Count >= 1 and not isEqualReturn(p51, Results[Count]) do
					Count -= 1
				end
				if Count < 1 then
					Count = CountResults - 1
				end
				table.insert(List, { Count, Results[Count] })
			end
			return MatcherHintFunction(v14, MockName, "n", config) .. "\n\n" .. ("n: %s\n"):format((tostring(p50))) .. ("Expected: %s\n"):format(PrintExpectedFunction(p51)) .. printReceivedResults("Received: ", p51, List, #Results == 1, p50) .. printNumberOfReturns(countReturns(Results), #Calls)
		end,
		pass = IsEqualReturn
	}
end

local v15 = "toHaveReturned"

local function ToHaveReturned(p52, p53, p54)
	-- upvalues: EnsureNoExpectedFunction (copy), v15 (copy), Callback7 (ref), Array (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
	local config = { isNot = p52.isNot, promise = p52.promise }
	EnsureNoExpectedFunction(p54, v15, config)
	Callback7(p53, v15, "", config)
	local MockName = p53.getMockName()
	local ReduceResult: number = Array.reduce(p53.mock.results, function(p55: number, p56): number
		return if p56.type == "return" then p55 + 1 else p55
	end, 0)
	local IsReduceResultAbove = ReduceResult > 0
	
	return {
		message = if IsReduceResultAbove then function(): string
			-- upvalues: MatcherHintFunction (upval), v15 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), ReduceResult (copy), Array (upval), p53 (copy)
			local Text = MatcherHintFunction(v15, MockName, "", config) .. "\n\n" .. ("Expected number of returns: %s\n"):format(PrintExpectedFunction(0)) .. ("Received number of returns: %s\n\n"):format(PrintReceivedFunction(ReduceResult)) .. Array.join(Array.reduce(p53.mock.results, function(List, p55, p56)
				-- upvalues: PrintReceivedFunction (upval)
				if p55.type == "return" and #List < 3 then
					table.insert(List, ("%s: %s"):format(tostring(p56), PrintReceivedFunction(p55.value)))
				end
				return List
			end, {}), "\n")
			
			if #p53.mock.calls ~= ReduceResult then
				Text ..= "\n\nReceived number of calls:   " .. PrintReceivedFunction(#p53.mock.calls)
			end
			return Text
		end else function(): string
			-- upvalues: MatcherHintFunction (upval), v15 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), ReduceResult (copy), p53 (copy)
			local Text = MatcherHintFunction(v15, MockName, "", config) .. "\n\n" .. ("Expected number of returns: >= %s\n"):format(PrintExpectedFunction(1)) .. ("Received number of returns:    %s"):format(PrintReceivedFunction(ReduceResult))
			
			if #p53.mock.calls ~= ReduceResult then
				Text ..= ("\nReceived number of calls:      %s"):format(PrintReceivedFunction(#p53.mock.calls))
			end
			return Text
		end,
		pass = IsReduceResultAbove
	}
end

local v16 = "toHaveReturnedTimes"

local function ToHaveReturnedTimes(p52, p53, p54)
	-- upvalues: EnsureExpectedIsNonNegativeIntegerFunction (copy), v16 (copy), Callback7 (ref), Array (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
	local config = { isNot = p52.isNot, promise = p52.promise }
	EnsureExpectedIsNonNegativeIntegerFunction(p54, v16, config)
	Callback7(p53, v16, "expected", config)
	local MockName = p53.getMockName()
	local ReduceResult = Array.reduce(p53.mock.results, function(p55: number, p56): number
		return if p56.type == "return" then p55 + 1 else p55
	end, 0)
	local IsReduceResultMatch = ReduceResult == p54
	
	return {
		message = if IsReduceResultMatch then function(): string
			-- upvalues: MatcherHintFunction (upval), v16 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p54 (copy), p53 (copy), ReduceResult (copy), PrintReceivedFunction (upval)
			local Text = MatcherHintFunction(v16, MockName, "expected", config) .. "\n\n" .. ("Expected number of returns: never %s"):format(PrintExpectedFunction(p54))
			
			if #p53.mock.calls ~= ReduceResult then
				Text ..= ("\n\nReceived number of calls:         %s"):format(PrintReceivedFunction(#p53.mock.calls))
			end
			return Text
		end else function(): string
			-- upvalues: MatcherHintFunction (upval), v16 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p54 (copy), PrintReceivedFunction (upval), ReduceResult (copy), p53 (copy)
			local Text = MatcherHintFunction(v16, MockName, "expected", config) .. "\n\n" .. ("Expected number of returns: %s\n"):format(PrintExpectedFunction(p54)) .. ("Received number of returns: %s"):format(PrintReceivedFunction(ReduceResult))
			
			if #p53.mock.calls ~= ReduceResult then
				Text ..= ("\nReceived number of calls:   %s"):format(PrintReceivedFunction(#p53.mock.calls))
			end
			return Text
		end,
		pass = IsReduceResultMatch
	}
end

local v17 = "toHaveReturnedWith"

local function ToHaveReturnedWith(p52, p53, p54)
	-- upvalues: Callback7 (ref), v17 (copy), Array (copy), isEqualReturn (ref), MatcherHintFunction (copy), PrintExpectedFunction (copy), StringifyFunction (copy), printReceivedResults (ref), printNumberOfReturns (ref), countReturns (ref)
	local config = { isNot = p52.isNot, promise = p52.promise }
	Callback7(p53, v17, "expected", config)
	local MockName = p53.getMockName()
	local Mock = p53.mock
	local Calls = Mock.calls
	local Results = Mock.results
	local SomeResult = Array.some(Results, function(p55)
		-- upvalues: isEqualReturn (upval), p54 (copy)
		return isEqualReturn(p54, p55)
	end)
	
	return {
		message = if SomeResult then function(): string
			-- upvalues: Results (copy), isEqualReturn (upval), p54 (copy), MatcherHintFunction (upval), v17 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), StringifyFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
			local List = {}
			local Count = 1
			while Count <= #Results and #List < 3 do
				if isEqualReturn(p54, Results[Count]) then
					table.insert(List, { Count, Results[Count] })
				end
				Count += 1
			end
			local Text = MatcherHintFunction(v17, MockName, "expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(PrintExpectedFunction(p54))
			
			if #Results ~= 1 or Results[1].type ~= "return" or StringifyFunction(Results[1].value) ~= StringifyFunction(p54) then
				Text ..= printReceivedResults("Received:       ", p54, List, #Results == 1)
			end
			return Text .. printNumberOfReturns(countReturns(Results), #Calls)
		end else function(): string
			-- upvalues: Results (copy), MatcherHintFunction (upval), v17 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p54 (copy), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
			local List = {}
			local Count = 1
			while Count <= #Results and #List < 3 do
				table.insert(List, { Count, Results[Count] })
				Count += 1
			end
			return MatcherHintFunction(v17, MockName, "expected", config) .. "\n\n" .. ("Expected: %s\n"):format(PrintExpectedFunction(p54)) .. printReceivedResults("Received: ", p54, List, #Results == 1) .. printNumberOfReturns(countReturns(Results), #Calls)
		end,
		pass = SomeResult
	}
end

local v18 = "toReturn"

local function ToReturn(p55, p56, p57)
	-- upvalues: EnsureNoExpectedFunction (copy), v18 (copy), Callback7 (ref), Array (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
	local config = { isNot = p55.isNot, promise = p55.promise }
	EnsureNoExpectedFunction(p57, v18, config)
	Callback7(p56, v18, "", config)
	local MockName = p56.getMockName()
	local ReduceResult: number = Array.reduce(p56.mock.results, function(p58: number, p59): number
		return if p59.type == "return" then p58 + 1 else p58
	end, 0)
	local IsReduceResultAbove = ReduceResult > 0
	
	return {
		message = if IsReduceResultAbove then function(): string
			-- upvalues: MatcherHintFunction (upval), v18 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), ReduceResult (copy), Array (upval), p56 (copy)
			local Text = MatcherHintFunction(v18, MockName, "", config) .. "\n\n" .. ("Expected number of returns: %s\n"):format(PrintExpectedFunction(0)) .. ("Received number of returns: %s\n\n"):format(PrintReceivedFunction(ReduceResult)) .. Array.join(Array.reduce(p56.mock.results, function(List, p58, p59)
				-- upvalues: PrintReceivedFunction (upval)
				if p58.type == "return" and #List < 3 then
					table.insert(List, ("%s: %s"):format(tostring(p59), PrintReceivedFunction(p58.value)))
				end
				return List
			end, {}), "\n")
			
			if #p56.mock.calls ~= ReduceResult then
				Text ..= "\n\nReceived number of calls:   " .. PrintReceivedFunction(#p56.mock.calls)
			end
			return Text
		end else function(): string
			-- upvalues: MatcherHintFunction (upval), v18 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), PrintReceivedFunction (upval), ReduceResult (copy), p56 (copy)
			local Text = MatcherHintFunction(v18, MockName, "", config) .. "\n\n" .. ("Expected number of returns: >= %s\n"):format(PrintExpectedFunction(1)) .. ("Received number of returns:    %s"):format(PrintReceivedFunction(ReduceResult))
			
			if #p56.mock.calls ~= ReduceResult then
				Text ..= ("\nReceived number of calls:      %s"):format(PrintReceivedFunction(#p56.mock.calls))
			end
			return Text
		end,
		pass = IsReduceResultAbove
	}
end

local v19 = "toReturnTimes"

local function ToReturnTimes(p55, p56, p57)
	-- upvalues: EnsureExpectedIsNonNegativeIntegerFunction (copy), v19 (copy), Callback7 (ref), Array (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
	local config = { isNot = p55.isNot, promise = p55.promise }
	EnsureExpectedIsNonNegativeIntegerFunction(p57, v19, config)
	Callback7(p56, v19, "expected", config)
	local MockName = p56.getMockName()
	local ReduceResult = Array.reduce(p56.mock.results, function(p58: number, p59): number
		return if p59.type == "return" then p58 + 1 else p58
	end, 0)
	local IsReduceResultMatch = ReduceResult == p57
	
	return {
		message = if IsReduceResultMatch then function(): string
			-- upvalues: MatcherHintFunction (upval), v19 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p57 (copy), p56 (copy), ReduceResult (copy), PrintReceivedFunction (upval)
			local Text = MatcherHintFunction(v19, MockName, "expected", config) .. "\n\n" .. ("Expected number of returns: never %s"):format(PrintExpectedFunction(p57))
			
			if #p56.mock.calls ~= ReduceResult then
				Text ..= ("\n\nReceived number of calls:         %s"):format(PrintReceivedFunction(#p56.mock.calls))
			end
			return Text
		end else function(): string
			-- upvalues: MatcherHintFunction (upval), v19 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p57 (copy), PrintReceivedFunction (upval), ReduceResult (copy), p56 (copy)
			local Text = MatcherHintFunction(v19, MockName, "expected", config) .. "\n\n" .. ("Expected number of returns: %s\n"):format(PrintExpectedFunction(p57)) .. ("Received number of returns: %s"):format(PrintReceivedFunction(ReduceResult))
			
			if #p56.mock.calls ~= ReduceResult then
				Text ..= ("\nReceived number of calls:   %s"):format(PrintReceivedFunction(#p56.mock.calls))
			end
			return Text
		end,
		pass = IsReduceResultMatch
	}
end

local v20 = "toReturnWith"
local SpyMatchersModule = {
	lastCalledWith = LastCalledWith,
	lastReturnedWith = LastReturnedWith,
	nthCalledWith = NthCalledWith,
	nthReturnedWith = NthReturnedWith,
	toBeCalled = ToBeCalled,
	toBeCalledTimes = ToBeCalledTimes,
	toBeCalledWith = ToBeCalledWith,
	toHaveBeenCalled = ToHaveBeenCalled,
	toHaveBeenCalledTimes = ToHaveBeenCalledTimes,
	toHaveBeenCalledWith = ToHaveBeenCalledWith,
	toHaveBeenLastCalledWith = ToHaveBeenLastCalledWith,
	toHaveBeenNthCalledWith = ToHaveBeenNthCalledWith,
	toHaveLastReturnedWith = ToHaveLastReturnedWith,
	toHaveNthReturnedWith = ToHaveNthReturnedWith,
	toHaveReturned = ToHaveReturned,
	toHaveReturnedTimes = ToHaveReturnedTimes,
	toHaveReturnedWith = ToHaveReturnedWith,
	toReturn = ToReturn,
	toReturnTimes = ToReturnTimes,
	toReturnWith = function(p55, p56, p57)
		-- upvalues: Callback7 (ref), v20 (copy), Array (copy), isEqualReturn (ref), MatcherHintFunction (copy), PrintExpectedFunction (copy), StringifyFunction (copy), printReceivedResults (ref), printNumberOfReturns (ref), countReturns (ref)
		local config = { isNot = p55.isNot, promise = p55.promise }
		Callback7(p56, v20, "expected", config)
		local MockName = p56.getMockName()
		local Mock = p56.mock
		local Calls = Mock.calls
		local Results = Mock.results
		local SomeResult = Array.some(Results, function(p58)
			-- upvalues: isEqualReturn (upval), p57 (copy)
			return isEqualReturn(p57, p58)
		end)
		
		return {
			message = if SomeResult then function(): string
				-- upvalues: Results (copy), isEqualReturn (upval), p57 (copy), MatcherHintFunction (upval), v20 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), StringifyFunction (upval), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
				local List = {}
				local Count = 1
				while Count <= #Results and #List < 3 do
					if isEqualReturn(p57, Results[Count]) then
						table.insert(List, { Count, Results[Count] })
					end
					Count += 1
				end
				local Text = MatcherHintFunction(v20, MockName, "expected", config) .. "\n\n" .. ("Expected: never %s\n"):format(PrintExpectedFunction(p57))
				
				if #Results ~= 1 or Results[1].type ~= "return" or StringifyFunction(Results[1].value) ~= StringifyFunction(p57) then
					Text ..= printReceivedResults("Received:       ", p57, List, #Results == 1)
				end
				return Text .. printNumberOfReturns(countReturns(Results), #Calls)
			end else function(): string
				-- upvalues: Results (copy), MatcherHintFunction (upval), v20 (upval), MockName (copy), config (copy), PrintExpectedFunction (upval), p57 (copy), printReceivedResults (upval), printNumberOfReturns (upval), countReturns (upval), Calls (copy)
				local List = {}
				local Count = 1
				while Count <= #Results and #List < 3 do
					table.insert(List, { Count, Results[Count] })
					Count += 1
				end
				return MatcherHintFunction(v20, MockName, "expected", config) .. "\n\n" .. ("Expected: %s\n"):format(PrintExpectedFunction(p57)) .. printReceivedResults("Received: ", p57, List, #Results == 1) .. printNumberOfReturns(countReturns(Results), #Calls)
			end,
			pass = SomeResult
		}
	end
}

isMock = function(p58): boolean
	return p58 ~= nil and (typeof(p58) == "table" and p58._isMockFunction == true)
end

Callback6 = function(p58): boolean
	return p58 ~= nil and (typeof(p58) == "table" and (p58.calls ~= nil and (typeof(p58.calls.all) == "function" and typeof(p58.calls.count) == "function")))
end

Callback5 = function(p58, p59, p60, p61)
	-- upvalues: isMock (ref), Callback6 (ref), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy)
	if not isMock(p58) and not Callback6(p58) then
		error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(p59, nil, p60, p61), ("%s value must be a mock or spy function"):format(RECEIVEDCOLORFunction("received")), PrintWithTypeFunction("Received", p58, PrintReceivedFunction))))
	end
end

Callback7 = function(p58, p59, p60, p61)
	-- upvalues: isMock (ref), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy)
	if not isMock(p58) then
		error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(p59, nil, p60, p61), ("%s value must be a mock function"):format(RECEIVEDCOLORFunction("received")), PrintWithTypeFunction("Received", p58, PrintReceivedFunction))))
	end
end

return SpyMatchersModule