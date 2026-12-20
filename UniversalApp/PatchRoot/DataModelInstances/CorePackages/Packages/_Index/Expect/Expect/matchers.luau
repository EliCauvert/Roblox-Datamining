local Parent = script.Parent
local Parent1 = Parent.Parent
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local ErrorFunction = LuauPolyfillModule.Error
local Number = LuauPolyfillModule.Number
local Object = LuauPolyfillModule.Object
local InstanceofFunction = LuauPolyfillModule.instanceof
local _ = require(Parent1.RegExp)
local JestGetTypeModule = require(Parent1.JestGetType)
local GetTypeFunction = JestGetTypeModule.getType
local IsPrimitiveFunction = JestGetTypeModule.isPrimitive
local JestMatcherUtilsModule = require(Parent1.JestMatcherUtils)
local DIMCOLORFunction = JestMatcherUtilsModule.DIM_COLOR
local EXPECTEDCOLORFunction = JestMatcherUtilsModule.EXPECTED_COLOR
local RECEIVEDCOLORFunction = JestMatcherUtilsModule.RECEIVED_COLOR
local SUGGESTTOCONTAINEQUAL = JestMatcherUtilsModule.SUGGEST_TO_CONTAIN_EQUAL
local EnsureExpectedIsNonNegativeIntegerFunction = JestMatcherUtilsModule.ensureExpectedIsNonNegativeInteger
local EnsureNoExpectedFunction = JestMatcherUtilsModule.ensureNoExpected
local EnsureNumbersFunction = JestMatcherUtilsModule.ensureNumbers
local GetLabelPrinterFunction = JestMatcherUtilsModule.getLabelPrinter
local MatcherErrorMessageFunction = JestMatcherUtilsModule.matcherErrorMessage
local MatcherHintFunction = JestMatcherUtilsModule.matcherHint
local PrintDiffOrStringifyFunction = JestMatcherUtilsModule.printDiffOrStringify
local PrintExpectedFunction = JestMatcherUtilsModule.printExpected
local PrintReceivedFunction = JestMatcherUtilsModule.printReceived
local PrintWithTypeFunction = JestMatcherUtilsModule.printWithType
local StringifyFunction = JestMatcherUtilsModule.stringify
local EqualsFunction = require(Parent.jasmineUtils).equals
local PrintModule = require(Parent.print)
local PrintCloseToFunction = PrintModule.printCloseTo
local PrintExpectedConstructorNameFunction = PrintModule.printExpectedConstructorName
local PrintExpectedConstructorNameNotFunction = PrintModule.printExpectedConstructorNameNot
local PrintReceivedArrayContainExpectedItemFunction = PrintModule.printReceivedArrayContainExpectedItem
local PrintReceivedConstructorNameFunction = PrintModule.printReceivedConstructorName
local PrintReceivedConstructorNameNotFunction = PrintModule.printReceivedConstructorNameNot
local PrintReceivedStringContainExpectedResultFunction = PrintModule.printReceivedStringContainExpectedResult
local PrintReceivedStringContainExpectedSubstringFunction = PrintModule.printReceivedStringContainExpectedSubstring
local _ = require(Parent.types)
local UtilsModule = require(Parent.utils)
local GetObjectSubsetFunction = UtilsModule.getObjectSubset
local GetPathFunction = UtilsModule.getPath
local IterableEquality = UtilsModule.iterableEquality
local PathAsArrayFunction = UtilsModule.pathAsArray
local SubsetEquality = UtilsModule.subsetEquality
local TypeEquality = UtilsModule.typeEquality
local RobloxSharedModule = require(Parent1.RobloxShared)
local InstanceSubsetEquality = RobloxSharedModule.RobloxInstance.instanceSubsetEquality
local GetInstanceSubsetFunction = RobloxSharedModule.RobloxInstance.getInstanceSubset

local function _(p1): boolean
	return not not p1
end

local list = { TypeEquality }

local function toBeNan(p1, p2, p3)
	-- upvalues: EnsureNoExpectedFunction (copy), Number (copy), MatcherHintFunction (copy), PrintReceivedFunction (copy)
	local config = { isNot = p1.isNot, promise = p1.promise }
	EnsureNoExpectedFunction(p3, "toBeNan", config)
	
	return {
		message = function(): string
			-- upvalues: MatcherHintFunction (upval), config (copy), PrintReceivedFunction (upval), p2 (copy)
			return MatcherHintFunction("toBeNan", nil, "", config) .. "\n\n" .. string.format("Received: %s", PrintReceivedFunction(p2))
		end,
		pass = Number.isNaN(p2)
	}
end

local function toBeNil(p1, p2, p3)
	-- upvalues: EnsureNoExpectedFunction (copy), MatcherHintFunction (copy), PrintReceivedFunction (copy)
	local config = { isNot = p1.isNot, promise = p1.promise }
	EnsureNoExpectedFunction(p3, "toBeNil", config)
	
	return {
		message = function(): string
			-- upvalues: MatcherHintFunction (upval), config (copy), PrintReceivedFunction (upval), p2 (copy)
			return MatcherHintFunction("toBeNil", nil, "", config) .. "\n\n" .. string.format("Received: %s", PrintReceivedFunction(p2))
		end,
		pass = p2 == nil
	}
end

return {
	toBe = function(p1, Actual, Expected)
		-- upvalues: Object (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), EqualsFunction (copy), IterableEquality (copy), DIMCOLORFunction (copy), PrintDiffOrStringifyFunction (copy)
		local config = {
			comment = "Object.is equality",
			isNot = p1.isNot,
			promise = p1.promise
		}
		local IsResult = Object.is(Actual, Expected)
		
		return {
			name = "toBe",
			actual = Actual,
			expected = Expected,
			message = if IsResult then function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintExpectedFunction (upval), Expected (copy)
				return MatcherHintFunction("toBe", nil, nil, config) .. "\n\n" .. string.format("Expected: never %s", PrintExpectedFunction(Expected))
			end else function(): string
				-- upvalues: EqualsFunction (upval), Actual (copy), Expected (copy), IterableEquality (upval), MatcherHintFunction (upval), config (copy), DIMCOLORFunction (upval), PrintDiffOrStringifyFunction (upval), p1 (copy)
				local ToEqual = if EqualsFunction(Actual, Expected, { IterableEquality }) then "toEqual" else nil
				local Text = MatcherHintFunction("toBe", nil, nil, config) .. "\n\n"
				
				if ToEqual ~= nil then
					Text ..= DIMCOLORFunction(string.format("If it should pass with deep equality, replace \"%s\" with \"%s\"", "toBe", ToEqual)) .. "\n\n"
				end
				return Text .. PrintDiffOrStringifyFunction(Expected, Actual, "Expected", "Received", not not p1.expand)
			end,
			pass = IsResult
		}
	end,
	toBeCloseTo = function(p1, p2, p3, p4: number)
		-- upvalues: ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), EXPECTEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintExpectedFunction (copy), RECEIVEDCOLORFunction (copy), PrintReceivedFunction (copy), PrintCloseToFunction (copy)
		local SecondArgument: string? = nil
		
		if p4 then
			SecondArgument = "precision"
		else
			p4 = 2
		end
		local IsNot = p1.isNot
		local config = {
			isNot = IsNot,
			promise = p1.promise,
			secondArgument = SecondArgument,
			secondArgumentColor = function(p5)
				return p5
			end
		}
		
		if typeof(p3) ~= "number" then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toBeCloseTo", nil, nil, config), string.format("%s value must be a number", EXPECTEDCOLORFunction("expected")), PrintWithTypeFunction("Expected", p3, PrintExpectedFunction))))
		end
		if typeof(p2) ~= "number" then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toBeCloseTo", nil, nil, config), string.format("%s value must be a number", RECEIVEDCOLORFunction("received")), PrintWithTypeFunction("Received", p2, PrintReceivedFunction))))
		end
		local v1 = 0
		local Magnitude = 0
		local Pass = nil
		
		if p2 == 1e999 and p3 == 1e999 then
			Pass = true
		elseif p2 == -1e999 and p3 == -1e999 then
			Pass = true
		else
			v1 = 10 ^ -p4 / 2
			Magnitude = math.abs(p3 - p2)
			Pass = Magnitude < v1
		end
		return {
			message = if Pass then function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintExpectedFunction (upval), p3 (copy), Magnitude (ref), PrintReceivedFunction (upval), p2 (copy), PrintCloseToFunction (upval), v1 (ref), p4 (ref), IsNot (copy)
				local Text = MatcherHintFunction("toBeCloseTo", nil, nil, config) .. "\n\n" .. string.format("Expected: never %s\n", PrintExpectedFunction(p3))
				
				return if Magnitude == 0 then Text else Text .. string.format("Received:       %s\n", PrintReceivedFunction(p2)) .. "\n" .. PrintCloseToFunction(Magnitude, v1, p4, IsNot)
			end else function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintExpectedFunction (upval), p3 (copy), PrintReceivedFunction (upval), p2 (copy), PrintCloseToFunction (upval), Magnitude (ref), v1 (ref), p4 (ref), IsNot (copy)
				return MatcherHintFunction("toBeCloseTo", nil, nil, config) .. "\n\n" .. string.format("Expected: %s\n", PrintExpectedFunction(p3)) .. string.format("Received: %s\n", PrintReceivedFunction(p2)) .. "\n" .. PrintCloseToFunction(Magnitude, v1, p4, IsNot)
			end,
			pass = Pass
		}
	end,
	toBeDefined = function(p1, p2, p3)
		-- upvalues: EnsureNoExpectedFunction (copy), MatcherHintFunction (copy), PrintReceivedFunction (copy)
		local config = { isNot = p1.isNot, promise = p1.promise }
		EnsureNoExpectedFunction(p3, "toBeDefined", config)
		
		return {
			message = function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintReceivedFunction (upval), p2 (copy)
				return MatcherHintFunction("toBeDefined", nil, "", config) .. "\n\n" .. string.format("Received: %s", PrintReceivedFunction(p2))
			end,
			pass = p2 ~= nil
		}
	end,
	toBeFalsy = function(p1, p2, p3)
		-- upvalues: EnsureNoExpectedFunction (copy), MatcherHintFunction (copy), PrintReceivedFunction (copy)
		local config = { isNot = p1.isNot, promise = p1.promise }
		EnsureNoExpectedFunction(p3, "toBeFalsy", config)
		
		return {
			message = function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintReceivedFunction (upval), p2 (copy)
				return MatcherHintFunction("toBeFalsy", nil, "", config) .. "\n\n" .. string.format("Received: %s", PrintReceivedFunction(p2))
			end,
			pass = not p2
		}
	end,
	toBeGreaterThan = function(p1, p2, p3)
		-- upvalues: EnsureNumbersFunction (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
		local IsNot = p1.isNot
		local config = { isNot = IsNot, promise = p1.promise }
		EnsureNumbersFunction(p2, p3, "toBeGreaterThan", config)
		
		return {
			message = function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), IsNot (copy), PrintExpectedFunction (upval), p3 (copy), PrintReceivedFunction (upval), p2 (copy)
				return MatcherHintFunction("toBeGreaterThan", nil, nil, config) .. "\n\n" .. string.format("Expected:%s > %s\n", if IsNot then " never" else "", PrintExpectedFunction(p3)) .. string.format("Received:%s   %s", if IsNot then "      " else "", PrintReceivedFunction(p2))
			end,
			pass = p3 < p2
		}
	end,
	toBeGreaterThanOrEqual = function(p1, p2, p3)
		-- upvalues: EnsureNumbersFunction (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
		local IsNot = p1.isNot
		local config = { isNot = IsNot, promise = p1.promise }
		EnsureNumbersFunction(p2, p3, "toBeGreaterThanOrEqual", config)
		
		return {
			message = function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), IsNot (copy), PrintExpectedFunction (upval), p3 (copy), PrintReceivedFunction (upval), p2 (copy)
				return MatcherHintFunction("toBeGreaterThanOrEqual", nil, nil, config) .. "\n\n" .. string.format("Expected:%s >= %s\n", if IsNot then " never" else "", PrintExpectedFunction(p3)) .. string.format("Received:%s    %s", if IsNot then "      " else "", PrintReceivedFunction(p2))
			end,
			pass = p3 <= p2
		}
	end,
	toBeInstanceOf = function(p1, p2, Index)
		-- upvalues: ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), EXPECTEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintExpectedFunction (copy), InstanceofFunction (copy), PrintExpectedConstructorNameNotFunction (copy), PrintReceivedConstructorNameNotFunction (copy), PrintExpectedConstructorNameFunction (copy), IsPrimitiveFunction (copy), PrintReceivedFunction (copy), PrintReceivedConstructorNameFunction (copy)
		local config = { isNot = p1.isNot, promise = p1.promise }
		
		if typeof(Index) ~= "table" then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toBeInstanceOf", nil, nil, config), string.format("%s value must be a prototype class", EXPECTEDCOLORFunction("expected")), PrintWithTypeFunction("Expected", Index, PrintExpectedFunction))))
		end
		local InstanceofResult = InstanceofFunction(p2, Index)
		local Index1 = if typeof((getmetatable(p2))) == "table" and typeof(getmetatable(p2).__index) == "table" then getmetatable(p2).__index else nil
		
		return {
			message = if InstanceofResult then function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintExpectedConstructorNameNotFunction (upval), Index (copy), Index1 (ref), PrintReceivedConstructorNameNotFunction (upval)
				local Text = MatcherHintFunction("toBeInstanceOf", nil, nil, config) .. "\n\n" .. PrintExpectedConstructorNameNotFunction("Expected constructor", Index)
				
				if Index1 and Index1 ~= Index then
					Text ..= PrintReceivedConstructorNameNotFunction("Received constructor", Index1, Index)
				end
				return Text
			end else function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintExpectedConstructorNameFunction (upval), Index (copy), IsPrimitiveFunction (upval), p2 (copy), Index1 (ref), PrintReceivedFunction (upval), PrintReceivedConstructorNameFunction (upval)
				local Text = MatcherHintFunction("toBeInstanceOf", nil, nil, config) .. "\n\n" .. PrintExpectedConstructorNameFunction("Expected constructor", Index)
				
				if IsPrimitiveFunction(p2) or Index1 == nil then
					Text ..= string.format("\nReceived value has no prototype\nReceived value: %s", PrintReceivedFunction(p2))
					
					return Text
				else
					return Text .. PrintReceivedConstructorNameFunction("Received constructor", Index1)
				end
			end,
			pass = InstanceofResult
		}
	end,
	toBeLessThan = function(p1, p2, p3)
		-- upvalues: EnsureNumbersFunction (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
		local IsNot = p1.isNot
		local config = { isNot = IsNot, promise = p1.promise }
		EnsureNumbersFunction(p2, p3, "toBeLessThan", config)
		
		return {
			message = function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), IsNot (copy), PrintExpectedFunction (upval), p3 (copy), PrintReceivedFunction (upval), p2 (copy)
				return MatcherHintFunction("toBeLessThan", nil, nil, config) .. "\n\n" .. string.format("Expected:%s < %s\n", if IsNot then " never" else "", PrintExpectedFunction(p3)) .. string.format("Received:%s   %s", if IsNot then "      " else "", PrintReceivedFunction(p2))
			end,
			pass = p2 < p3
		}
	end,
	toBeLessThanOrEqual = function(p1, p2, p3)
		-- upvalues: EnsureNumbersFunction (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), PrintReceivedFunction (copy)
		local IsNot = p1.isNot
		local config = { isNot = IsNot, promise = p1.promise }
		EnsureNumbersFunction(p2, p3, "toBeLessThanOrEqual", config)
		
		return {
			message = function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), IsNot (copy), PrintExpectedFunction (upval), p3 (copy), PrintReceivedFunction (upval), p2 (copy)
				return MatcherHintFunction("toBeLessThanOrEqual", nil, nil, config) .. "\n\n" .. string.format("Expected:%s <= %s\n", if IsNot then " never" else "", PrintExpectedFunction(p3)) .. string.format("Received:%s    %s", if IsNot then "      " else "", PrintReceivedFunction(p2))
			end,
			pass = p2 <= p3
		}
	end,
	toBeNan = toBeNan,
	toBeNaN = toBeNan,
	toBeNil = toBeNil,
	toBeNull = toBeNil,
	toBeTruthy = function(p1, p2, p3)
		-- upvalues: EnsureNoExpectedFunction (copy), MatcherHintFunction (copy), PrintReceivedFunction (copy)
		local config = { isNot = p1.isNot, promise = p1.promise }
		EnsureNoExpectedFunction(p3, "toBeTruthy", config)
		
		return {
			message = function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintReceivedFunction (upval), p2 (copy)
				return MatcherHintFunction("toBeTruthy", nil, "", config) .. "\n\n" .. string.format("Received: %s", PrintReceivedFunction(p2))
			end,
			pass = not not p2
		}
	end,
	toBeUndefined = function(p1, p2, p3)
		-- upvalues: EnsureNoExpectedFunction (copy), MatcherHintFunction (copy), PrintReceivedFunction (copy)
		local config = { isNot = p1.isNot, promise = p1.promise }
		EnsureNoExpectedFunction(p3, "toBeUndefined", config)
		
		return {
			message = function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintReceivedFunction (upval), p2 (copy)
				return MatcherHintFunction("toBeUndefined", nil, "", config) .. "\n\n" .. string.format("Received: %s", PrintReceivedFunction(p2))
			end,
			pass = p2 == nil
		}
	end,
	toContain = function(p1, p2: string, Value)
		-- upvalues: ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy), EXPECTEDCOLORFunction (copy), PrintExpectedFunction (copy), GetLabelPrinterFunction (copy), PrintReceivedStringContainExpectedSubstringFunction (copy), Array (copy), GetTypeFunction (copy), PrintReceivedArrayContainExpectedItemFunction (copy), EqualsFunction (copy), IterableEquality (copy), SUGGESTTOCONTAINEQUAL (copy)
		local IsNot = p1.isNot
		local config = {
			comment = "string.find or table.find",
			isNot = IsNot,
			promise = p1.promise
		}
		
		if p2 == nil then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toContain", nil, nil, config), string.format("%s value must not be nil", RECEIVEDCOLORFunction("received")), PrintWithTypeFunction("Received", p2, PrintReceivedFunction))))
		end
		if typeof(p2) ~= "string" then
			local FoundIndex: number? = table.find(Array.from(p2), Value)
			
			return {
				message = function(): string
					-- upvalues: GetTypeFunction (upval), p2 (copy), GetLabelPrinterFunction (upval), MatcherHintFunction (upval), config (copy), IsNot (copy), PrintExpectedFunction (upval), Value (copy), Array (upval), PrintReceivedArrayContainExpectedItemFunction (upval), FoundIndex (copy), PrintReceivedFunction (upval), EqualsFunction (upval), IterableEquality (upval), SUGGESTTOCONTAINEQUAL (upval)
					local Formatted = string.format("Received %s", GetTypeFunction(p2))
					local ExpectedValue = GetLabelPrinterFunction("Expected value", Formatted)
					local Text = MatcherHintFunction("toContain", nil, nil, config) .. "\n\n" .. string.format("%s%s%s\n", ExpectedValue("Expected value"), if IsNot then "never " else "", PrintExpectedFunction(Value)) .. string.format("%s%s", ExpectedValue(Formatted), if IsNot then "      " else "")
					local Text1: string = if IsNot and Array.isArray(p2) then Text .. PrintReceivedArrayContainExpectedItemFunction(p2, FoundIndex) else Text .. PrintReceivedFunction(p2)
					
					if not IsNot and Array.findIndex(p2, function(p3)
						-- upvalues: EqualsFunction (upval), Value (upval), IterableEquality (upval)
						return EqualsFunction(p3, Value, { IterableEquality })
					end) ~= -1 then
						Text1 ..= string.format("\n\n%s", SUGGESTTOCONTAINEQUAL)
					end
					return Text1
				end,
				pass = FoundIndex ~= nil
			}
		end
		local Message: string = ("%s value must be a string if %s value is a string"):format(EXPECTEDCOLORFunction("expected"), RECEIVEDCOLORFunction("received"))
		
		if typeof(Value) ~= "string" then
			error(ErrorFunction.new(MatcherErrorMessageFunction(MatcherHintFunction("toContain", p2, tostring(Value), config), Message, tostring(PrintWithTypeFunction("Expected", Value, PrintExpectedFunction)) .. "\n" .. tostring(PrintWithTypeFunction("Received", p2, PrintReceivedFunction)))))
		end
		local StartIndex = p2:find(tostring(Value), 1, true)
		
		return {
			message = function(): string
				-- upvalues: Value (copy), GetLabelPrinterFunction (upval), MatcherHintFunction (upval), config (copy), IsNot (copy), PrintExpectedFunction (upval), PrintReceivedStringContainExpectedSubstringFunction (upval), p2 (copy), StartIndex (copy), PrintReceivedFunction (upval)
				local Formatted = string.format("Expected %s", if typeof(Value) == "string" then "substring" else "value")
				local ReceivedString = GetLabelPrinterFunction(Formatted, "Received string")
				
				return MatcherHintFunction("toContain", nil, nil, config) .. "\n\n" .. string.format("%s%s%s\n", ReceivedString(Formatted), if IsNot then "never " else "", PrintExpectedFunction(Value)) .. string.format("%s%s%s", ReceivedString("Received string"), if IsNot then "      " else "", IsNot and PrintReceivedStringContainExpectedSubstringFunction(p2, StartIndex, #tostring(Value)) or PrintReceivedFunction(p2))
			end,
			pass = StartIndex ~= nil
		}
	end,
	toContainEqual = function(p1, p2, p3)
		-- upvalues: ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy), Array (copy), EqualsFunction (copy), IterableEquality (copy), GetTypeFunction (copy), GetLabelPrinterFunction (copy), PrintExpectedFunction (copy), PrintReceivedArrayContainExpectedItemFunction (copy)
		local IsNot = p1.isNot
		local config = {
			comment = "deep equality",
			isNot = IsNot,
			promise = p1.promise
		}
		
		if p2 == nil then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toContainEqual", nil, nil, config), string.format("%s value must not be nil", RECEIVEDCOLORFunction("received")), PrintWithTypeFunction("Received", p2, PrintReceivedFunction))))
		end
		local Index = Array.findIndex(Array.from(p2), function(p4)
			-- upvalues: EqualsFunction (upval), p3 (copy), IterableEquality (upval)
			return EqualsFunction(p4, p3, { IterableEquality })
		end)
		
		return {
			message = function(): string
				-- upvalues: GetTypeFunction (upval), p2 (copy), GetLabelPrinterFunction (upval), MatcherHintFunction (upval), config (copy), IsNot (copy), PrintExpectedFunction (upval), p3 (copy), Array (upval), PrintReceivedArrayContainExpectedItemFunction (upval), Index (copy), PrintReceivedFunction (upval)
				local Formatted = string.format("Received %s", GetTypeFunction(p2))
				local ExpectedValue = GetLabelPrinterFunction("Expected value", Formatted)
				local Text = MatcherHintFunction("toContainEqual", nil, nil, config) .. "\n\n" .. string.format("%s%s%s\n", ExpectedValue("Expected value"), if IsNot then "never " else "", PrintExpectedFunction(p3)) .. string.format("%s%s", ExpectedValue(Formatted), if IsNot then "      " else "")
				
				if IsNot and Array.isArray(p2) then
					Text ..= PrintReceivedArrayContainExpectedItemFunction(p2, Index)
					
					return Text
				else
					return Text .. PrintReceivedFunction(p2)
				end
			end,
			pass = Index ~= -1
		}
	end,
	toEqual = function(p1, Actual, Expected)
		-- upvalues: EqualsFunction (copy), IterableEquality (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), StringifyFunction (copy), PrintReceivedFunction (copy), PrintDiffOrStringifyFunction (copy)
		local config = {
			comment = "deep equality",
			isNot = p1.isNot,
			promise = p1.promise
		}
		local EqualsResult = EqualsFunction(Actual, Expected, { IterableEquality })
		
		return {
			name = "toEqual",
			actual = Actual,
			expected = Expected,
			message = if EqualsResult then function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintExpectedFunction (upval), Expected (copy), StringifyFunction (upval), Actual (copy), PrintReceivedFunction (upval)
				local Text = MatcherHintFunction("toEqual", nil, nil, config) .. "\n\n" .. string.format("Expected: never %s\n", PrintExpectedFunction(Expected))
				
				if StringifyFunction(Expected) ~= StringifyFunction(Actual) then
					Text ..= string.format("Received:       %s", PrintReceivedFunction(Actual))
				end
				return Text
			end else function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintDiffOrStringifyFunction (upval), Expected (copy), Actual (copy), p1 (copy)
				return MatcherHintFunction("toEqual", nil, nil, config) .. "\n\n" .. PrintDiffOrStringifyFunction(Expected, Actual, "Expected", "Received", not not p1.expand)
			end,
			pass = EqualsResult
		}
	end,
	toHaveLength = function(p1, p2, Count)
		-- upvalues: Array (copy), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy), EnsureExpectedIsNonNegativeIntegerFunction (copy), GetTypeFunction (copy), GetLabelPrinterFunction (copy), PrintExpectedFunction (copy)
		local IsNot = p1.isNot
		local config = { isNot = IsNot, promise = p1.promise }
		local IsNumber: boolean = typeof(p2) == "table" and typeof(p2.length) == "number"
		
		if not Array.isArray(p2) and typeof(p2) ~= "string" and not IsNumber then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toHaveLength", nil, nil, config), string.format("%s value must have a length property whose value must be a number", RECEIVEDCOLORFunction("received")), PrintWithTypeFunction("Received", p2, PrintReceivedFunction))))
		end
		EnsureExpectedIsNonNegativeIntegerFunction(Count, "toHaveLength", config)
		local Length = nil
		local IsLengthMatch = nil
		
		if p2.length == nil then
			Length = #p2
			IsLengthMatch = Length == Count
		else
			Length = p2.length
			IsLengthMatch = Length == Count
		end
		return {
			message = function(): string
				-- upvalues: GetTypeFunction (upval), p2 (copy), GetLabelPrinterFunction (upval), MatcherHintFunction (upval), config (copy), IsNot (copy), PrintExpectedFunction (upval), Count (copy), PrintReceivedFunction (upval), Length (ref)
				local Formatted = string.format("Received %s", GetTypeFunction(p2))
				local ExpectedLength = GetLabelPrinterFunction("Expected length", "Received length", Formatted)
				local Text = MatcherHintFunction("toHaveLength", nil, nil, config) .. "\n\n" .. string.format("%s%s%s\n", ExpectedLength("Expected length"), if IsNot then "never " else "", PrintExpectedFunction(Count))
				
				if not IsNot then
					Text ..= string.format("%s%s\n", ExpectedLength("Received length"), PrintReceivedFunction(Length))
				end
				return Text .. string.format("%s%s%s", ExpectedLength(Formatted), if IsNot then "      " else "", PrintReceivedFunction(p2))
			end,
			pass = IsLengthMatch
		}
	end,
	toHaveProperty = function(p1, p2, p3, p4)
		-- upvalues: ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy), GetTypeFunction (copy), EXPECTEDCOLORFunction (copy), PrintExpectedFunction (copy), PathAsArrayFunction (copy), GetPathFunction (copy), EqualsFunction (copy), IterableEquality (copy), StringifyFunction (copy), PrintDiffOrStringifyFunction (copy)
		local v1 = p4 ~= nil
		local config = {
			isNot = p1.isNot,
			promise = p1.promise,
			secondArgument = if v1 then "value" else ""
		}
		
		if p2 == nil then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toHaveProperty", nil, "path", config), string.format("%s value must not be nil", RECEIVEDCOLORFunction("received")), PrintWithTypeFunction("Received", p2, PrintReceivedFunction))))
		end
		local Type = GetTypeFunction(p3)
		
		if Type ~= "string" and Type ~= "table" then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toHaveProperty", nil, "path", config), string.format("%s path must be a string or array", EXPECTEDCOLORFunction("expected")), PrintWithTypeFunction("Expected", p3, PrintExpectedFunction))))
		end
		local Count: number = if typeof(p3) == "string" then #PathAsArrayFunction(p3) else #p3
		
		if Type == "table" and Count == 0 then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toHaveProperty", nil, "path", config), string.format("%s path must not be an empty array", EXPECTEDCOLORFunction("expected")), PrintWithTypeFunction("Expected", p3, PrintExpectedFunction))))
		end
		local Path = GetPathFunction(p2, p3)
		local LastTraversedObject = Path.lastTraversedObject
		local HasEndProp = Path.hasEndProp
		local TraversedPath = Path.traversedPath
		local IsCountMatch = #TraversedPath == Count
		local Value = nil
		Value = if IsCountMatch then Path.value else LastTraversedObject
		local EqualsResult = if v1 then EqualsFunction(Path.value, p4, { IterableEquality }) else not not HasEndProp
		
		return {
			message = if EqualsResult then function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), v1 (copy), PrintExpectedFunction (upval), p3 (copy), p4 (copy), StringifyFunction (upval), Value (ref), PrintReceivedFunction (upval)
				local Text = MatcherHintFunction("toHaveProperty", nil, "path", config) .. "\n\n"
				
				if v1 then
					Text ..= string.format("Expected path: %s\n\n", PrintExpectedFunction(p3)) .. string.format("Expected value: never %s", PrintExpectedFunction(p4))
					
					return if StringifyFunction(p4) == StringifyFunction(Value) then Text else Text .. string.format("\nReceived value:       %s", PrintReceivedFunction(Value))
				else
					return Text .. string.format("Expected path: never %s\n\n", PrintExpectedFunction(p3)) .. string.format("Received value: %s", PrintReceivedFunction(Value))
				end
			end else function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintExpectedFunction (upval), p3 (copy), IsCountMatch (copy), PrintDiffOrStringifyFunction (upval), p4 (copy), Value (ref), p1 (copy), Type (copy), TraversedPath (copy), PrintReceivedFunction (upval), v1 (copy)
				local Text = MatcherHintFunction("toHaveProperty", nil, "path", config) .. "\n\n" .. string.format("Expected path: %s\n", PrintExpectedFunction(p3))
				
				if IsCountMatch then
					return Text .. "\n" .. PrintDiffOrStringifyFunction(p4, Value, "Expected value", "Received value", not not p1.expand)
				end
				local Text1 = Text .. "Received path: "
				local Text2: string = if Type == "table" or #TraversedPath == 0 then Text1 .. string.format("%s\n\n", PrintReceivedFunction(TraversedPath)) else Text1 .. string.format("%s\n\n", PrintReceivedFunction(table.concat(TraversedPath, ".")))
				
				if v1 then
					Text2 ..= string.format("Expected value: %s\n", PrintExpectedFunction(p4))
				end
				return Text2 .. string.format("Received value: %s", PrintReceivedFunction(Value))
			end,
			pass = EqualsResult
		}
	end,
	toMatch = function(p1, p2: string, Text: string)
		-- upvalues: ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy), GetTypeFunction (copy), EXPECTEDCOLORFunction (copy), PrintExpectedFunction (copy), PrintReceivedStringContainExpectedSubstringFunction (copy), PrintReceivedStringContainExpectedResultFunction (copy), GetLabelPrinterFunction (copy)
		local config = { isNot = p1.isNot, promise = p1.promise }
		
		if typeof(p2) ~= "string" then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toMatch", nil, nil, config), string.format("%s value must be a string", RECEIVEDCOLORFunction("received")), PrintWithTypeFunction("Received", p2, PrintReceivedFunction))))
		end
		if typeof(Text) ~= "string" and GetTypeFunction(Text) ~= "regexp" then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toMatch", nil, nil, config), string.format("%s value must be a string or regular expression", EXPECTEDCOLORFunction("expected")), PrintWithTypeFunction("Expected", Text, PrintExpectedFunction))))
		end
		local HasStartIndex = nil
		if typeof(Text) == "string" then
			Text = string.gsub(Text, "\27%[", "\27%%[")
			HasStartIndex = p2:find(Text) ~= nil
		else
			HasStartIndex = Text:test(p2)
		end
		return {
			message = if HasStartIndex then function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintExpectedFunction (upval), Text (ref), PrintReceivedStringContainExpectedSubstringFunction (upval), p2 (copy), PrintReceivedStringContainExpectedResultFunction (upval)
				local Text1 = MatcherHintFunction("toMatch", nil, nil, config) .. "\n\n" .. string.format("Expected pattern: never %s\n", PrintExpectedFunction(Text))
				
				if typeof(Text) == "string" then
					Text1 ..= string.format("Received string:        %s", PrintReceivedStringContainExpectedSubstringFunction(p2, p2:find(Text), #Text))
					
					return Text1
				else
					return Text1 .. string.format("Received string:        %s", PrintReceivedStringContainExpectedResultFunction(p2, Text:exec(p2)))
				end
			end else function(): string
				-- upvalues: GetLabelPrinterFunction (upval), MatcherHintFunction (upval), config (copy), PrintExpectedFunction (upval), Text (ref), PrintReceivedFunction (upval), p2 (copy)
				local ExpectedPattern = GetLabelPrinterFunction("Expected pattern", "Received string")
				
				return MatcherHintFunction("toMatch", nil, nil, config) .. "\n\n" .. string.format("%s%s\n", ExpectedPattern("Expected pattern"), PrintExpectedFunction(Text)) .. string.format("%s%s", ExpectedPattern("Received string"), PrintReceivedFunction(p2))
			end,
			pass = HasStartIndex
		}
	end,
	toMatchObject = function(p1, p2, p3)
		-- upvalues: ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy), EXPECTEDCOLORFunction (copy), PrintExpectedFunction (copy), EqualsFunction (copy), IterableEquality (copy), SubsetEquality (copy), StringifyFunction (copy), PrintDiffOrStringifyFunction (copy), GetObjectSubsetFunction (copy)
		local config = { isNot = p1.isNot, promise = p1.promise }
		
		if typeof(p2) ~= "table" or p2 == nil then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toMatchObject", nil, nil, config), string.format("%s value must be a non-nil object", RECEIVEDCOLORFunction("received")), PrintWithTypeFunction("Received", p2, PrintReceivedFunction))))
		end
		if typeof(p3) ~= "table" or p3 == nil then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toMatchObject", nil, nil, config), string.format("%s value must be a non-nil object", EXPECTEDCOLORFunction("expected")), PrintWithTypeFunction("Expected", p3, PrintExpectedFunction))))
		end
		local EqualsResult = EqualsFunction(p2, p3, { IterableEquality, SubsetEquality })
		
		return {
			message = if EqualsResult then function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintExpectedFunction (upval), p3 (copy), StringifyFunction (upval), p2 (copy), PrintReceivedFunction (upval)
				local Text = MatcherHintFunction("toMatchObject", nil, nil, config) .. "\n\n" .. string.format("Expected: never %s", PrintExpectedFunction(p3))
				
				return if StringifyFunction(p3) == StringifyFunction(p2) then Text else Text .. string.format("\nReceived:       %s", PrintReceivedFunction(p2))
			end else function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintDiffOrStringifyFunction (upval), p3 (copy), GetObjectSubsetFunction (upval), p2 (copy), p1 (copy)
				return MatcherHintFunction("toMatchObject", nil, nil, config) .. "\n\n" .. PrintDiffOrStringifyFunction(p3, GetObjectSubsetFunction(p2, p3), "Expected", "Received", not not p1.expand)
			end,
			pass = EqualsResult
		}
	end,
	toStrictEqual = function(p1, Actual, Expected)
		-- upvalues: EqualsFunction (copy), list (copy), MatcherHintFunction (copy), PrintExpectedFunction (copy), StringifyFunction (copy), PrintReceivedFunction (copy), PrintDiffOrStringifyFunction (copy)
		local config = {
			comment = "deep equality",
			isNot = p1.isNot,
			promise = p1.promise
		}
		local EqualsResult = EqualsFunction(Actual, Expected, list, true)
		
		return {
			name = "toStrictEqual",
			actual = Actual,
			expected = Expected,
			message = if EqualsResult then function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintExpectedFunction (upval), Expected (copy), StringifyFunction (upval), Actual (copy), PrintReceivedFunction (upval)
				local Text = MatcherHintFunction("toStrictEqual", nil, nil, config) .. "\n\n" .. string.format("Expected: not %s\n", PrintExpectedFunction(Expected))
				
				if StringifyFunction(Expected) ~= StringifyFunction(Actual) then
					Text ..= string.format("Received:     %s", PrintReceivedFunction(Actual))
				end
				return Text
			end else function(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintDiffOrStringifyFunction (upval), Expected (copy), Actual (copy), p1 (copy)
				return MatcherHintFunction("toStrictEqual", nil, nil, config) .. "\n\n" .. PrintDiffOrStringifyFunction(Expected, Actual, "Expected", "Received", not not p1.expand)
			end,
			pass = EqualsResult
		}
	end,
	toMatchInstance = function(p1, p2, p3)
		-- upvalues: GetTypeFunction (copy), ErrorFunction (copy), MatcherErrorMessageFunction (copy), MatcherHintFunction (copy), RECEIVEDCOLORFunction (copy), PrintWithTypeFunction (copy), PrintReceivedFunction (copy), EXPECTEDCOLORFunction (copy), PrintExpectedFunction (copy), EqualsFunction (copy), InstanceSubsetEquality (copy), StringifyFunction (copy), GetInstanceSubsetFunction (copy), PrintDiffOrStringifyFunction (copy)
		local config = { isNot = p1.isNot, promise = p1.promise }
		
		if GetTypeFunction(p2) ~= "Instance" or p2 == nil then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toMatchInstance", nil, nil, config), string.format("%s value must be a Roblox Instance", RECEIVEDCOLORFunction("received")), PrintWithTypeFunction("Received", p2, PrintReceivedFunction))))
		end
		if typeof(p3) ~= "table" or p3 == nil then
			error(ErrorFunction(MatcherErrorMessageFunction(MatcherHintFunction("toMatchInstance", nil, nil, config), string.format("%s value must be a table", EXPECTEDCOLORFunction("expected")), PrintWithTypeFunction("Expected", p3, PrintExpectedFunction))))
		end
		local EqualsResult = EqualsFunction(p2, p3, { InstanceSubsetEquality })
		
		if EqualsResult then
			local function Message(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintExpectedFunction (upval), p3 (copy), StringifyFunction (upval), p2 (copy), PrintReceivedFunction (upval)
				local Text = MatcherHintFunction("toMatchInstance", nil, nil, config) .. "\n\n" .. string.format("Expected: never %s", PrintExpectedFunction(p3))
				
				return if StringifyFunction(p3) == StringifyFunction(p2) then Text else Text .. string.format("\nReceived:       %s", PrintReceivedFunction(p2))
			end
		else
			local InstanceSubset, InstanceSubset2 = GetInstanceSubsetFunction(p2, p3)
			
			local function Message(): string
				-- upvalues: MatcherHintFunction (upval), config (copy), PrintDiffOrStringifyFunction (upval), InstanceSubset2 (copy), InstanceSubset (copy), p1 (copy)
				return MatcherHintFunction("toMatchInstance", nil, nil, config) .. "\n\n" .. PrintDiffOrStringifyFunction(InstanceSubset2, InstanceSubset, "Expected", "Received", not not p1.expand)
			end
		end
		return { message = Message, pass = EqualsResult }
	end
}