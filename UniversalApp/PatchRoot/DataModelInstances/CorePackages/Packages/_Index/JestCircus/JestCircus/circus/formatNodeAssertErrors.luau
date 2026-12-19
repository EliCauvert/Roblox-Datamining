local Parent = script.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local InstanceofFunction = LuauPolyfillModule.instanceof
local RobloxSharedModule = require(Parent.RobloxShared)
local EscapePatternCharactersFunction = RobloxSharedModule.escapePatternCharacters
local NormalizePromiseErrorFunction = RobloxSharedModule.normalizePromiseError
local Error = LuauPolyfillModule.Error
local AssertionError = LuauPolyfillModule.AssertionError
local ChalkLuaModule = require(Parent.ChalkLua)
local _ = require(Parent.JestTypes)
local JestMatcherUtilsModule = require(Parent.JestMatcherUtils)
local DiffFunction = JestMatcherUtilsModule.diff
local PrintExpectedFunction = JestMatcherUtilsModule.printExpected
local PrintReceivedFunction = JestMatcherUtilsModule.printReceived
local FormatFunction = require(Parent.PrettyFormat).format
local getOperatorName = nil
local operatorMessage = nil
local assertThrowingMatcherHint = nil
local assertMatcherHint = nil
local Callback1 = nil
local Callback = nil
local Callback2 = nil
local config = {
	["!="] = "notEqual",
	["!=="] = "notStrictEqual",
	["=="] = "equal",
	["==="] = "strictEqual"
}
local config1 = {
	deepEqual = "to deeply equal",
	deepStrictEqual = "to deeply and strictly equal",
	equal = "to be equal",
	notDeepEqual = "not to deeply equal",
	notDeepStrictEqual = "not to deeply and strictly equal",
	notEqual = "to not be equal",
	notStrictEqual = "not be strictly equal",
	strictEqual = "to strictly be equal"
}

local function formatNodeAssertErrors(_, p1, p2)
	-- upvalues: Array (copy), NormalizePromiseErrorFunction (copy), Boolean (copy), FormatFunction (copy), Error (copy), Callback (ref), Callback1 (ref)
	if p1.name == "test_done" then
		p1.test.errors = Array.map(p1.test.errors, function(p3)
			-- upvalues: Array (upval), NormalizePromiseErrorFunction (upval), Boolean (upval), FormatFunction (upval), Error (upval), Callback (upval), Callback1 (upval), p2 (copy)
			local v1 = nil
			if Array.isArray(p3) then
				local Unpacked, Unpacked2 = table.unpack(p3, 1, 2)
				
				if Unpacked == nil then
					v1 = Unpacked2
				elseif Unpacked.kind == "ExecutionError" then
					v1 = NormalizePromiseErrorFunction(Unpacked)
				elseif Boolean.toJSBoolean(Unpacked.stack) then
					v1 = Unpacked
				else
					v1 = Unpacked2
					v1.message = if Boolean.toJSBoolean(Unpacked.message) then Unpacked.message else ("thrown: %s"):format(FormatFunction(Unpacked, { maxDepth = 3 }))
					Error.__recalculateStacktrace(v1)
				end
			else
				v1 = p3
			end
			return if Callback(v1) then { message = Callback1(v1, { expand = p2.expand }) } else p3
		end)
	end
end

getOperatorName = function(Operator, Stack)
	-- upvalues: Boolean (copy), config (copy)
	return if typeof(Operator) == "string" then if Boolean.toJSBoolean(config[Operator]) then config[Operator] else Operator elseif Stack:match("%.doesNotThrow") == nil then if Stack:match("%.throws") == nil then if Stack:match("%.fail") == nil then "" else "fail" else "throws" else "doesNotThrow"
end

operatorMessage = function(Operator): string
	-- upvalues: getOperatorName (ref), config1 (copy), Boolean (copy)
	local OperatorName = getOperatorName(Operator, "")
	local Entry = config1[OperatorName]
	
	return if typeof(Operator) == "string" then ("%s to:\n"):format(if Boolean.toJSBoolean(Entry) then Entry else OperatorName) else ""
end

assertThrowingMatcherHint = function(Text): string
	-- upvalues: Boolean (copy), ChalkLuaModule (copy)
	return if Boolean.toJSBoolean(Text) then ChalkLuaModule.dim("assert") .. ChalkLuaModule.dim("." .. Text .. "(") .. ChalkLuaModule.red("function") .. ChalkLuaModule.dim(")") else ""
end

assertMatcherHint = function(Operator, Text, Enabled): string
	-- upvalues: ChalkLuaModule (copy), Boolean (copy)
	local Text1 = ""
	
	if Operator == "==" and Enabled == true then
		Text1 = ChalkLuaModule.dim("assert") .. ChalkLuaModule.dim("(") .. ChalkLuaModule.red("received") .. ChalkLuaModule.dim(")")
		
		return Text1
	end
	if Boolean.toJSBoolean(Text) then
		Text1 = ChalkLuaModule.dim("assert") .. ChalkLuaModule.dim("." .. Text .. "(") .. ChalkLuaModule.red("received") .. ChalkLuaModule.dim(", ") .. ChalkLuaModule.green("expected") .. ChalkLuaModule.dim(")")
	end
	return Text1
end

Callback1 = function(p1, p2): string
	-- upvalues: DiffFunction (copy), Boolean (copy), getOperatorName (ref), EscapePatternCharactersFunction (copy), Callback2 (ref), assertThrowingMatcherHint (ref), ChalkLuaModule (copy), PrintReceivedFunction (copy), assertMatcherHint (ref), operatorMessage (ref), PrintExpectedFunction (copy)
	local Expected = p1.expected
	local Actual = p1.actual
	local GeneratedMessage = p1.generatedMessage
	local Message = p1.message
	local Operator = p1.operator
	local Stack: string = p1.stack
	local DiffResult = DiffFunction(Expected, Actual, p2)
	local Inverted = not Boolean.toJSBoolean(GeneratedMessage)
	local OperatorName = getOperatorName(Operator, Stack)
	local Error = Stack:gsub(EscapePatternCharactersFunction(Message), "", 1):gsub("^AssertionError([^\n]*)", ""):gsub("^Error([^\n]*)", "")
	
	return if OperatorName == "doesNotThrow" then Callback2(assertThrowingMatcherHint(OperatorName)) .. ChalkLuaModule.reset("Expected the function not to throw an error.\n") .. ChalkLuaModule.reset("Instead, it threw:\n") .. ("  %s"):format(PrintReceivedFunction(Actual)) .. ChalkLuaModule.reset(if Boolean.toJSBoolean(Inverted) then "\n\nMessage:\n  " .. tostring(Message) else "") .. Error elseif OperatorName == "throws" then Callback2(assertThrowingMatcherHint(OperatorName)) .. ChalkLuaModule.reset("Expected the function to throw an error.\n") .. ChalkLuaModule.reset("But it didn't throw anything.") .. ChalkLuaModule.reset(if Inverted then "\n\nMessage:\n  " .. Message else "") .. Error elseif OperatorName == "fail" then Callback2(assertMatcherHint(Operator, OperatorName, Expected)) .. ChalkLuaModule.reset(if Inverted then "Message:\n  " .. tostring(Message) else "") .. Error else Callback2(assertMatcherHint(Operator, OperatorName, Expected)) .. ChalkLuaModule.reset(("Expected value %s"):format(operatorMessage(Operator))) .. ("  %s\n"):format(PrintExpectedFunction(Expected)) .. ChalkLuaModule.reset("Received:\n") .. ("  %s"):format(PrintReceivedFunction(Actual)) .. ChalkLuaModule.reset(if Inverted then "\n\nMessage:\n  " .. tostring(Message) else "") .. (if Boolean.toJSBoolean(DiffResult) and DiffResult ~= nil then ("\n\nDifference:\n\n%s"):format(DiffResult) else "") .. Error
end

Callback = function(p1)
	-- upvalues: InstanceofFunction (copy), AssertionError (copy)
	return p1 and (InstanceofFunction(p1, AssertionError) or (p1.name == AssertionError.name or p1.code == "ERR_ASSERTION"))
end

Callback2 = function(p1): string
	-- upvalues: Boolean (copy)
	return if Boolean.toJSBoolean(p1) then tostring(p1) .. "\n\n" else ""
end

return { default = formatNodeAssertErrors }