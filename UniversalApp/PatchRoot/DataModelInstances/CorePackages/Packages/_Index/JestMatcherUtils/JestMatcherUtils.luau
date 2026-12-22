local v1 = script
local Parent = v1.Parent
local Error1 = require(Parent.JestTypes).Error
local SymbolModule = require(Parent.Symbol)
local ChalkLuaModule = require(Parent.ChalkLua)
local JestDiffModule = require(Parent.JestDiff)
local DIFFDELETE = JestDiffModule.DIFF_DELETE
local DIFFEQUAL = JestDiffModule.DIFF_EQUAL
local DIFFINSERT = JestDiffModule.DIFF_INSERT
local DiffFunction = JestDiffModule.diff
local DiffStringsRawFunction = JestDiffModule.diffStringsRaw
local DiffStringsUnifiedFunction = JestDiffModule.diffStringsUnified
local JestGetTypeModule = require(Parent.JestGetType)
local GetTypeFunction = JestGetTypeModule.getType
local IsPrimitiveFunction = JestGetTypeModule.isPrimitive
local PrettyFormatModule = require(Parent.PrettyFormat)
local FormatFunction = PrettyFormatModule.format
local ReplaceableModule = require(v1.Replaceable)
local DeepCyclicCopyReplaceableModule = require(v1.deepCyclicCopyReplaceable)
local Plugins = PrettyFormatModule.plugins
local Plugins1 = { Plugins.AsymmetricMatcher, Plugins.RobloxInstance }
local GreenFunction = ChalkLuaModule.green
local RedFunction = ChalkLuaModule.red
local InverseFunction = ChalkLuaModule.inverse
local BoldFunction = ChalkLuaModule.bold
local DimFunction = ChalkLuaModule.dim
local Character = utf8.char(183)
local list = {
	"zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine",
	"ten", "eleven", "twelve", "thirteen"
}
local replaceTrailingSpaces = nil
local getCommonAndChangedSubstrings = nil
local isLineDiffable = nil
local shouldPrintDiff = nil
local Callback2 = nil
local Callback3 = nil
local Callback = nil
local Callback1 = nil

local function stringify(Nil, MaxDepth, MaxWidth)
	-- upvalues: SymbolModule (copy), FormatFunction (copy), Plugins1 (copy), stringify (copy)
	if Nil == SymbolModule.for_("$$nil") then
		Nil = nil
	end
	local MaxDepth1 = if MaxDepth == nil then 10 else MaxDepth
	local MaxWidth1 = if MaxWidth == nil then 10 else MaxWidth
	local v2 = nil
	
	if not pcall(function()
		-- upvalues: v2 (ref), FormatFunction (upval), Nil (ref), MaxDepth1 (copy), MaxWidth1 (copy), Plugins1 (upval)
		v2 = FormatFunction(Nil, {
			min = true,
			maxDepth = MaxDepth1,
			maxWidth = MaxWidth1,
			plugins = Plugins1
		})
	end) then
		v2 = FormatFunction(Nil, {
			callToJSON = false,
			min = true,
			maxDepth = MaxDepth1,
			maxWidth = MaxWidth1,
			plugins = Plugins1
		})
	end
	return if #v2 >= 10000 and MaxDepth1 > 1 then stringify(Nil, math.floor(MaxDepth1 / 2), MaxWidth1) elseif #v2 >= 10000 and MaxWidth1 > 1 then stringify(Nil, MaxDepth1, (math.floor(MaxWidth1 / 2))) else v2
end

local function highlightTrailingWhitespace(Text: string): string
	-- upvalues: InverseFunction (copy)
	return Text:gsub("%s+$", function(p1)
		-- upvalues: InverseFunction (upval)
		return InverseFunction(p1)
	end)
end

replaceTrailingSpaces = function(Text: string): string
	-- upvalues: Character (copy)
	return Text:gsub("%s+$", function(p1): string
		-- upvalues: Character (upval)
		return string.rep(Character, #p1)
	end)
end

local function printReceived(p1)
	-- upvalues: RedFunction (copy), replaceTrailingSpaces (ref), stringify (copy)
	return RedFunction(replaceTrailingSpaces(stringify(p1)))
end

local function printExpected(p1)
	-- upvalues: GreenFunction (copy), replaceTrailingSpaces (ref), stringify (copy)
	return GreenFunction(replaceTrailingSpaces(stringify(p1)))
end

local function printWithType(p1, p2, Callback): string
	-- upvalues: GetTypeFunction (copy)
	local Type = GetTypeFunction(p2)
	
	return (if Type == "nil" then "" else string.format("%s has type:  %s\n", p1, Type)) .. string.format("%s has value: %s", p1, Callback(p2))
end

local function ensureNoExpected(p1, p2, p3)
	-- upvalues: Error1 (copy), Callback (ref), Callback1 (ref), printWithType (copy), printExpected (copy)
	if typeof(p1) ~= "nil" then
		local v2: string = p2
		
		if not p3 then
			v2 = "[.never]" .. v2
		end
		error(Error1.new(Callback(Callback1(v2, nil, "", p3), "this matcher must not have an expected argument", (printWithType("Expected", p1, printExpected)))))
	end
end

local function ensureActualIsNumber(p1, p2, p3)
	-- upvalues: Error1 (copy), Callback (ref), Callback1 (ref), RedFunction (copy), printWithType (copy), printReceived (copy)
	if typeof(p1) ~= "number" then
		local v2: string = p2
		
		if not p3 then
			v2 = "[.never]" .. v2
		end
		error(Error1.new(Callback(Callback1(v2, nil, nil, p3), RedFunction("received") .. " value must be a number", (printWithType("Received", p1, printReceived)))))
	end
end

local function ensureExpectedIsNumber(p1, p2, p3)
	-- upvalues: Error1 (copy), Callback (ref), Callback1 (ref), GreenFunction (copy), printWithType (copy), printExpected (copy)
	if typeof(p1) ~= "number" then
		local v2: string = p2
		
		if not p3 then
			v2 = "[.never]" .. v2
		end
		error(Error1.new(Callback(Callback1(v2, nil, nil, p3), GreenFunction("expected") .. " value must be a number", (printWithType("Expected", p1, printExpected)))))
	end
end

local function ensureNumbers(p1, p2, p3, p4)
	-- upvalues: ensureActualIsNumber (copy), ensureExpectedIsNumber (copy)
	ensureActualIsNumber(p1, p3, p4)
	ensureExpectedIsNumber(p2, p3, p4)
end

local function ensureExpectedIsNonNegativeInteger(p1: number, p2, p3)
	-- upvalues: Error1 (copy), Callback (ref), Callback1 (ref), GreenFunction (copy), printWithType (copy), printExpected (copy)
	if typeof(p1) ~= "number" or p1 < 0 or p1 % 1 ~= 0 then
		local v2: string = p2
		
		if not p3 then
			v2 = "[.never]" .. v2
		end
		error(Error1.new(Callback(Callback1(v2, nil, nil, p3), GreenFunction("expected") .. " value must be a non-negative integer", (printWithType("Expected", p1, printExpected)))))
	end
end

getCommonAndChangedSubstrings = function(List, DIFFDELETE, p1): string
	-- upvalues: DIFFEQUAL (copy), InverseFunction (copy)
	local Text = ""
	
	for _, value in List do
		if value[1] == DIFFEQUAL then
			Text ..= value[2]
		elseif value[1] == DIFFDELETE then
			if p1 then
				Text ..= InverseFunction(value[2])
			else
				Text ..= value[2]
			end
		end
	end
	return Text
end

isLineDiffable = function(Text: string, Text1: string): boolean
	-- upvalues: GetTypeFunction (copy), IsPrimitiveFunction (copy)
	local Type = GetTypeFunction(Text)
	local Type1 = GetTypeFunction(Text1)
	
	return Type == Type1 and (if IsPrimitiveFunction(Text) then typeof(Text) == "string" and typeof(Text1) == "string" and (#Text ~= 0 and (#Text1 ~= 0 and not not (string.find(Text, "\n") or string.find(Text1, "\n")))) else Type ~= "DateTime" and Type ~= "function" and ((Type ~= "table" or typeof(Text.asymmetricMatch) ~= "function") and (Type1 ~= "table" or typeof(Text1.asymmetricMatch) ~= "function")))
end

function printDiffOrStringify(Text: string, Text1: string, AAnnotation, BAnnotation, Expand)
	-- upvalues: DiffStringsUnifiedFunction (copy), ChalkLuaModule (copy), DiffStringsRawFunction (copy), DIFFEQUAL (copy), getCommonAndChangedSubstrings (ref), DIFFDELETE (copy), GreenFunction (copy), replaceTrailingSpaces (ref), stringify (copy), DIFFINSERT (copy), RedFunction (copy), isLineDiffable (ref), Callback2 (ref), DeepCyclicCopyReplaceableModule (copy), DiffFunction (copy)
	if typeof(Text) == "string" and typeof(Text1) == "string" and #Text ~= 0 and #Text1 ~= 0 and #Text <= 20000 and #Text1 <= 20000 and Text ~= Text1 then
		if string.find(Text, "\n") or string.find(Text1, "\n") then
			return DiffStringsUnifiedFunction(Text, Text1, {
				includeChangeCounts = true,
				aAnnotation = AAnnotation,
				bAnnotation = BAnnotation,
				changeLineTrailingSpaceColor = ChalkLuaModule.bgYellow,
				commonLineTrailingSpaceColor = ChalkLuaModule.bgYellow,
				emptyFirstOrLastLinePlaceholder = utf8.char(8629),
				expand = Expand
			})
		end
		local DiffStringsRawResult = DiffStringsRawFunction(Text, Text1, true)
		local Flag = false
		
		for _, value in DiffStringsRawResult do
			if value[1] == DIFFEQUAL then
				Flag = true
				break
			end
		end
		local LabelPrinter = getLabelPrinter(AAnnotation, BAnnotation)
		
		return (LabelPrinter(AAnnotation) .. GreenFunction(replaceTrailingSpaces(stringify((getCommonAndChangedSubstrings(DiffStringsRawResult, DIFFDELETE, Flag)))))) .. "\n" .. (LabelPrinter(BAnnotation) .. RedFunction(replaceTrailingSpaces(stringify((getCommonAndChangedSubstrings(DiffStringsRawResult, DIFFINSERT, Flag))))))
	else
		if isLineDiffable(Text, Text1) then
			local CallbackResult = Callback2(DeepCyclicCopyReplaceableModule(Text), DeepCyclicCopyReplaceableModule(Text1), {}, {})
			local DiffResult: string = DiffFunction(CallbackResult.replacedExpected, CallbackResult.replacedReceived, {
				includeChangeCounts = true,
				aAnnotation = AAnnotation,
				bAnnotation = BAnnotation,
				expand = Expand
			})
			
			if typeof(DiffResult) == "string" and string.find(DiffResult, "%- " .. AAnnotation) and string.find(DiffResult, "%+ " .. BAnnotation) then
				return DiffResult
			end
		end
		local LabelPrinter = getLabelPrinter(AAnnotation, BAnnotation)
		
		return (LabelPrinter(AAnnotation) .. GreenFunction(replaceTrailingSpaces(stringify(Text)))) .. "\n" .. (if stringify(Text) == stringify(Text1) then LabelPrinter(BAnnotation) .. "serializes to the same string" else LabelPrinter(BAnnotation) .. RedFunction(replaceTrailingSpaces(stringify(Text1))))
	end
end

shouldPrintDiff = function(p2, p3): boolean
	return (typeof(p2) ~= "number" or typeof(p3) ~= "number") and (typeof(p2) ~= "boolean" or typeof(p3) ~= "boolean")
end

Callback2 = function(Value, Value1, List, List1)
	-- upvalues: ReplaceableModule (copy), Callback3 (ref), Callback2 (ref)
	if not ReplaceableModule.isReplaceable(Value, Value1) then
		return { replacedExpected = Value, replacedReceived = Value1 }
	elseif table.find(List, Value) or table.find(List1, Value1) then
		return { replacedExpected = Value, replacedReceived = Value1 }
	else
		table.insert(List, Value)
		table.insert(List1, Value1)
		local NewReplaceable = ReplaceableModule.new(Value)
		local NewReplaceable1 = ReplaceableModule.new(Value1)
		NewReplaceable:forEach(function(ReplacedExpected, p2)
			-- upvalues: NewReplaceable1 (copy), Callback3 (upval), NewReplaceable (copy), ReplaceableModule (upval), Callback2 (upval), List (copy), List1 (copy)
			local GetResult = NewReplaceable1:get(p2)
			
			if Callback3(ReplacedExpected) then
				if ReplacedExpected:asymmetricMatch(GetResult) then
					NewReplaceable1:set(p2, ReplacedExpected)
					
					return
				end
			elseif Callback3(GetResult) then
				if GetResult:asymmetricMatch(ReplacedExpected) then
					NewReplaceable:set(p2, GetResult)
					
					return
				end
			elseif ReplaceableModule.isReplaceable(ReplacedExpected, GetResult) then
				local CallbackResult = Callback2(ReplacedExpected, GetResult, List, List1)
				NewReplaceable:set(p2, CallbackResult.replacedExpected)
				NewReplaceable1:set(p2, CallbackResult.replacedReceived)
			end
		end)
		
		return {
			replacedExpected = NewReplaceable.object,
			replacedReceived = NewReplaceable1.object
		}
	end
end

Callback3 = function(GetResult): boolean
	-- upvalues: GetTypeFunction (copy)
	return GetTypeFunction(GetResult) == "table" and typeof(GetResult.asymmetricMatch) == "function"
end

local function diff(p2, p3, p4)
	-- upvalues: shouldPrintDiff (ref), DiffFunction (copy)
	return shouldPrintDiff(p2, p3) and DiffFunction(p2, p3, p4) or nil
end

function pluralize(Text, p2: number): string
	-- upvalues: list (copy)
	return if p2 == 1 then (list[p2 + 1] or p2) .. " " .. Text else (list[p2 + 1] or p2) .. " " .. Text .. "s"
end

function getLabelPrinter(...)
	local Largest = 0
	
	for _, value in { ... } do
		Largest = math.max(#value, Largest)
	end
	return function(p2): string
		-- upvalues: Largest (ref)
		if Largest < #p2 then
			error("Cannot print label for string with length larger than the max allowed of " .. Largest)
		end
		return string.format("%s: %s", p2, string.rep(" ", Largest - #p2))
	end
end

Callback = function(p2, p3, Expected): string
	-- upvalues: BoldFunction (copy)
	return if typeof(Expected) == "string" then string.format("%s\n\n%s: %s%s", p2, BoldFunction("Matcher error"), p3, "\n\n" .. Expected) else string.format("%s\n\n%s: %s%s", p2, BoldFunction("Matcher error"), p3, "")
end

Callback1 = function(Text: string, p2, p3, p4): string
	-- upvalues: GreenFunction (copy), RedFunction (copy), DimFunction (copy)
	local P47 = p2 or "received"
	local P48 = p3 or "expected"
	local P49 = p4 or {}
	local Comment = P49.comment or ""
	local ExpectedColor = P49.expectedColor or GreenFunction
	local IsDirectExpectCall = P49.isDirectExpectCall or false
	local IsNot = P49.isNot or false
	local Promise = P49.promise or ""
	local ReceivedColor = P49.receivedColor or RedFunction
	local SecondArgument = P49.secondArgument or ""
	local SecondArgumentColor = P49.secondArgumentColor or GreenFunction
	local Text1 = ""
	local v2 = "expect"
	
	if not IsDirectExpectCall and P47 ~= "" then
		Text1 ..= DimFunction(v2 .. "(") .. ReceivedColor(P47)
		v2 = ")"
	end
	if Promise ~= "" then
		Text1 ..= DimFunction(v2 .. ".") .. Promise
		v2 = ""
	end
	if IsNot then
		Text1 ..= DimFunction(v2 .. ".") .. "never"
		v2 = ""
	end
	local Text2 = nil
	if string.find(Text, "%.") then
		Text2 = v2 .. Text
	else
		Text1 ..= DimFunction(v2 .. ".") .. Text
		Text2 = ""
	end
	local Text3 = nil
	if P48 == "" then
		Text3 = Text2 .. "()"
	else
		Text1 ..= DimFunction(Text2 .. "(") .. ExpectedColor(P48)
		
		if SecondArgument ~= "" then
			Text1 ..= DimFunction(", ") .. SecondArgumentColor(SecondArgument)
		end
		Text3 = ")"
	end
	if Comment ~= "" then
		Text3 ..= " -- " .. Comment
	end
	if Text3 ~= "" then
		Text1 ..= DimFunction(Text3)
	end
	return Text1
end

return {
	SUGGEST_TO_CONTAIN_EQUAL = "Looks like you wanted to test for object/array equality with the stricter `toContain` matcher. You probably need to use `toContainEqual` instead.",
	EXPECTED_COLOR = GreenFunction,
	RECEIVED_COLOR = RedFunction,
	INVERTED_COLOR = InverseFunction,
	BOLD_WEIGHT = BoldFunction,
	DIM_COLOR = DimFunction,
	stringify = stringify,
	highlightTrailingWhitespace = highlightTrailingWhitespace,
	printReceived = printReceived,
	printExpected = printExpected,
	printWithType = printWithType,
	ensureNoExpected = ensureNoExpected,
	ensureActualIsNumber = ensureActualIsNumber,
	ensureExpectedIsNumber = ensureExpectedIsNumber,
	ensureNumbers = ensureNumbers,
	ensureExpectedIsNonNegativeInteger = ensureExpectedIsNonNegativeInteger,
	printDiffOrStringify = printDiffOrStringify,
	diff = diff,
	pluralize = pluralize,
	getLabelPrinter = getLabelPrinter,
	matcherErrorMessage = Callback,
	matcherHint = Callback1
}