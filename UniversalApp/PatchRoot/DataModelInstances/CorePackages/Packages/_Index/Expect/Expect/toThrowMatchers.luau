local Parent = script.Parent
local Parent1 = Parent.Parent
local GetTypeFunction = require(Parent1.JestGetType).getType
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local InstanceofFunction = LuauPolyfillModule.instanceof
local ErrorFunction = LuauPolyfillModule.Error
local _ = require(Parent1.RegExp)
local JestMatcherUtilsModule = require(Parent1.JestMatcherUtils)
local EXPECTEDCOLORFunction = JestMatcherUtilsModule.EXPECTED_COLOR
local RECEIVEDCOLORFunction = JestMatcherUtilsModule.RECEIVED_COLOR
local MatcherErrorMessageFunction = JestMatcherUtilsModule.matcherErrorMessage
local MatcherHintFunction = JestMatcherUtilsModule.matcherHint
local PrintDiffOrStringifyFunction = JestMatcherUtilsModule.printDiffOrStringify
local PrintExpectedFunction = JestMatcherUtilsModule.printExpected
local PrintReceivedFunction = JestMatcherUtilsModule.printReceived
local PrintWithTypeFunction = JestMatcherUtilsModule.printWithType
local StringifyFunction = JestMatcherUtilsModule.stringify
local FormatStackTraceFunction = require(Parent1.JestMessageUtil).formatStackTrace
local PrintModule = require(Parent.print)
local PrintExpectedConstructorNameFunction = PrintModule.printExpectedConstructorName
local PrintExpectedConstructorNameNotFunction = PrintModule.printExpectedConstructorNameNot
local PrintReceivedConstructorNameFunction = PrintModule.printReceivedConstructorName
local PrintReceivedConstructorNameNotFunction = PrintModule.printReceivedConstructorNameNot
local PrintReceivedStringContainExpectedResultFunction = PrintModule.printReceivedStringContainExpectedResult
local PrintReceivedStringContainExpectedSubstringFunction = PrintModule.printReceivedStringContainExpectedSubstring
local _ = require(Parent.types)
local IsErrorFunction = require(Parent.utils).isError
local Callback3 = nil
local Callback1 = nil
local Callback5 = nil
local Callback4 = nil
local Callback2 = nil
local Callback = nil
local Callback6 = nil
local Callback7 = nil
local Callback8 = nil

local function getThrown(Value)
	local IsString: boolean = Value ~= nil and (typeof(Value.message) == "string" or typeof(Value.message) == "table")
	
	return if IsString and typeof(Value.name) == "string" and typeof(Value.stack) == "string" then {
		isError = true,
		hasMessage = IsString,
		message = Value.message,
		value = Value
	} elseif IsString then {
		isError = false,
		hasMessage = IsString,
		message = Value.message,
		value = Value
	} else {
		isError = false,
		hasMessage = IsString,
		message = tostring(Value),
		value = Value
	}
end

local function createMatcher(p1, p2)
	-- upvalues: IsErrorFunction (copy), getThrown (copy), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy), GetTypeFunction (copy), StringifyFunction (copy), Callback (ref), Callback1 (ref), Callback2 (ref), Callback3 (ref), Callback4 (ref), Callback5 (ref), EXPECTEDCOLORFunction (copy), PrintExpectedFunction (copy)
	return function(p3, Callback6, p4)
		-- upvalues: p2 (copy), IsErrorFunction (upval), getThrown (upval), ErrorFunction (upval), MatcherErrorMessageFunction (upval), MatcherHintFunction (upval), p1 (copy), RECEIVEDCOLORFunction (upval), PrintWithTypeFunction (upval), PrintReceivedFunction (upval), GetTypeFunction (upval), StringifyFunction (upval), Callback (upval), Callback1 (upval), Callback2 (upval), Callback3 (upval), Callback4 (upval), Callback5 (upval), EXPECTEDCOLORFunction (upval), PrintExpectedFunction (upval)
		local config = { isNot = p3.isNot, promise = p3.promise }
		local v1 = nil
		
		if p2 and IsErrorFunction(Callback6) then
			v1 = getThrown(Callback6)
		elseif typeof(Callback6) == "function" or typeof(Callback6) == "table" and getmetatable(Callback6) and getmetatable(Callback6).__call then
			local function _(Text: string): string
				return string.match(Text, "[^\n]+")
			end
			
			local function diffStack(Text: string, Text1: string): string?
				local Text2 = ""
				local v2 = ""
				local Match: string? = string.match(Text, "[^\n]+")
				
				for i in string.gmatch(Text1, "[^\n]+") do
					if i == Match then
						return v2
					end
					v2 = Text2
					Text2 ..= "\n" .. i
				end
				return nil
			end
			
			local Traceback = nil
			local Success, Result = xpcall(function()
				-- upvalues: Traceback (ref), Callback6 (copy)
				Traceback = debug.traceback(nil, 2)
				Callback6()
			end, function(Err)
				-- upvalues: GetTypeFunction (upval), diffStack (copy), Traceback (ref), StringifyFunction (upval), ErrorFunction (upval)
				if Err == nil then
					Err = "nil"
				elseif GetTypeFunction(Err) == "error" or typeof(Err) == "table" and Err.message then
					if Err.stack == nil then
						Err.stack = diffStack(Traceback, debug.traceback())
						
						return Err
					end
					if not Err.stack:find("ThrowMatchers%-test%.js") then
						Err.stack = diffStack(Traceback, Err.stack)
					end
					return Err
				elseif typeof(Err) == "string" then
					local _, _, S09S3 = Err:find("[%S+\\.]+:[0-9]+:%s(.*)")
					
					if S09S3 ~= nil then
						Err = S09S3
					end
				elseif typeof(Err) == "table" then
					Err = StringifyFunction(Err)
				end
				local NewErrorFunction = ErrorFunction.new(Err)
				ErrorFunction.__captureStackTrace(NewErrorFunction, 3)
				local _, EndIndex = string.find(NewErrorFunction.stack, string.match(NewErrorFunction.stack, "[^\n]+"), 1, true)
				NewErrorFunction.stack = string.sub(NewErrorFunction.stack, EndIndex + 1 + 1)
				NewErrorFunction.stack = diffStack(Traceback, NewErrorFunction.stack)
				NewErrorFunction["$$robloxInternalJestError"] = true
				
				return NewErrorFunction
			end)
			
			if not Success then
				v1 = getThrown(Result)
			end
		elseif not p2 then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(p1, nil, if p4 == nil then "" else "expected", config), RECEIVEDCOLORFunction("received") .. " value must be a function", PrintWithTypeFunction("Received", Callback6, PrintReceivedFunction))))
		end
		if p4 == nil then
			return Callback(p1, config, v1)
		elseif typeof(p4) == "table" and typeof(p4.asymmetricMatch) == "function" then
			return Callback1(p1, config, v1, p4)
		elseif typeof(p4) == "string" then
			return Callback2(p1, config, v1, p4)
		elseif GetTypeFunction(p4) == "regexp" then
			return Callback3(p1, config, v1, p4)
		elseif typeof(p4) == "table" and typeof(p4.test) == "function" and typeof(p4.exec) == "function" then
			return Callback3(p1, config, v1, p4)
		elseif typeof(p4) == "table" and not p4.message then
			return Callback4(p1, config, v1, p4)
		elseif typeof(p4) == "table" then
			return Callback5(p1, config, v1, p4)
		else
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(p1, nil, nil, config), EXPECTEDCOLORFunction("expected") .. " value must be a string or regular expression or class or error", PrintWithTypeFunction("Expected", p4, PrintExpectedFunction))))
		end
	end
end

local v1 = nil
local v2 = "toThrow"

local function ToThrow(p3, Callback6, p4)
	-- upvalues: v1 (copy), IsErrorFunction (copy), getThrown (copy), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), v2 (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy), GetTypeFunction (copy), StringifyFunction (copy), Callback (ref), Callback1 (ref), Callback2 (ref), Callback3 (ref), Callback4 (ref), Callback5 (ref), EXPECTEDCOLORFunction (copy), PrintExpectedFunction (copy)
	local config = { isNot = p3.isNot, promise = p3.promise }
	local v3 = nil
	
	if v1 and IsErrorFunction(Callback6) then
		v3 = getThrown(Callback6)
	elseif typeof(Callback6) == "function" or typeof(Callback6) == "table" and getmetatable(Callback6) and getmetatable(Callback6).__call then
		local function _(Text: string): string
			return string.match(Text, "[^\n]+")
		end
		
		local function diffStack(Text: string, Text1: string): string?
			local Text2 = ""
			local v4 = ""
			local Match: string? = string.match(Text, "[^\n]+")
			
			for i in string.gmatch(Text1, "[^\n]+") do
				if i == Match then
					return v4
				end
				v4 = Text2
				Text2 ..= "\n" .. i
			end
			return nil
		end
		
		local Traceback = nil
		local Success, Result = xpcall(function()
			-- upvalues: Traceback (ref), Callback6 (copy)
			Traceback = debug.traceback(nil, 2)
			Callback6()
		end, function(Err)
			-- upvalues: GetTypeFunction (upval), diffStack (copy), Traceback (ref), StringifyFunction (upval), ErrorFunction (upval)
			if Err == nil then
				Err = "nil"
			elseif GetTypeFunction(Err) == "error" or typeof(Err) == "table" and Err.message then
				if Err.stack == nil then
					Err.stack = diffStack(Traceback, debug.traceback())
					
					return Err
				end
				if not Err.stack:find("ThrowMatchers%-test%.js") then
					Err.stack = diffStack(Traceback, Err.stack)
				end
				return Err
			elseif typeof(Err) == "string" then
				local _, _, S09S3 = Err:find("[%S+\\.]+:[0-9]+:%s(.*)")
				
				if S09S3 ~= nil then
					Err = S09S3
				end
			elseif typeof(Err) == "table" then
				Err = StringifyFunction(Err)
			end
			local NewErrorFunction = ErrorFunction.new(Err)
			ErrorFunction.__captureStackTrace(NewErrorFunction, 3)
			local _, EndIndex = string.find(NewErrorFunction.stack, string.match(NewErrorFunction.stack, "[^\n]+"), 1, true)
			NewErrorFunction.stack = string.sub(NewErrorFunction.stack, EndIndex + 1 + 1)
			NewErrorFunction.stack = diffStack(Traceback, NewErrorFunction.stack)
			NewErrorFunction["$$robloxInternalJestError"] = true
			
			return NewErrorFunction
		end)
		
		if not Success then
			v3 = getThrown(Result)
		end
	elseif not v1 then
		error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(v2, nil, if p4 == nil then "" else "expected", config), RECEIVEDCOLORFunction("received") .. " value must be a function", PrintWithTypeFunction("Received", Callback6, PrintReceivedFunction))))
	end
	if p4 == nil then
		return Callback(v2, config, v3)
	elseif typeof(p4) == "table" and typeof(p4.asymmetricMatch) == "function" then
		return Callback1(v2, config, v3, p4)
	elseif typeof(p4) == "string" then
		return Callback2(v2, config, v3, p4)
	elseif GetTypeFunction(p4) == "regexp" then
		return Callback3(v2, config, v3, p4)
	elseif typeof(p4) == "table" and typeof(p4.test) == "function" and typeof(p4.exec) == "function" then
		return Callback3(v2, config, v3, p4)
	elseif typeof(p4) == "table" and not p4.message then
		return Callback4(v2, config, v3, p4)
	elseif typeof(p4) == "table" then
		return Callback5(v2, config, v3, p4)
	else
		error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(v2, nil, nil, config), EXPECTEDCOLORFunction("expected") .. " value must be a string or regular expression or class or error", PrintWithTypeFunction("Expected", p4, PrintExpectedFunction))))
	end
end

local v4 = nil
local v5 = "toThrowError"
local Matchers = {
	toThrow = ToThrow,
	toThrowError = function(p5, Callback6, p6)
		-- upvalues: v4 (copy), IsErrorFunction (copy), getThrown (copy), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), v5 (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy), GetTypeFunction (copy), StringifyFunction (copy), Callback (ref), Callback1 (ref), Callback2 (ref), Callback3 (ref), Callback4 (ref), Callback5 (ref), EXPECTEDCOLORFunction (copy), PrintExpectedFunction (copy)
		local config = { isNot = p5.isNot, promise = p5.promise }
		local v6 = nil
		
		if v4 and IsErrorFunction(Callback6) then
			v6 = getThrown(Callback6)
		elseif typeof(Callback6) == "function" or typeof(Callback6) == "table" and getmetatable(Callback6) and getmetatable(Callback6).__call then
			local function _(Text: string): string
				return string.match(Text, "[^\n]+")
			end
			
			local function diffStack(Text: string, Text1: string): string?
				local Text2 = ""
				local v7 = ""
				local Match: string? = string.match(Text, "[^\n]+")
				
				for i in string.gmatch(Text1, "[^\n]+") do
					if i == Match then
						return v7
					end
					v7 = Text2
					Text2 ..= "\n" .. i
				end
				return nil
			end
			
			local Traceback = nil
			local Success, Result = xpcall(function()
				-- upvalues: Traceback (ref), Callback6 (copy)
				Traceback = debug.traceback(nil, 2)
				Callback6()
			end, function(Err)
				-- upvalues: GetTypeFunction (upval), diffStack (copy), Traceback (ref), StringifyFunction (upval), ErrorFunction (upval)
				if Err == nil then
					Err = "nil"
				elseif GetTypeFunction(Err) == "error" or typeof(Err) == "table" and Err.message then
					if Err.stack == nil then
						Err.stack = diffStack(Traceback, debug.traceback())
						
						return Err
					end
					if not Err.stack:find("ThrowMatchers%-test%.js") then
						Err.stack = diffStack(Traceback, Err.stack)
					end
					return Err
				elseif typeof(Err) == "string" then
					local _, _, S09S3 = Err:find("[%S+\\.]+:[0-9]+:%s(.*)")
					
					if S09S3 ~= nil then
						Err = S09S3
					end
				elseif typeof(Err) == "table" then
					Err = StringifyFunction(Err)
				end
				local NewErrorFunction = ErrorFunction.new(Err)
				ErrorFunction.__captureStackTrace(NewErrorFunction, 3)
				local _, EndIndex = string.find(NewErrorFunction.stack, string.match(NewErrorFunction.stack, "[^\n]+"), 1, true)
				NewErrorFunction.stack = string.sub(NewErrorFunction.stack, EndIndex + 1 + 1)
				NewErrorFunction.stack = diffStack(Traceback, NewErrorFunction.stack)
				NewErrorFunction["$$robloxInternalJestError"] = true
				
				return NewErrorFunction
			end)
			
			if not Success then
				v6 = getThrown(Result)
			end
		elseif not v4 then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(v5, nil, if p6 == nil then "" else "expected", config), RECEIVEDCOLORFunction("received") .. " value must be a function", PrintWithTypeFunction("Received", Callback6, PrintReceivedFunction))))
		end
		if p6 == nil then
			return Callback(v5, config, v6)
		elseif typeof(p6) == "table" and typeof(p6.asymmetricMatch) == "function" then
			return Callback1(v5, config, v6, p6)
		elseif typeof(p6) == "string" then
			return Callback2(v5, config, v6, p6)
		elseif GetTypeFunction(p6) == "regexp" then
			return Callback3(v5, config, v6, p6)
		elseif typeof(p6) == "table" and typeof(p6.test) == "function" and typeof(p6.exec) == "function" then
			return Callback3(v5, config, v6, p6)
		elseif typeof(p6) == "table" and not p6.message then
			return Callback4(v5, config, v6, p6)
		elseif typeof(p6) == "table" then
			return Callback5(v5, config, v6, p6)
		else
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction(v5, nil, nil, config), EXPECTEDCOLORFunction("expected") .. " value must be a string or regular expression or class or error", PrintWithTypeFunction("Expected", p6, PrintExpectedFunction))))
		end
	end
}

Callback3 = function(p7, p8, p9, p10)
	-- upvalues: MatcherHintFunction (copy), Callback6 (ref), Callback7 (ref), Callback8 (ref)
	local TestResult = p9 ~= nil and p10:test(p9.message)
	
	if TestResult then
		assert(p9 ~= nil)
		
		local function Message(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy), Callback6 (upval), p10 (copy), p9 (copy), Callback7 (upval), Callback8 (upval)
			local Text = MatcherHintFunction(p7, nil, nil, p8) .. "\n\n" .. Callback6("Expected pattern: never ", p10)
			
			if p9 == nil or not p9.hasMessage or p9.value["$$robloxInternalJestError"] then
				return Text .. Callback7("Received value:         ", p9, "message") .. Callback8(p9)
			else
				Text ..= Callback7("Received message:       ", p9, "message", p10) .. Callback8(p9)
				
				return Text
			end
		end
	else
		local function Message(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy), Callback6 (upval), p10 (copy), p9 (copy), Callback7 (upval), Callback8 (upval)
			local Text = MatcherHintFunction(p7, nil, nil, p8) .. "\n\n" .. Callback6("Expected pattern: ", p10)
			
			if p9 == nil then
				Text ..= "\n" .. "Received function never threw"
				
				return Text
			elseif p9.hasMessage and not p9.value["$$robloxInternalJestError"] then
				Text ..= Callback7("Received message: ", p9, "message") .. Callback8(p9)
				
				return Text
			else
				return Text .. Callback7("Received value:   ", p9, "message") .. Callback8(p9)
			end
		end
	end
	return { message = Message, pass = TestResult }
end

Callback1 = function(p7, p8, p9, p10)
	-- upvalues: MatcherHintFunction (copy), Callback6 (ref), Callback7 (ref), Callback8 (ref)
	local AsymmetricMatchResult = p9 ~= nil and p10:asymmetricMatch(p9.value)
	
	if AsymmetricMatchResult then
		assert(p9 ~= nil)
		
		local function Message(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy), Callback6 (upval), p10 (copy), p9 (copy), Callback7 (upval), Callback8 (upval)
			local Text = MatcherHintFunction(p7, nil, nil, p8) .. "\n\n" .. Callback6("Expected asymmetric matcher: never ", p10) .. "\n"
			
			if p9 == nil or not p9.hasMessage or p9.value["$$robloxInternalJestError"] then
				return Text .. Callback7("Thrown value: ", p9, "message") .. Callback8(p9)
			else
				Text ..= Callback7("Received name:    ", p9, "name") .. Callback7("Received message: ", p9, "message") .. Callback8(p9)
				
				return Text
			end
		end
	else
		local function Message(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy), Callback6 (upval), p10 (copy), p9 (copy), Callback7 (upval), Callback8 (upval)
			local Text = MatcherHintFunction(p7, nil, nil, p8) .. "\n\n" .. Callback6("Expected asymmetric matcher: ", p10) .. "\n"
			
			if p9 == nil then
				Text ..= "Received function never threw"
				
				return Text
			elseif p9.hasMessage and not p9.value["$$robloxInternalJestError"] then
				Text ..= Callback7("Received name:    ", p9, "name") .. Callback7("Received message: ", p9, "message") .. Callback8(p9)
				
				return Text
			else
				return Text .. Callback7("Thrown value: ", p9, "message") .. Callback8(p9)
			end
		end
	end
	return { message = Message, pass = AsymmetricMatchResult }
end

Callback5 = function(p7, p8, p9, p10)
	-- upvalues: MatcherHintFunction (copy), Callback6 (ref), Callback8 (ref), Callback7 (ref), PrintDiffOrStringifyFunction (copy)
	local IsMessageMatch: boolean = p9 ~= nil and p9.message == p10.message
	
	if IsMessageMatch then
		assert(p9 ~= nil)
		
		local function Message(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy), Callback6 (upval), p10 (copy), p9 (copy), Callback8 (upval), Callback7 (upval)
			local Text = MatcherHintFunction(p7, nil, nil, p8) .. "\n\n" .. Callback6("Expected message: never ", p10.message)
			
			if p9 == nil or not p9.hasMessage or p9.value["$$robloxInternalJestError"] then
				return Text .. Callback7("Received value:         ", p9, "message") .. Callback8(p9)
			else
				Text ..= Callback8(p9)
				
				return Text
			end
		end
	else
		local function Message(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy), p9 (copy), Callback6 (upval), p10 (copy), PrintDiffOrStringifyFunction (upval), Callback8 (upval), Callback7 (upval)
			local Text = MatcherHintFunction(p7, nil, nil, p8) .. "\n\n"
			
			if p9 == nil then
				Text ..= Callback6("Expected message: ", p10.message) .. "\n" .. "Received function never threw"
				
				return Text
			elseif p9.hasMessage and not p9.value["$$robloxInternalJestError"] then
				Text ..= PrintDiffOrStringifyFunction(p10.message, p9.message, "Expected message", "Received message", true) .. "\n" .. Callback8(p9)
				
				return Text
			else
				return Text .. Callback6("Expected message: ", p10.message) .. Callback7("Received value:   ", p9, "message") .. Callback8(p9)
			end
		end
	end
	return { message = Message, pass = IsMessageMatch }
end

Callback4 = function(p7, p8, p9, Index)
	-- upvalues: InstanceofFunction (copy), MatcherHintFunction (copy), PrintExpectedConstructorNameNotFunction (copy), PrintReceivedConstructorNameNotFunction (copy), Callback7 (ref), Callback8 (ref), PrintExpectedConstructorNameFunction (copy), PrintReceivedConstructorNameFunction (copy)
	local function _(p10)
		return p10 and (getmetatable(p10) and getmetatable(p10).__index)
	end
	
	local InstanceofResult = p9 ~= nil and (p9.value ~= nil and InstanceofFunction(p9.value, Index))
	
	return {
		message = if InstanceofResult then function(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy), PrintExpectedConstructorNameNotFunction (upval), Index (copy), p9 (copy), PrintReceivedConstructorNameNotFunction (upval), Callback7 (upval), Callback8 (upval)
			local Text = MatcherHintFunction(p7, nil, nil, p8) .. "\n\n" .. PrintExpectedConstructorNameNotFunction("Expected constructor", Index)
			
			if p9 ~= nil then
				local Value = p9.value
				
				if Value and (getmetatable(Value) and getmetatable(Value).__index) and (Index and (getmetatable(Index) and getmetatable(Index).__index) and getmetatable(p9.value).__index ~= Index and not p9.value["$$robloxInternalJestError"]) then
					Text ..= PrintReceivedConstructorNameNotFunction("Received constructor", getmetatable(p9.value), Index)
				end
			end
			local Text1 = Text .. "\n"
			
			if p9 == nil or not p9.hasMessage or p9.value["$$robloxInternalJestError"] then
				return Text1 .. Callback7("Received value: ", p9, "message") .. Callback8(p9)
			else
				Text1 ..= Callback7("Received message: ", p9, "message") .. Callback8(p9)
				
				return Text1
			end
		end else function(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy), PrintExpectedConstructorNameFunction (upval), Index (copy), p9 (copy), PrintReceivedConstructorNameFunction (upval), Callback7 (upval), Callback8 (upval)
			local Text = MatcherHintFunction(p7, nil, nil, p8) .. "\n\n" .. PrintExpectedConstructorNameFunction("Expected constructor", Index)
			
			if p9 == nil then
				Text ..= "\n" .. "Received function never threw"
				
				return Text
			end
			if p9.value ~= nil then
				local Value = p9.value
				
				if Value and (getmetatable(Value) and getmetatable(Value).__index) and not p9.value["$$robloxInternalJestError"] then
					Text ..= PrintReceivedConstructorNameFunction("Received constructor", (getmetatable(p9.value)))
				end
			end
			local Text1 = Text .. "\n"
			
			if p9.hasMessage and not p9.value["$$robloxInternalJestError"] then
				Text1 ..= Callback7("Received message: ", p9, "message") .. Callback8(p9)
				
				return Text1
			else
				return Text1 .. Callback7("Received value: ", p9, "message") .. Callback8(p9)
			end
		end,
		pass = InstanceofResult
	}
end

Callback2 = function(p7, p8, p9, p10)
	-- upvalues: MatcherHintFunction (copy), Callback6 (ref), Callback7 (ref), Callback8 (ref)
	local Pass: boolean = if p9 ~= nil and typeof(p9.message) == "string" and p9.message:find(p10, 1, true) then true else false
	
	if Pass then
		assert(p9 ~= nil)
		
		local function Message(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy), Callback6 (upval), p10 (copy), p9 (copy), Callback7 (upval), Callback8 (upval)
			local Text = MatcherHintFunction(p7, nil, nil, p8) .. "\n\n" .. Callback6("Expected substring: never ", p10)
			
			if p9 == nil or not p9.hasMessage or p9.value["$$robloxInternalJestError"] then
				return Text .. Callback7("Received value:           ", p9, "message") .. Callback8(p9)
			else
				Text ..= Callback7("Received message:         ", p9, "message", p10) .. Callback8(p9)
				
				return Text
			end
		end
	else
		local function Message(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy), Callback6 (upval), p10 (copy), p9 (copy), Callback7 (upval), Callback8 (upval)
			local Text = MatcherHintFunction(p7, nil, nil, p8) .. "\n\n" .. Callback6("Expected substring: ", p10)
			
			if p9 == nil then
				Text ..= "\n" .. "Received function never threw"
				
				return Text
			elseif p9.hasMessage and not p9.value["$$robloxInternalJestError"] then
				Text ..= Callback7("Received message:   ", p9, "message") .. Callback8(p9)
				
				return Text
			else
				return Text .. Callback7("Received value:     ", p9, "message") .. Callback8(p9)
			end
		end
	end
	return { message = Message, pass = Pass }
end

Callback = function(p7, p8, p9)
	-- upvalues: MatcherHintFunction (copy), Callback7 (ref), Callback8 (ref)
	local Pass = p9 ~= nil
	
	if Pass then
		assert(p9 ~= nil)
		
		local function Message(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy), p9 (copy), Callback7 (upval), Callback8 (upval)
			local Text = MatcherHintFunction(p7, nil, "", p8) .. "\n\n"
			
			if p9 == nil or not p9.hasMessage or p9.value["$$robloxInternalJestError"] then
				return Text .. Callback7("Thrown value: ", p9, "message") .. Callback8(p9)
			else
				Text ..= Callback7("Error name:    ", p9, "name") .. Callback7("Error message: ", p9, "message") .. Callback8(p9)
				
				return Text
			end
		end
	else
		local function Message(): string
			-- upvalues: MatcherHintFunction (upval), p7 (copy), p8 (copy)
			return MatcherHintFunction(p7, nil, "", p8) .. "\n\n" .. "Received function never threw"
		end
	end
	return { message = Message, pass = Pass }
end

Callback6 = function(Text, Message): string
	-- upvalues: PrintExpectedFunction (copy)
	return Text .. PrintExpectedFunction(Message) .. "\n"
end

Callback7 = function(Text, p7, p8, p9): string
	-- upvalues: PrintReceivedStringContainExpectedSubstringFunction (copy), GetTypeFunction (copy), PrintReceivedStringContainExpectedResultFunction (copy), PrintReceivedFunction (copy)
	if p7 == nil then
		return ""
	end
	if p8 ~= "message" then
		return if p8 == "name" then if p7.isError then Text .. PrintReceivedFunction(p7.value.name) .. "\n" else "" elseif p8 == "value" then if p7.isError then "" else Text .. PrintReceivedFunction(p7.value) .. "\n" else ""
	end
	local Message: string = p7.message
	
	if typeof(p9) == "string" then
		local StartIndex = Message:find(p9)
		
		if StartIndex then
			return Text .. PrintReceivedStringContainExpectedSubstringFunction(Message, StartIndex, #p9) .. "\n"
		end
	elseif GetTypeFunction(p9) == "regexp" then
		return Text .. PrintReceivedStringContainExpectedResultFunction(Message, p9:exec(Message)) .. "\n"
	end
	return Text .. PrintReceivedFunction(Message) .. "\n"
end

Callback8 = function(p7)
	-- upvalues: FormatStackTraceFunction (copy)
	return if p7 == nil or not p7.isError then "" else FormatStackTraceFunction(p7.value.stack, { testMatch = {} }, { noStackTrace = true })
end

return { createMatcher = createMatcher, matchers = Matchers }